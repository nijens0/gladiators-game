import QtQuick
import QtQuick.Layouts
import Gladiators

Rectangle {
    implicitHeight: 38
    color: Theme.bgHeader
    radius: Theme.radiusLg

    Rectangle {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        height: 12
        color: Theme.bgHeader
    }

    Rectangle {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        height: 1
        color: Theme.borderSubtle
    }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 16
        anchors.rightMargin: 16
        spacing: 8

        Text {
            Layout.fillWidth: true
            text: "НАЗВАНИЕ"
            font.pixelSize: 11
            font.weight: Font.DemiBold
            color: Theme.textMuted
        }

        Text {
            Layout.preferredWidth: 110
            text: "ТИП"
            font.pixelSize: 11
            font.weight: Font.DemiBold
            color: Theme.textMuted
        }

        Text {
            Layout.preferredWidth: 80
            text: "ЦЕНА"
            font.pixelSize: 11
            font.weight: Font.DemiBold
            color: Theme.textMuted
            horizontalAlignment: Text.AlignRight
        }

        Text {
            Layout.preferredWidth: 80
            text: "УРОВЕНЬ"
            font.pixelSize: 11
            font.weight: Font.DemiBold
            color: Theme.textMuted
            horizontalAlignment: Text.AlignRight
        }

        Text {
            Layout.preferredWidth: 70
            text: "УРОН"
            font.pixelSize: 11
            font.weight: Font.DemiBold
            color: Theme.textMuted
            horizontalAlignment: Text.AlignRight
        }

        Text {
            Layout.preferredWidth: 70
            text: "БРОНЯ"
            font.pixelSize: 11
            font.weight: Font.DemiBold
            color: Theme.textMuted
            horizontalAlignment: Text.AlignRight
        }
    }
}
