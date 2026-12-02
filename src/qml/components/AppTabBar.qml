import QtQuick
import QtQuick.Layouts
import Gladiators

Rectangle {
    id: root
    property int currentIndex: 0
    property bool battleEnabled: false
    property int goldAmount: 0
    signal tabSelected(int index)

    readonly property var tabs: [
        { title: "Персонаж", icon: "🛡" },
        { title: "Инвентарь", icon: "🎒" },
        { title: "Магазин", icon: "🪙" },
        { title: "Арена", icon: "🏛" },
        { title: "Бой", icon: "⚔" },
        { title: "Рейтинг", icon: "🏆" }
    ]

    implicitHeight: 52
    color: Theme.bgHeader

    Rectangle {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        height: 1
        color: Theme.borderSubtle
    }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 16
        anchors.rightMargin: 16
        spacing: 6

        Repeater {
            model: root.tabs
            delegate: Item {
                id: tabDelegate
                required property int index
                required property var modelData

                readonly property bool isActive: root.currentIndex === index
                readonly property bool isEnabled: index !== 4 || root.battleEnabled

                Layout.preferredWidth: tabContent.implicitWidth + 24
                Layout.fillHeight: true
                opacity: isEnabled ? 1.0 : 0.4

                Row {
                    id: tabContent
                    anchors.centerIn: parent
                    spacing: 6

                    Text {
                        text: modelData.icon
                        font.pixelSize: 13
                        color: tabDelegate.isActive ? Theme.gold : Theme.textSecondary
                        anchors.verticalCenter: parent.verticalCenter
                    }

                    Text {
                        text: modelData.title
                        font.pixelSize: 13
                        font.weight: tabDelegate.isActive ? Font.DemiBold : Font.Normal
                        color: tabDelegate.isActive ? Theme.gold : (tabMouse.containsMouse && tabDelegate.isEnabled ? Theme.textPrimary : Theme.textSecondary)
                        anchors.verticalCenter: parent.verticalCenter
                    }
                }

                Rectangle {
                    visible: tabDelegate.isActive
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.bottom: parent.bottom
                    height: 2
                    color: Theme.gold
                }

                MouseArea {
                    id: tabMouse
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: tabDelegate.isEnabled ? Qt.PointingHandCursor : Qt.ArrowCursor
                    onClicked: {
                        if (tabDelegate.isEnabled) {
                            root.tabSelected(tabDelegate.index)
                        }
                    }
                }
            }
        }

        Item { Layout.fillWidth: true }

        GoldBadge {
            amount: root.goldAmount
            Layout.alignment: Qt.AlignVCenter
        }
    }
}
