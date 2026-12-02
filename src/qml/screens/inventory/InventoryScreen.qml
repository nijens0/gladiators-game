import QtQuick
import QtQuick.Layouts
import Gladiators

RowLayout {
    id: root
    spacing: 16
    property int selectedIndex: -1

    readonly property var selectedItem: (selectedIndex >= 0 && selectedIndex < game.inventoryItems.length)
                                        ? game.inventoryItems[selectedIndex]
                                        : null

    Connections {
        target: game
        function onInventoryChanged() {
            if (root.selectedIndex >= game.inventoryItems.length) {
                root.selectedIndex = game.inventoryItems.length - 1
            }
        }
    }

    BackpackPanel {
        Layout.fillWidth: true
        Layout.fillHeight: true
        selectedIndex: root.selectedIndex
        selectedItem: root.selectedItem
        onItemSelected: function(idx) {
            root.selectedIndex = idx
        }
        onEquipRequested: {
            if (root.selectedItem) game.equipInventoryItem(root.selectedIndex)
        }
        onUnequipRequested: {
            if (root.selectedItem) game.unequipInventoryItem(root.selectedIndex)
        }
    }

    EquippedPanel {
        Layout.preferredWidth: 270
        Layout.fillHeight: true
    }
}
