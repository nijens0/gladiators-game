#ifndef GLADIATORS_GAMECONTROLLER_H
#define GLADIATORS_GAMECONTROLLER_H

#include <QTimer>
#include <QVariantList>
#include <QVariantMap>
#include <optional>

#include "../arena/ArenaService.h"
#include "../entities/Fight.h"
#include "../entities/Gladiator.h"

class GameController : public QObject {
    Q_OBJECT

    Q_PROPERTY(bool hasSave READ hasSave NOTIFY saveStateChanged)
    Q_PROPERTY(bool inGame READ inGame NOTIFY inGameChanged)

    Q_PROPERTY(QString playerName READ playerName NOTIFY playerChanged)
    Q_PROPERTY(int playerLevel READ playerLevel NOTIFY playerChanged)
    Q_PROPERTY(int playerExperience READ playerExperience NOTIFY playerChanged)
    Q_PROPERTY(int playerHp READ playerHp NOTIFY playerChanged)
    Q_PROPERTY(int playerMaxHp READ playerMaxHp NOTIFY playerChanged)
    Q_PROPERTY(int playerGold READ playerGold NOTIFY playerChanged)
    Q_PROPERTY(int playerFreePoints READ playerFreePoints NOTIFY playerChanged)
    Q_PROPERTY(int playerStrength READ playerStrength NOTIFY playerChanged)
    Q_PROPERTY(int playerAgility READ playerAgility NOTIFY playerChanged)
    Q_PROPERTY(int playerIntuition READ playerIntuition NOTIFY playerChanged)
    Q_PROPERTY(int playerEndurance READ playerEndurance NOTIFY playerChanged)
    Q_PROPERTY(int playerDamage READ playerDamage NOTIFY playerChanged)
    Q_PROPERTY(int playerArmor READ playerArmor NOTIFY playerChanged)
    Q_PROPERTY(int playerShieldArmor READ playerShieldArmor NOTIFY playerChanged)
    Q_PROPERTY(int playerCritPercent READ playerCritPercent NOTIFY playerChanged)
    Q_PROPERTY(int playerDodgePercent READ playerDodgePercent NOTIFY playerChanged)
    Q_PROPERTY(bool playerHasShield READ playerHasShield NOTIFY playerChanged)

    Q_PROPERTY(QVariantList inventoryItems READ inventoryItems NOTIFY inventoryChanged)
    Q_PROPERTY(QVariantMap equippedSlots READ equippedSlots NOTIFY inventoryChanged)
    Q_PROPERTY(QVariantList shopItems READ shopItems NOTIFY playerChanged)

    Q_PROPERTY(int defeatedCount READ defeatedCount NOTIFY arenaChanged)
    Q_PROPERTY(int totalOpponents READ totalOpponents CONSTANT)
    Q_PROPERTY(QVariantList arenaOpponents READ arenaOpponents NOTIFY arenaChanged)

    Q_PROPERTY(bool battleActive READ battleActive NOTIFY battleChanged)
    Q_PROPERTY(bool battleFinished READ battleFinished NOTIFY battleChanged)
    Q_PROPERTY(bool autoFightActive READ autoFightActive NOTIFY battleChanged)
    Q_PROPERTY(QString opponentName READ opponentName NOTIFY battleChanged)
    Q_PROPERTY(int opponentLevel READ opponentLevel NOTIFY battleChanged)
    Q_PROPERTY(int opponentHp READ opponentHp NOTIFY battleChanged)
    Q_PROPERTY(int opponentMaxHp READ opponentMaxHp NOTIFY battleChanged)
    Q_PROPERTY(QString battleResultText READ battleResultText NOTIFY battleChanged)
    Q_PROPERTY(bool playerWon READ playerWon NOTIFY battleChanged)

    Q_PROPERTY(QVariantList ratingEntries READ ratingEntries NOTIFY ratingChanged)
    Q_PROPERTY(int playerRank READ playerRank NOTIFY ratingChanged)

public:
    explicit GameController(QObject* parent = nullptr);

