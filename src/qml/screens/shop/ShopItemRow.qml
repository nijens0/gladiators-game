import QtQuick
import QtQuick.Layouts
import Gladiators

Rectangle {
    id: root
    property var itemData: ({})
    property bool selected: false
    signal clicked()
    signal doubleClicked()

    implicitHeight: 42
    color: selected ? Theme.bgRowSelected : (mouse.containsMouse ? Theme.bgRowHover : "transparent")

    Rectangle {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        height: 1
        color: "#221C17"
    }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 16
        anchors.rightMargin: 16
        spacing: 8

        RowLayout {
            Layout.fillWidth: true
            spacing: 10

            ItemIcon {
                itemType: root.itemData ? root.itemData.type : 0
                iconColor: root.selected ? Theme.gold : Theme.textSecondary
                implicitWidth: 20
                implicitHeight: 20
            }

            Text {
                Layout.fillWidth: true
                text: root.itemData ? root.itemData.name : ""
                font.pixelSize: 13
                font.weight: root.selected ? Font.DemiBold : Font.Normal
                color: root.selected ? Theme.gold : Theme.textPrimary
                elide: Text.ElideRight
            }
        }

        Text {
            Layout.preferredWidth: 110
            text: root.itemData ? root.itemData.typeName : ""
            font.pixelSize: 13
            color: root.selected ? Theme.gold : Theme.textSecondary
        }

        Text {
            Layout.preferredWidth: 80
            text: root.itemData ? root.itemData.price : 0
            font.pixelSize: 13
            font.weight: Font.Medium
            color: root.itemData && root.itemData.canAfford ? Theme.gold : Theme.dangerRed
            horizontalAlignment: Text.AlignRight
        }

        Text {
            Layout.preferredWidth: 80
            text: root.itemData ? root.itemData.requiredLevel : 1
            font.pixelSize: 13
            font.weight: Font.Medium
            color: root.itemData && root.itemData.meetsLevel ? Theme.textPrimary : Theme.dangerRed
            horizontalAlignment: Text.AlignRight
        }

        Text {
            Layout.preferredWidth: 70
            text: root.itemData && root.itemData.damage > 0 ? root.itemData.damage : "—"
            font.pixelSize: 13
            color: root.itemData && root.itemData.damage > 0 ? Theme.textPrimary : Theme.textMuted
            horizontalAlignment: Text.AlignRight
        }

        Text {
            Layout.preferredWidth: 70
            text: root.itemData && root.itemData.armor > 0 ? root.itemData.armor : "—"
            font.pixelSize: 13
            color: root.itemData && root.itemData.armor > 0 ? Theme.textPrimary : Theme.textMuted
            horizontalAlignment: Text.AlignRight
        }
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
        onDoubleClicked: root.doubleClicked()
    }
}
