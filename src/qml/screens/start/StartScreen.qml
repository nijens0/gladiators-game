import QtQuick
import QtQuick.Layouts
import Gladiators

Item {
    id: root
    signal playRequested()
    signal resetRequested()
    signal exitRequested()

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#1B1510" }
            GradientStop { position: 1.0; color: Theme.bgWindow }
        }
    }

    SectionCard {
        anchors.centerIn: parent
        width: 380
        height: 410

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 30
            spacing: 14

            FighterAvatar {
                Layout.alignment: Qt.AlignHCenter
                implicitWidth: 92
                implicitHeight: 92
            }

            Text {
                Layout.alignment: Qt.AlignHCenter
                text: "ГЛАДИАТОРЫ"
                font.pixelSize: 28
                font.weight: Font.Bold
                font.letterSpacing: 2
                color: Theme.gold
            }

            Text {
                Layout.alignment: Qt.AlignHCenter
                text: game.hasSave
                      ? "Готов вернуться на песок арены?"
                      : "Создай своего бойца и покори арену"
                font.pixelSize: 13
                color: Theme.textSecondary
            }

            Item { Layout.fillHeight: true }

            PrimaryButton {
                Layout.fillWidth: true
                implicitHeight: 44
                text: game.hasSave ? "Продолжить игру" : "Играть"
                onClicked: root.playRequested()
            }

            SecondaryButton {
                Layout.fillWidth: true
                implicitHeight: 42
                danger: true
                enabled: game.hasSave
                text: "Сбросить прогресс"
                onClicked: root.resetRequested()
            }

            SecondaryButton {
                Layout.fillWidth: true
                implicitHeight: 42
                text: "Выход"
                onClicked: root.exitRequested()
            }
        }
    }
}
