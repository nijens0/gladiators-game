import QtQuick
import QtQuick.Layouts
import Gladiators

ColumnLayout {
    id: root
    spacing: 12

    ArenaBanner {
        Layout.fillWidth: true
        implicitHeight: 96
    }

    RowLayout {
        Layout.fillWidth: true

        Text {
            text: "ПРОТИВНИКИ АРЕНЫ"
            font.pixelSize: 12
            font.weight: Font.DemiBold
            font.letterSpacing: 1
            color: Theme.textSecondary
        }

        Item { Layout.fillWidth: true }

        Text {
            text: "Побеждено " + game.defeatedCount + " из " + game.totalOpponents
            font.pixelSize: 12
            font.weight: Font.Medium
            color: game.defeatedCount === game.totalOpponents ? Theme.successGreen : Theme.gold
        }
    }

    SectionCard {
        Layout.fillWidth: true
        Layout.fillHeight: true

        ListView {
            id: opponentList
            anchors.fill: parent
            anchors.margins: 8
            spacing: 6
            clip: true
            model: game.arenaOpponents

            delegate: ArenaOpponentRow {
                width: opponentList.width
                opponent: modelData
                onFightClicked: game.startArenaFight(modelData.index)
            }
        }
    }

    RowLayout {
        Layout.fillWidth: true

        Text {
            Layout.fillWidth: true
            text: game.defeatedCount >= game.totalOpponents
                  ? "Ты победил всех гладиаторов арены!"
                  : "Следующий противник: " + game.arenaOpponents[game.defeatedCount].name
                    + " (ур. " + game.arenaOpponents[game.defeatedCount].level + ")"
            font.pixelSize: 13
            color: game.defeatedCount >= game.totalOpponents ? Theme.successGreen : Theme.textSecondary
        }

        PrimaryButton {
            text: "⚔  В бой"
            implicitWidth: 140
            implicitHeight: 40
            enabled: game.defeatedCount < game.totalOpponents
            onClicked: game.startArenaFight(game.defeatedCount)
        }
    }
}
