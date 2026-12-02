import QtQuick
import QtQuick.Layouts
import Gladiators

SectionCard {
    id: root

    ListModel {
        id: logModel
    }

    Connections {
        target: game
        function onBattleStarted() {
            logModel.clear()
        }
        function onTurnLogged(turnNumber, text, kind) {
            logModel.append({
                turnNumber: turnNumber,
                text: text,
                kind: kind
            })
            logList.positionViewAtEnd()
        }
    }

    ListView {
        id: logList
        anchors.fill: parent
        anchors.margins: 12
        spacing: 4
        clip: true
        model: logModel

        delegate: RowLayout {
            width: logList.width
            spacing: 10

            Text {
                Layout.preferredWidth: 52
                text: turnNumber > 0 ? ("Ход " + turnNumber) : "Бой"
                font.pixelSize: 12
                font.weight: Font.DemiBold
                color: Theme.gold
            }

            Text {
                Layout.fillWidth: true
                text: model.text
                font.pixelSize: 12
                wrapMode: Text.WordWrap
                color: {
                    if (kind === "damage_dealt" || kind === "damage_taken" || kind === "defeat") return Theme.dangerRed
                    if (kind === "block") return Theme.blockBlue
                    if (kind === "victory") return Theme.successGreen
                    if (kind === "warning") return Theme.gold
                    return Theme.textPrimary
                }
            }
        }

        footer: Item {
            width: logList.width
            height: !game.battleFinished && game.battleActive ? 24 : 0
            visible: !game.battleFinished && game.battleActive

            Text {
                anchors.verticalCenter: parent.verticalCenter
                text: game.playerHasShield
                      ? "Ваш ход: выберите зону удара и зону блока."
                      : "Ваш ход: выберите зону удара (щит не надет)."
                font.pixelSize: 12
                color: Theme.textSecondary
            }
        }
    }
}
