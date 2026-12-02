import QtQuick
import QtQuick.Layouts
import Gladiators

ColumnLayout {
    spacing: 12

    RowLayout {
        Layout.fillWidth: true
        Layout.preferredHeight: 270
        Layout.minimumHeight: 270
        Layout.maximumHeight: 270
        Layout.fillHeight: false
        spacing: 12

        FighterCard {
            Layout.preferredWidth: 220
            Layout.fillHeight: true
            fighterName: game.playerName
            fighterLevel: game.playerLevel
            hp: game.playerHp
            maxHp: game.playerMaxHp
            isOpponent: false
        }

        TurnControlsPanel {
            Layout.fillWidth: true
            Layout.fillHeight: true
        }

        FighterCard {
            Layout.preferredWidth: 220
            Layout.fillHeight: true
            fighterName: game.opponentName
            fighterLevel: game.opponentLevel
            hp: game.opponentHp
            maxHp: game.opponentMaxHp
            isOpponent: true
        }
    }

    BattleLogPanel {
        Layout.fillWidth: true
        Layout.fillHeight: true
        Layout.minimumHeight: 160
    }
}