    [[nodiscard]] bool hasSave() const;
    [[nodiscard]] bool inGame() const;

    [[nodiscard]] QString playerName() const;
    [[nodiscard]] int playerLevel() const;
    [[nodiscard]] int playerExperience() const;
    [[nodiscard]] int playerHp() const;
    [[nodiscard]] int playerMaxHp() const;
    [[nodiscard]] int playerGold() const;
    [[nodiscard]] int playerFreePoints() const;
    [[nodiscard]] int playerStrength() const;
    [[nodiscard]] int playerAgility() const;
    [[nodiscard]] int playerIntuition() const;
    [[nodiscard]] int playerEndurance() const;
    [[nodiscard]] int playerDamage() const;
    [[nodiscard]] int playerArmor() const;
    [[nodiscard]] int playerShieldArmor() const;
    [[nodiscard]] int playerCritPercent() const;
    [[nodiscard]] int playerDodgePercent() const;
    [[nodiscard]] bool playerHasShield() const;

    [[nodiscard]] QVariantList inventoryItems() const;
    [[nodiscard]] QVariantMap equippedSlots() const;
    [[nodiscard]] QVariantList shopItems() const;

    [[nodiscard]] int defeatedCount() const;
    [[nodiscard]] int totalOpponents() const;
    [[nodiscard]] QVariantList arenaOpponents() const;

    [[nodiscard]] bool battleActive() const;
    [[nodiscard]] bool battleFinished() const;
    [[nodiscard]] bool autoFightActive() const;
    [[nodiscard]] QString opponentName() const;
    [[nodiscard]] int opponentLevel() const;
    [[nodiscard]] int opponentHp() const;
    [[nodiscard]] int opponentMaxHp() const;
    [[nodiscard]] QString battleResultText() const;
    [[nodiscard]] bool playerWon() const;

    [[nodiscard]] QVariantList ratingEntries() const;
    [[nodiscard]] int playerRank() const;

    Q_INVOKABLE bool startGame();
    Q_INVOKABLE void createNewPlayer(const QString& name);
    Q_INVOKABLE bool resetProgress();
    Q_INVOKABLE void exitToMenu();

    Q_INVOKABLE bool addStatPoint(int statIndex);
    Q_INVOKABLE void equipInventoryItem(int index);
    Q_INVOKABLE void unequipInventoryItem(int index);
    Q_INVOKABLE QString buyShopItem(int itemId);

    Q_INVOKABLE bool startArenaFight(int opponentIndex);
    Q_INVOKABLE void makeBattleTurn(int attackZone, int blockZone);
    Q_INVOKABLE void toggleAutoFight();
    Q_INVOKABLE void surrenderBattle();
    Q_INVOKABLE void closeFinishedBattle();

signals:
    void saveStateChanged();
    void inGameChanged();
    void playerChanged();
    void inventoryChanged();
    void arenaChanged();
    void battleChanged();
    void ratingChanged();

    void battleStarted();
    void turnLogged(int turnNumber, const QString& text, const QString& kind);

private:
    void saveAll();
    void refreshSaveState();
    void executeTurn(const Turn& playerTurn, bool logDetails);
    void stopAutoFight();
    QList<QVariantMap> buildSortedRating() const;

    mutable ArenaService m_arena;
    Gladiator m_player;
    int m_defeatedCount = 0;
    bool m_hasSave = false;
    bool m_inGame = false;

    std::optional<Fight> m_currentFight;
    Gladiator* m_currentBot = nullptr;
    int m_turnNumber = 0;
    int m_goldBeforeFight = 0;
    bool m_battleFinished = false;
    bool m_playerWon = false;
    QString m_battleResultText;

    QTimer m_autoFightTimer;
    int m_autoTurns = 0;
};

#endif //GLADIATORS_GAMECONTROLLER_H
