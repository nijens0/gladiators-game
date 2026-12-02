import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Gladiators

Rectangle {
    id: root
    property string iconText: ""
    property string statName: ""
    property string statHint: ""
    property int statValue: 1
    property bool canAdd: false
    signal addClicked()

    implicitHeight: 58
    radius: Theme.radiusMd
    color: Theme.bgCardInner
    border.color: Theme.borderSubtle
    border.width: 1

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 14
        anchors.rightMargin: 14
        spacing: 12

        Rectangle {
            width: 34
            height: 34
            radius: Theme.radiusSm
            color: Theme.bgInput
            border.color: Theme.borderSubtle
            border.width: 1

            Text {
                anchors.centerIn: parent
                text: root.iconText
                font.pixelSize: 16
                color: Theme.gold
            }
        }

        ColumnLayout {
            spacing: 2
            Text {
                text: root.statName
                font.pixelSize: 14
                font.weight: Font.Medium
                color: Theme.textPrimary
            }
            Text {
                text: root.statHint
                font.pixelSize: 11
                color: Theme.textMuted
            }
        }

        Item { Layout.fillWidth: true }

        Text {
            text: root.statValue
            font.pixelSize: 18
            font.weight: Font.DemiBold
            color: Theme.textPrimary
            Layout.rightMargin: 6
        }

        Button {
            id: plusBtn
            implicitWidth: 32
            implicitHeight: 32
            enabled: root.canAdd
            HoverHandler {
                cursorShape: plusBtn.enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
            }
            onClicked: root.addClicked()

            background: Rectangle {
                radius: 16
                color: !plusBtn.enabled ? "#2A241E"
                     : (plusBtn.down ? Theme.goldDark : (plusBtn.hovered ? "#F0C46E" : Theme.gold))
                border.color: plusBtn.enabled ? "#F5CE7E" : Theme.borderSubtle
                border.width: 1
            }

            contentItem: Text {
                text: "+"
                font.pixelSize: 17
                font.weight: Font.Bold
                color: plusBtn.enabled ? "#1B140C" : Theme.textMuted
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }
        }
    }
}
