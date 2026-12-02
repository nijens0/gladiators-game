import QtQuick
import QtQuick.Layouts
import Gladiators

Rectangle {
    id: root
    property int amount: 0
    implicitHeight: 30
    implicitWidth: row.implicitWidth + 22
    radius: 15
    color: Theme.bgCardInner
    border.color: Theme.borderGold
    border.width: 1

    RowLayout {
        id: row
        anchors.centerIn: parent
        spacing: 6

        Rectangle {
            width: 16
            height: 16
            radius: 8
            color: Theme.gold
            border.color: "#FCE1A6"
            border.width: 1

            Text {
                anchors.centerIn: parent
                text: "G"
                font.pixelSize: 10
                font.bold: true
                color: "#2A1E0D"
            }
        }

        Text {
            text: root.amount
            font.pixelSize: 13
            font.weight: Font.DemiBold
            color: Theme.gold
        }
    }
}
