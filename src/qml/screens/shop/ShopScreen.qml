import QtQuick
import QtQuick.Layouts
import Gladiators

ColumnLayout {
    id: root
    spacing: 12
    property int selectedIndex: 0
    property string feedbackMessage: ""

    readonly property var selectedItem: (selectedIndex >= 0 && selectedIndex < game.shopItems.length)
                                        ? game.shopItems[selectedIndex]
                                        : null

    RowLayout {
        Layout.fillWidth: true

        Text {
            text: "Лавка оружейника"
            font.pixelSize: 22
            font.weight: Font.Bold
            color: Theme.textPrimary
        }

        Item { Layout.fillWidth: true }

        GoldBadge {
            amount: game.playerGold
        }
    }

    SectionCard {
        Layout.fillWidth: true
        Layout.fillHeight: true

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 1
            spacing: 0

            ShopTableHeader {
                Layout.fillWidth: true
            }

            ListView {
                id: shopList
                Layout.fillWidth: true
                Layout.fillHeight: true
                clip: true
                model: game.shopItems

                delegate: ShopItemRow {
                    width: shopList.width
                    itemData: modelData
                    selected: index === root.selectedIndex
                    onClicked: {
                        root.selectedIndex = index
                        root.feedbackMessage = ""
                    }
                    onDoubleClicked: {
                        root.selectedIndex = index
                        if (modelData.canBuy) {
                            root.buySelected()
                        }
                    }
                }
            }
        }
    }

    ShopActionBar {
        Layout.fillWidth: true
        selectedItem: root.selectedItem
        feedbackMessage: root.feedbackMessage
        onBuyClicked: root.buySelected()
    }

    function buySelected() {
        if (!selectedItem) return
        var err = game.buyShopItem(selectedItem.id)
        if (err === "") {
            feedbackMessage = "Куплено: " + selectedItem.name + " (надеть можно в инвентаре)"
        } else {
            feedbackMessage = err
        }
    }
}
