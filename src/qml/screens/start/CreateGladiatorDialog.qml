import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Gladiators

Dialog {
    id: root
    signal confirmed(string name)

    modal: true
    anchors.centerIn: Overlay.overlay
    width: 380
    padding: 22

    function openForNew() {
        nameField.text = ""
        open()
        nameField.forceActiveFocus()
    }

    background: Rectangle {
        color: Theme.bgCard
        border.color: Theme.borderGold
        border.width: 1
        radius: Theme.radiusLg
    }

    contentItem: ColumnLayout {
        spacing: 14

        Text {
            text: "Новый гладиатор"
            font.pixelSize: 18
            font.weight: Font.DemiBold
            color: Theme.gold
        }

        Text {
            text: "Как зовут твоего гладиатора?"
            font.pixelSize: 13
            color: Theme.textSecondary
        }

        TextField {
            id: nameField
            Layout.fillWidth: true
            implicitHeight: 40
            placeholderText: "Безымянный"
            placeholderTextColor: Theme.textMuted
            color: Theme.textPrimary
            font.pixelSize: 14
            selectByMouse: true
            maximumLength: 24

            background: Rectangle {
                color: Theme.bgInput
                border.color: nameField.activeFocus ? Theme.borderGold : Theme.borderSubtle
                border.width: 1
                radius: Theme.radiusSm
            }

            Keys.onReturnPressed: {
                root.confirmed(nameField.text)
                root.close()
            }
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.topMargin: 4
            spacing: 10

            Item { Layout.fillWidth: true }

            SecondaryButton {
                text: "Отмена"
                implicitWidth: 100
                implicitHeight: 36
                onClicked: root.reject()
            }

            PrimaryButton {
                text: "Начать"
                implicitWidth: 120
                implicitHeight: 36
                onClicked: {
                    root.confirmed(nameField.text)
                    root.close()
                }
            }
        }
    }
}
