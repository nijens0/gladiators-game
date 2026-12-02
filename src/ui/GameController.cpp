#include "GameController.h"
#include "../battle/BattleService.h"
#include "../character/CharacterService.h"
#include "../inventory/InventoryService.h"
#include "../save/SaveService.h"
#include "../shop/ShopService.h"

#include <QtGlobal>
#include <algorithm>

namespace {
    constexpr int MAX_AUTO_TURNS = 1000;
    constexpr int AUTO_TURN_INTERVAL_MS = 90;

    QString zoneNameGenitive(const GladiatorZone zone) {
        switch (zone) {
            case GladiatorZone::HEAD: return "голову";
            case GladiatorZone::CHEST: return "грудь";
            case GladiatorZone::BELLY: return "живот";
            case GladiatorZone::LEGS: return "ноги";
            case GladiatorZone::COUNT: break;
        }
        return {};
    }

    QString itemTypeLabel(const ItemType type) {
        switch (type) {
            case ItemType::WEAPON: return "Оружие";
            case ItemType::ARMOR: return "Броня";
            case ItemType::HELMET: return "Шлем";
            case ItemType::SHIELD: return "Щит";
        }
        return {};
    }
}

GameController::GameController(QObject* parent)
    : QObject(parent), m_player(QString()) {
    refreshSaveState();

    m_autoFightTimer.setInterval(AUTO_TURN_INTERVAL_MS);
    connect(&m_autoFightTimer, &QTimer::timeout, this, [this]() {
        if (!m_currentFight || m_battleFinished || !m_currentBot) {
            stopAutoFight();
            return;
        }
        const Turn autoTurn = BattleService::makeBotTurn(m_player);
        executeTurn(autoTurn, true);

        if (!m_battleFinished && ++m_autoTurns >= MAX_AUTO_TURNS) {
            stopAutoFight();
            emit turnLogged(m_turnNumber,
                            QString("За %1 ходов бой не закончился — продолжай вручную или сдавайся.")
                                .arg(MAX_AUTO_TURNS),
                            "warning");
        }
    });
}

bool GameController::hasSave() const { return m_hasSave; }
bool GameController::inGame() const { return m_inGame; }

QString GameController::playerName() const { return m_player.getName(); }
int GameController::playerLevel() const { return m_player.getLevel(); }
int GameController::playerExperience() const { return m_player.getExperience(); }
int GameController::playerHp() const { return qMax(0, m_player.getHp()); }
int GameController::playerMaxHp() const { return m_player.getMaxHp(); }
int GameController::playerGold() const { return m_player.getGold(); }
int GameController::playerFreePoints() const { return m_player.getFreePoints(); }
int GameController::playerStrength() const { return m_player.getStrength(); }
int GameController::playerAgility() const { return m_player.getAgility(); }
int GameController::playerIntuition() const { return m_player.getIntuition(); }
int GameController::playerEndurance() const { return m_player.getEndurance(); }
int GameController::playerDamage() const { return m_player.getDamage(); }
int GameController::playerArmor() const { return m_player.getArmor(); }
int GameController::playerShieldArmor() const { return m_player.getShieldArmor(); }
int GameController::playerCritPercent() const { return qRound(m_player.getCritChance() * 100); }
int GameController::playerDodgePercent() const { return qRound(m_player.getDodgeChance() * 100); }
bool GameController::playerHasShield() const { return m_player.getShieldArmor() > 0; }

QVariantList GameController::inventoryItems() const {
    QVariantList list;
    const QList<Item> items = m_player.getInventory();
    for (int i = 0; i < items.size(); ++i) {
        const Item& item = items[i];
        QVariantMap map;
        map["index"] = i;
        map["id"] = static_cast<int>(item.getId());
        map["name"] = item.getName();
        map["type"] = static_cast<int>(item.getType());
        map["typeName"] = itemTypeLabel(item.getType());
        map["damage"] = item.getDamage();
        map["armor"] = item.getArmor();
        map["price"] = item.getPrice();
        map["requiredLevel"] = item.getRequiredLevel();
        map["isEquipped"] = item.isEquipped();
        list.append(map);
    }
    return list;
}

QVariantMap GameController::equippedSlots() const {
    QVariantMap slotsMap;
    slotsMap["weapon"] = QString("Пусто");
    slotsMap["armor"] = QString("Пусто");
    slotsMap["helmet"] = QString("Пусто");
    slotsMap["shield"] = QString("Пусто");

    for (const Item& item : m_player.getInventory()) {
        if (!item.isEquipped()) continue;
        switch (item.getType()) {
            case ItemType::WEAPON: slotsMap["weapon"] = item.getName(); break;
            case ItemType::ARMOR: slotsMap["armor"] = item.getName(); break;
            case ItemType::HELMET: slotsMap["helmet"] = item.getName(); break;
            case ItemType::SHIELD: slotsMap["shield"] = item.getName(); break;
        }
    }
    return slotsMap;
}

