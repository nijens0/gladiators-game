import QtQuick
import QtQuick.Layouts
import Gladiators

SectionCard {
    id: root
    property int selectedIndex: -1
    property var selectedItem: null
    signal itemSelected(int index)
    signal equipRequested()
    signal unequipRequested()

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 18
        spacing: 12

        RowLayout {
            Layout.fillWidth: true
            Text {
                text: "РЮКЗАК"
                font.pixelSize: 12
                font.weight: Font.DemiBold
                font.letterSpacing: 1
                color: Theme.textSecondary
            }
            Item { Layout.fillWidth: true }
            Text {
                text: game.inventoryItems.length + " шт."
                font.pixelSize: 12
                color: Theme.textSecondary
            }
        }

        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true

            GridView {
                id: grid
                anchors.fill: parent
                clip: true
                cellWidth: 110
                cellHeight: 108
                model: game.inventoryItems

                delegate: Item {
                    width: grid.cellWidth
                    height: grid.cellHeight

                    InventoryItemTile {
                        anchors.fill: parent
                        anchors.margins: 4
                        itemData: modelData
                        selected: modelData.index === root.selectedIndex
                        onClicked: root.itemSelected(modelData.index)
                        onDoubleClicked: {
                            root.itemSelected(modelData.index)
                            if (modelData.isEquipped) {
                                root.unequipRequested()
                            } else {
                                root.equipRequested()
                            }
                        }
                    }
                }
            }

            Text {
                anchors.centerIn: parent
                visible: game.inventoryItems.length === 0
                text: "Рюкзак пуст.\nКупите снаряжение в магазине."
                horizontalAlignment: Text.AlignHCenter
                font.pixelSize: 13
                color: Theme.textMuted
            }
        }

        ItemActionBar {
            Layout.fillWidth: true
            selectedItem: root.selectedItem
            onEquipClicked: root.equipRequested()
            onUnequipClicked: root.unequipRequested()
        }
    }
}
