import QtQuick
import QtQuick.Layouts
import Gladiators

Rectangle {
    id: root
    property int slotType: 0
    property string slotLabel: ""
    property string itemName: "Пусто"

    readonly property bool isEmpty: itemName === "Пусто"

    implicitHeight: 62
    radius: Theme.radiusMd
    color: Theme.bgCardInner
    border.color: isEmpty ? Theme.borderSubtle : Theme.goldDark
    border.width: 1

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 12
        anchors.rightMargin: 12
        spacing: 12

        ItemIcon {
            itemType: root.slotType
            iconColor: root.isEmpty ? Theme.textMuted : Theme.gold
            implicitWidth: 26
            implicitHeight: 26
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 2

            Text {
                text: root.slotLabel
                font.pixelSize: 11
                color: Theme.textMuted
            }

            Text {
                Layout.fillWidth: true
                text: root.itemName
                font.pixelSize: 13
                font.weight: root.isEmpty ? Font.Normal : Font.Medium
                color: root.isEmpty ? Theme.textMuted : Theme.textPrimary
                elide: Text.ElideRight
            }
        }
    }
}