QVariantList GameController::shopItems() const {
    QVariantList list;
    const int level = m_player.getLevel();
    const int gold = m_player.getGold();
    for (const Item& item : ShopService::getItems()) {
        QVariantMap map;
        const bool meetsLevel = item.getRequiredLevel() <= level;
        const bool canAfford = item.getPrice() <= gold;
        map["id"] = static_cast<int>(item.getId());
        map["name"] = item.getName();
        map["type"] = static_cast<int>(item.getType());
        map["typeName"] = itemTypeLabel(item.getType());
        map["price"] = item.getPrice();
        map["requiredLevel"] = item.getRequiredLevel();
        map["damage"] = item.getDamage();
        map["armor"] = item.getArmor();
        map["meetsLevel"] = meetsLevel;
        map["canAfford"] = canAfford;
        map["canBuy"] = meetsLevel && canAfford;
        list.append(map);
    }
    return list;
}

int GameController::defeatedCount() const { return m_defeatedCount; }
int GameController::totalOpponents() const { return m_arena.getGladiators().size(); }

QVariantList GameController::arenaOpponents() const {
    QVariantList list;
    const QList<Gladiator> bots = m_arena.getGladiators();
    for (int i = 0; i < bots.size(); ++i) {
        const Gladiator& bot = bots[i];
        QVariantMap map;
        map["index"] = i;
        map["name"] = bot.getName();
        map["level"] = bot.getLevel();
        map["maxHp"] = bot.getMaxHp();
        map["damage"] = bot.getDamage();
        map["armor"] = bot.getArmor();
        map["shieldArmor"] = bot.getShieldArmor();
        if (i < m_defeatedCount) {
            map["status"] = QString("defeated");
        } else if (i == m_defeatedCount) {
            map["status"] = QString("available");
        } else {
            map["status"] = QString("locked");
        }
        list.append(map);
    }
    return list;
}

bool GameController::battleActive() const { return m_currentFight.has_value(); }
bool GameController::battleFinished() const { return m_battleFinished; }
bool GameController::autoFightActive() const { return m_autoFightTimer.isActive(); }
QString GameController::opponentName() const { return m_currentBot ? m_currentBot->getName() : QString(); }
int GameController::opponentLevel() const { return m_currentBot ? m_currentBot->getLevel() : 0; }
int GameController::opponentHp() const { return m_currentBot ? qMax(0, m_currentBot->getHp()) : 0; }
int GameController::opponentMaxHp() const { return m_currentBot ? m_currentBot->getMaxHp() : 1; }
QString GameController::battleResultText() const { return m_battleResultText; }
bool GameController::playerWon() const { return m_playerWon; }

QList<QVariantMap> GameController::buildSortedRating() const {
    struct Entry {
        QString name;
        int level;
        bool isPlayer;
    };

    QList<Entry> entries;
    for (const Gladiator& bot : m_arena.getGladiators()) {
        entries.append({bot.getName(), bot.getLevel(), false});
    }
    entries.append({m_player.getName(), m_player.getLevel(), true});

    std::stable_sort(entries.begin(), entries.end(), [](const Entry& a, const Entry& b) {
        if (a.level != b.level) return a.level > b.level;
        return a.isPlayer && !b.isPlayer;
    });

    QList<QVariantMap> result;
    for (int i = 0; i < entries.size(); ++i) {
        QVariantMap map;
        map["rank"] = i + 1;
        map["name"] = entries[i].name;
        map["level"] = entries[i].level;
        map["isPlayer"] = entries[i].isPlayer;
        result.append(map);
    }
    return result;
}

QVariantList GameController::ratingEntries() const {
    QVariantList list;
    for (const QVariantMap& entry : buildSortedRating()) {
        list.append(entry);
    }
    return list;
}

int GameController::playerRank() const {
    for (const QVariantMap& entry : buildSortedRating()) {
        if (entry["isPlayer"].toBool()) {
            return entry["rank"].toInt();
        }
    }
    return 1;
}

bool GameController::startGame() {
    if (const auto loaded = SaveService::loadPlayer()) {
        m_player = *loaded;
        m_defeatedCount = SaveService::loadProgress();
        m_player.setMaxHp();
        m_inGame = true;
        refreshSaveState();
        emit inGameChanged();
        emit playerChanged();
        emit inventoryChanged();
        emit arenaChanged();
        emit ratingChanged();
        return true;
    }
    return false;
}

