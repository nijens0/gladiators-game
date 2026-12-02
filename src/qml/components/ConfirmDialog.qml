import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Gladiators

Dialog {
    id: root
    property string dialogTitle: "Подтверждение"
    property string message: ""
    property string confirmText: "Да"
    property string cancelText: "Отмена"
    property bool dangerConfirm: false

    modal: true
    anchors.centerIn: Overlay.overlay
    width: 380
    padding: 20

    background: Rectangle {
        color: Theme.bgCard
        border.color: Theme.borderGold
        border.width: 1
        radius: Theme.radiusLg
    }

    contentItem: ColumnLayout {
        spacing: 14

        Text {
            text: root.dialogTitle
            font.pixelSize: 18
            font.weight: Font.DemiBold
            color: Theme.gold
            Layout.fillWidth: true
        }

        Text {
            text: root.message
            font.pixelSize: 13
            color: Theme.textPrimary
            wrapMode: Text.WordWrap
            Layout.fillWidth: true
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.topMargin: 6
            spacing: 10

            Item { Layout.fillWidth: true }

            SecondaryButton {
                text: root.cancelText
                implicitWidth: 110
                implicitHeight: 36
                onClicked: root.reject()
            }

            PrimaryButton {
                visible: !root.dangerConfirm
                text: root.confirmText
                implicitWidth: 120
                implicitHeight: 36
                onClicked: root.accept()
            }

            SecondaryButton {
                visible: root.dangerConfirm
                danger: true
                text: root.confirmText
                implicitWidth: 120
                implicitHeight: 36
                onClicked: root.accept()
            }
        }
    }
}
