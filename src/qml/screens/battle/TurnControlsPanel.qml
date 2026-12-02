import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Gladiators

Item {
    id: root
    property int selectedAttack: 0
    property int selectedBlock: 0

    ColumnLayout {
        anchors.fill: parent
        spacing: 10

        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 10

            ZoneSelector {
                Layout.fillWidth: true
                Layout.fillHeight: true
                title: "УДАР"
                isBlockMode: false
                selectedZone: root.selectedAttack
                enabled: !game.battleFinished && !game.autoFightActive
                onZoneSelected: function(zone) {
                    root.selectedAttack = zone
                }
            }

            Item {
                Layout.fillWidth: true
                Layout.fillHeight: true

                ZoneSelector {
                    id: blockSelector
                    anchors.fill: parent
                    title: "БЛОК"
                    isBlockMode: true
                    selectedZone: root.selectedBlock
                    enabled: game.playerHasShield && !game.battleFinished && !game.autoFightActive
                    onZoneSelected: function(zone) {
                        root.selectedBlock = zone
                    }
                }

                MouseArea {
                    id: noShieldHover
                    anchors.fill: parent
                    visible: !game.playerHasShield
                    hoverEnabled: true
                    acceptedButtons: Qt.NoButton

                    ToolTip.visible: containsMouse
                    ToolTip.delay: 150
                    ToolTip.text: "Вы не можете блокировать атаки без щита — наденьте щит в инвентаре."
                }
            }
        }

        PrimaryButton {
            visible: !game.battleFinished
            Layout.fillWidth: true
            implicitHeight: 40
            enabled: !game.autoFightActive
            text: "⚔  Сделать ход"
            onClicked: game.makeBattleTurn(root.selectedAttack, root.selectedBlock)
        }

        PrimaryButton {
            visible: game.battleFinished
            Layout.fillWidth: true
            implicitHeight: 40
            text: game.playerWon ? "Победа! На арену" : "Вернуться на арену"
            onClicked: game.closeFinishedBattle()
        }

        RowLayout {
            visible: !game.battleFinished
            Layout.fillWidth: true
            spacing: 8

            SecondaryButton {
                Layout.fillWidth: true
                implicitHeight: 32
                text: game.autoFightActive ? "Стоп автобой" : "Автобой"
                onClicked: game.toggleAutoFight()
            }

            SecondaryButton {
                Layout.fillWidth: true
                implicitHeight: 32
                danger: true
                text: "Сдаться"
                onClicked: game.surrenderBattle()
            }
        }
    }
}