void GameController::createNewPlayer(const QString& name) {
    const QString trimmed = name.trimmed();
    m_player = Gladiator(trimmed.isEmpty() ? QString("Безымянный") : trimmed);
    m_defeatedCount = 0;
    m_currentFight.reset();
    m_currentBot = nullptr;
    m_battleFinished = false;
    m_inGame = true;
    saveAll();
    refreshSaveState();
    emit inGameChanged();
    emit playerChanged();
    emit inventoryChanged();
    emit arenaChanged();
    emit battleChanged();
    emit ratingChanged();
}

bool GameController::resetProgress() {
    stopAutoFight();
    const bool ok = SaveService::deleteSave();
    m_currentFight.reset();
    m_currentBot = nullptr;
    m_battleFinished = false;
    m_defeatedCount = 0;
    m_player = Gladiator(QString());
    m_inGame = false;
    refreshSaveState();
    emit inGameChanged();
    emit battleChanged();
    return ok;
}

void GameController::exitToMenu() {
    stopAutoFight();
    if (m_currentFight) {
        m_player.setMaxHp();
        m_currentFight.reset();
        m_currentBot = nullptr;
        m_battleFinished = false;
        emit battleChanged();
    }
    if (m_inGame) {
        saveAll();
        m_inGame = false;
        emit inGameChanged();
    }
    refreshSaveState();
}

bool GameController::addStatPoint(const int statIndex) {
    if (statIndex < 0 || statIndex > 3) return false;
    const auto stat = static_cast<StatType>(statIndex);
    if (!CharacterService::addStatPoint(m_player, stat)) return false;

    m_player.setMaxHp();
    saveAll();
    emit playerChanged();
    return true;
}

void GameController::equipInventoryItem(const int index) {
    const QList<Item> items = m_player.getInventory();
    if (index < 0 || index >= items.size()) return;
    InventoryService::equip(m_player, items[index]);
    saveAll();
    emit inventoryChanged();
    emit playerChanged();
}

void GameController::unequipInventoryItem(const int index) {
    const QList<Item> items = m_player.getInventory();
    if (index < 0 || index >= items.size()) return;
    InventoryService::unequip(m_player, items[index]);
    saveAll();
    emit inventoryChanged();
    emit playerChanged();
}

QString GameController::buyShopItem(const int itemId) {
    const Item item = ShopService::findItem(static_cast<ItemId>(itemId));
    if (item.getRequiredLevel() > m_player.getLevel()) {
        return QString("Требуется уровень %1.").arg(item.getRequiredLevel());
    }
    if (!ShopService::buy(m_player, item)) {
        return QString("Недостаточно золота.");
    }
    saveAll();
    emit playerChanged();
    emit inventoryChanged();
    return QString();
}

bool GameController::startArenaFight(const int opponentIndex) {
    const QList<Fight> fights = m_arena.getFights();
    if (opponentIndex != m_defeatedCount || m_defeatedCount >= fights.size()) {
        return false;
    }

    stopAutoFight();
    Fight fight = fights[m_defeatedCount];
    ArenaService::joinFight(fight, m_player);
    m_arena.start(fight);
    m_player.setMaxHp();

    m_currentFight = fight;
    m_currentBot = m_currentFight->getParticipants().first();
    m_turnNumber = 0;
    m_goldBeforeFight = m_player.getGold();
    m_battleFinished = false;
    m_playerWon = false;
    m_battleResultText.clear();

    emit battleStarted();
    emit battleChanged();
    emit playerChanged();

    emit turnLogged(0,
                    QString("Бой начался! Противник: %1 (уровень %2, %3 HP).")
                        .arg(m_currentBot->getName())
                        .arg(m_currentBot->getLevel())
                        .arg(m_currentBot->getMaxHp()),
                    "info");

    if (m_player.getDamage() == 0) {
        emit turnLogged(0,
                        "У тебя 0 урона: купи и надень оружие, иначе победить не получится.",
                        "warning");
    }
    return true;
}

void GameController::makeBattleTurn(const int attackZone, const int blockZone) {
    if (!m_currentFight || m_battleFinished || !m_currentBot) return;
    if (attackZone < 0 || attackZone >= static_cast<int>(GladiatorZone::COUNT)) return;

    const int safeBlock = (blockZone >= 0 && blockZone < static_cast<int>(GladiatorZone::COUNT))
                              ? blockZone
                              : 0;
    const Turn playerTurn = BattleService::makeTurn(
        m_player,
        static_cast<GladiatorZone>(attackZone),
        static_cast<GladiatorZone>(safeBlock)
    );
    executeTurn(playerTurn, true);
}

