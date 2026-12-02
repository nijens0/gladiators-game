import QtQuick
import QtQuick.Layouts
import Gladiators

SectionCard {
    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 22
        spacing: 12

        Text {
            text: "ХАРАКТЕРИСТИКИ"
            font.pixelSize: 12
            font.weight: Font.DemiBold
            font.letterSpacing: 1
            color: Theme.textSecondary
        }

        StatRow {
            Layout.fillWidth: true
            iconText: "⚔"
            statName: "Сила"
            statHint: "Увеличивает урон оружия"
            statValue: game.playerStrength
            canAdd: game.playerFreePoints > 0
            onAddClicked: game.addStatPoint(0)
        }

        StatRow {
            Layout.fillWidth: true
            iconText: "⚡"
            statName: "Ловкость"
            statHint: "Шанс уворота и контратаки"
            statValue: game.playerAgility
            canAdd: game.playerFreePoints > 0
            onAddClicked: game.addStatPoint(1)
        }

        StatRow {
            Layout.fillWidth: true
            iconText: "👁"
            statName: "Интуиция"
            statHint: "Шанс критического удара"
            statValue: game.playerIntuition
            canAdd: game.playerFreePoints > 0
            onAddClicked: game.addStatPoint(2)
        }

        StatRow {
            Layout.fillWidth: true
            iconText: "♥"
            statName: "Выносливость"
            statHint: "Увеличивает запас здоровья"
            statValue: game.playerEndurance
            canAdd: game.playerFreePoints > 0
            onAddClicked: game.addStatPoint(3)
        }

        Rectangle {
            Layout.fillWidth: true
            implicitHeight: 38
            radius: Theme.radiusSm
            color: Theme.bgInput
            border.color: Theme.borderSubtle
            border.width: 1

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 12
                anchors.rightMargin: 12

                Text {
                    text: "Урон: " + game.playerDamage
                    font.pixelSize: 12
                    color: Theme.textPrimary
                }
                Item { Layout.fillWidth: true }
                Text {
                    text: "Броня: " + game.playerArmor
                    font.pixelSize: 12
                    color: Theme.textPrimary
                }
                Item { Layout.fillWidth: true }
                Text {
                    text: "Щит: " + game.playerShieldArmor
                    font.pixelSize: 12
                    color: Theme.textPrimary
                }
                Item { Layout.fillWidth: true }
                Text {
                    text: "Крит: " + game.playerCritPercent + "%"
                    font.pixelSize: 12
                    color: Theme.gold
                }
                Item { Layout.fillWidth: true }
                Text {
                    text: "Уворот: " + game.playerDodgePercent + "%"
                    font.pixelSize: 12
                    color: Theme.blockBlue
                }
            }
        }

        Item { Layout.fillHeight: true }

        RowLayout {
            Layout.fillWidth: true
            spacing: 12

            Rectangle {
                implicitWidth: pointsLabel.implicitWidth + 24
                implicitHeight: 32
                radius: Theme.radiusMd
                color: game.playerFreePoints > 0 ? Theme.goldSoft : Theme.bgCardInner
                border.color: game.playerFreePoints > 0 ? Theme.borderGold : Theme.borderSubtle
                border.width: 1

                Text {
                    id: pointsLabel
                    anchors.centerIn: parent
                    text: "Свободные очки: " + game.playerFreePoints
                    font.pixelSize: 13
                    font.weight: Font.DemiBold
                    color: game.playerFreePoints > 0 ? Theme.gold : Theme.textSecondary
                }
            }

            Text {
                text: game.playerFreePoints > 0
                      ? "Нажмите «+», чтобы вложить очко"
                      : "Побеждайте на арене для получения очков"
                font.pixelSize: 12
                color: Theme.textSecondary
            }
        }
    }
}
