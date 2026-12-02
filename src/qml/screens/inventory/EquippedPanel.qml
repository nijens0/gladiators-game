import QtQuick
import QtQuick.Layouts
import Gladiators

SectionCard {
    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 18
        spacing: 12

        Text {
            text: "НАДЕТО"
            font.pixelSize: 12
            font.weight: Font.DemiBold
            font.letterSpacing: 1
            color: Theme.textSecondary
        }

        EquippedSlotRow {
            Layout.fillWidth: true
            slotType: 0
            slotLabel: "Оружие"
            itemName: game.equippedSlots.weapon
        }

        EquippedSlotRow {
            Layout.fillWidth: true
            slotType: 1
            slotLabel: "Броня"
            itemName: game.equippedSlots.armor
        }

        EquippedSlotRow {
            Layout.fillWidth: true
            slotType: 2
            slotLabel: "Шлем"
            itemName: game.equippedSlots.helmet
        }

        EquippedSlotRow {
            Layout.fillWidth: true
            slotType: 3
            slotLabel: "Щит"
            itemName: game.equippedSlots.shield
        }

        Item { Layout.fillHeight: true }

        Rectangle {
            Layout.fillWidth: true
            height: 1
            color: Theme.borderSubtle
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: 12

            Text {
                text: "Урон " + game.playerDamage
                font.pixelSize: 13
                font.weight: Font.DemiBold
                color: Theme.gold
            }

            Text {
                text: "Броня " + game.playerArmor
                font.pixelSize: 13
                font.weight: Font.DemiBold
                color: Theme.textPrimary
            }

            Item { Layout.fillWidth: true }

            Text {
                text: "Щит " + game.playerShieldArmor
                font.pixelSize: 13
                font.weight: Font.DemiBold
                color: Theme.blockBlue
            }
        }
    }
}
