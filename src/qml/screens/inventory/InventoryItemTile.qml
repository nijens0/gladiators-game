import QtQuick
import QtQuick.Layouts
import Gladiators

Rectangle {
    id: root
    property var itemData: ({})
    property bool selected: false
    signal clicked()
    signal doubleClicked()

    readonly property bool equipped: itemData && itemData.isEquipped === true

    radius: Theme.radiusMd
    color: selected ? Theme.bgRowSelected : (mouse.containsMouse ? Theme.bgRowHover : Theme.bgCardInner)
    border.color: selected ? Theme.borderGold : (equipped ? Theme.goldDark : Theme.borderSubtle)
    border.width: selected ? 1.5 : 1

    Rectangle {
        visible: root.equipped
        anchors.top: parent.top
        anchors.right: parent.right
        anchors.margins: 6
        width: 8
        height: 8
        radius: 4
        color: Theme.successGreen
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 8
        spacing: 6

        Item { Layout.fillHeight: true }

        ItemIcon {
            Layout.alignment: Qt.AlignHCenter
            itemType: root.itemData ? root.itemData.type : 0
            iconColor: root.selected || root.equipped ? Theme.gold : Theme.textSecondary
            implicitWidth: 32
            implicitHeight: 32
        }

        Text {
            Layout.fillWidth: true
            text: root.itemData ? root.itemData.name : ""
            font.pixelSize: 11
            font.weight: root.selected ? Font.DemiBold : Font.Normal
            color: root.selected ? Theme.gold : Theme.textPrimary
            horizontalAlignment: Text.AlignHCenter
            wrapMode: Text.WordWrap
            maximumLineCount: 2
            elide: Text.ElideRight
        }

        Item { Layout.fillHeight: true }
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
