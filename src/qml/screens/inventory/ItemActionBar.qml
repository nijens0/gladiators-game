import QtQuick
import QtQuick.Layouts
import Gladiators

Rectangle {
    id: root
    property var selectedItem: null
    signal equipClicked()
    signal unequipClicked()

    implicitHeight: 54
    radius: Theme.radiusMd
    color: Theme.bgInput
    border.color: Theme.borderSubtle
    border.width: 1

    function formatStats(item) {
        if (!item) return "Выберите предмет в рюкзаке"
        var parts = [item.name]
        if (item.damage > 0) parts.push("урон +" + item.damage)
        if (item.armor > 0) parts.push("броня +" + item.armor)
        if (item.isEquipped) parts.push("надето")
        return parts.join(" · ")
    }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 12
        anchors.rightMargin: 10
        spacing: 10

        Text {
            Layout.fillWidth: true
            text: root.formatStats(root.selectedItem)
            font.pixelSize: 13
            color: root.selectedItem ? Theme.textPrimary : Theme.textMuted
            elide: Text.ElideRight
        }

        SecondaryButton {
            text: "Снять"
            implicitWidth: 92
            implicitHeight: 36
            enabled: root.selectedItem !== null && root.selectedItem.isEquipped
            onClicked: root.unequipClicked()
        }

        PrimaryButton {
            text: "Надеть"
            implicitWidth: 104
            implicitHeight: 36
            enabled: root.selectedItem !== null && !root.selectedItem.isEquipped
            onClicked: root.equipClicked()
        }
    }
}
