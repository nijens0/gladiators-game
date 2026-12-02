import QtQuick
import QtQuick.Layouts
import Gladiators

Rectangle {
    id: root
    property var entry: ({})

    readonly property bool isPlayer: entry && entry.isPlayer === true
    readonly property int rank: entry ? entry.rank : 0

    implicitHeight: 42
    color: isPlayer ? Theme.bgRowSelected : "transparent"

    Rectangle {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        height: 1
        color: "#221C17"
    }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 18
        anchors.rightMargin: 18

        RowLayout {
            Layout.preferredWidth: 80
            spacing: 6

            Text {
                visible: root.rank <= 3
                text: "🏅"
                font.pixelSize: 13
                color: root.rank === 1 ? "#F5C451" : (root.rank === 2 ? "#C8D0D8" : "#C97C4B")
            }

            Text {
                text: root.rank
                font.pixelSize: 13
                font.weight: root.isPlayer || root.rank <= 3 ? Font.DemiBold : Font.Normal
                color: root.isPlayer ? Theme.gold : Theme.textPrimary
            }
        }

        Text {
            Layout.fillWidth: true
            text: root.entry ? (root.isPlayer ? root.entry.name + " (вы)" : root.entry.name) : ""
            font.pixelSize: 13
            font.weight: root.isPlayer ? Font.DemiBold : Font.Normal
            color: root.isPlayer ? Theme.gold : Theme.textPrimary
        }

        Text {
            Layout.preferredWidth: 80
            text: root.entry ? root.entry.level : 1
            font.pixelSize: 13
            font.weight: root.isPlayer ? Font.DemiBold : Font.Normal
            color: root.isPlayer ? Theme.gold : Theme.textPrimary
            horizontalAlignment: Text.AlignRight
        }
    }
}