void GameController::executeTurn(const Turn& playerTurn, const bool logDetails) {
    if (!m_currentFight || m_battleFinished || !m_currentBot) return;

    ++m_turnNumber;
    const Turn botTurn = BattleService::makeBotTurn(*m_currentBot);

    const int playerHpBefore = m_player.getHp();
    const int botHpBefore = m_currentBot->getHp();

    const int damageToBot = BattleService::calculateDamage(m_player, *m_currentBot, playerTurn, botTurn);
    const int damageToPlayer = BattleService::calculateDamage(*m_currentBot, m_player, botTurn, playerTurn);
    m_currentBot->subHp(damageToBot);
    m_player.subHp(damageToPlayer);

    const int botLostHp = botHpBefore - m_currentBot->getHp();
    const int playerLostHp = playerHpBefore - m_player.getHp();

    if (logDetails) {
        if (botLostHp == 0 && playerTurn.getAttackZone() == botTurn.getBlockZone()) {
            emit turnLogged(m_turnNumber,
                            QString("%1 бьёт в %2 — %3 блокирует")
                                .arg(m_player.getName(),
                                     zoneNameGenitive(playerTurn.getAttackZone()),
                                     m_currentBot->getName()),
                            "block");
        } else {
            emit turnLogged(m_turnNumber,
                            QString("%1 бьёт в %2 — %3 -%4")
                                .arg(m_player.getName(),
                                     zoneNameGenitive(playerTurn.getAttackZone()),
                                     m_currentBot->getName())
                                .arg(botLostHp),
                            botLostHp > 0 ? "damage_dealt" : "block");
        }

        if (playerHasShield() && playerLostHp == 0 && botTurn.getAttackZone() == playerTurn.getBlockZone()) {
            emit turnLogged(m_turnNumber,
                            QString("%1 бьёт в %2 — %3 блокирует")
                                .arg(m_currentBot->getName(),
                                     zoneNameGenitive(botTurn.getAttackZone()),
                                     m_player.getName()),
                            "block");
        } else {
            emit turnLogged(m_turnNumber,
                            QString("%1 бьёт в %2 — %3 -%4")
                                .arg(m_currentBot->getName(),
                                     zoneNameGenitive(botTurn.getAttackZone()),
                                     m_player.getName())
                                .arg(playerLostHp),
                            playerLostHp > 0 ? "damage_taken" : "block");
        }
    }

    BattleService::finishFight(*m_currentFight);

    if (m_currentFight->isFinished()) {
        stopAutoFight();
        m_battleFinished = true;
        const auto winner = m_currentFight->resolveWinner();

        if (winner && *winner == &m_player) {
            m_playerWon = true;
            m_defeatedCount++;
            m_battleResultText = QString("Победа! Уровень %1, получено золота: %2, свободные очки: %3.")
                                     .arg(m_player.getLevel())
                                     .arg(m_player.getGold() - m_goldBeforeFight)
                                     .arg(m_player.getFreePoints());
            emit turnLogged(m_turnNumber, m_battleResultText, "victory");
            if (m_defeatedCount == m_arena.getFights().size()) {
                emit turnLogged(m_turnNumber, "Ты победил всех гладиаторов арены!", "victory");
            }
        } else if (winner) {
            m_playerWon = false;
            m_battleResultText = QString("Поражение. %1 оказался сильнее. Получено золота: %2.")
                                     .arg(m_currentBot->getName())
                                     .arg(m_player.getGold() - m_goldBeforeFight);
            emit turnLogged(m_turnNumber, m_battleResultText, "defeat");
        } else {
            m_playerWon = false;
            m_battleResultText = QString("Ничья: оба гладиатора пали. Получено золота: %1.")
                                     .arg(m_player.getGold() - m_goldBeforeFight);
            emit turnLogged(m_turnNumber, m_battleResultText, "draw");
        }

        m_player.setMaxHp();
        saveAll();
        emit arenaChanged();
        emit ratingChanged();
    }

    emit playerChanged();
    emit battleChanged();
}

void GameController::toggleAutoFight() {
    if (!m_currentFight || m_battleFinished) return;
    if (m_autoFightTimer.isActive()) {
        stopAutoFight();
    } else {
        m_autoTurns = 0;
        m_autoFightTimer.start();
        emit battleChanged();
    }
}

void GameController::surrenderBattle() {
    if (!m_currentFight) return;
    stopAutoFight();
    m_player.setMaxHp();
    m_currentFight.reset();
    m_currentBot = nullptr;
    m_battleFinished = false;
    m_battleResultText.clear();
    emit playerChanged();
    emit battleChanged();
}

void GameController::closeFinishedBattle() {
    surrenderBattle();
}

void GameController::stopAutoFight() {
    if (m_autoFightTimer.isActive()) {
        m_autoFightTimer.stop();
        emit battleChanged();
    }
}

void GameController::saveAll() {
    SaveService::savePlayer(m_player);
    SaveService::saveProgress(m_defeatedCount);
}

void GameController::refreshSaveState() {
    const bool exists = SaveService::loadPlayer().has_value();
    if (exists != m_hasSave) {
        m_hasSave = exists;
        emit saveStateChanged();
    }
}
