import QtQuick
import QtQuick.Layouts
import Gladiators

SectionCard {
    id: root
    property string title: "УДАР"
    property bool isBlockMode: false
    property int selectedZone: 0
    signal zoneSelected(int zone)

    readonly property var zones: ["Голова", "Грудь", "Живот", "Ноги"]
    readonly property color accentColor: isBlockMode ? Theme.blockBlue : Theme.borderRed
    readonly property color selectedBg: isBlockMode ? Theme.blockBg : Theme.attackBg

    opacity: enabled ? 1.0 : 0.45

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 10
        spacing: 6

        Text {
            text: root.title
            font.pixelSize: 11
            font.weight: Font.DemiBold
            font.letterSpacing: 1
            color: Theme.textSecondary
        }

        Repeater {
            model: root.zones
            delegate: Rectangle {
                id: zoneItem
                required property int index
                required property string modelData
                readonly property bool isSelected: root.selectedZone === index

                Layout.fillWidth: true
                Layout.fillHeight: true
                radius: Theme.radiusSm
                color: isSelected ? root.selectedBg : (zoneMouse.containsMouse && root.enabled ? Theme.bgRowHover : Theme.bgCardInner)
                border.color: isSelected ? root.accentColor : Theme.borderSubtle
                border.width: 1

                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 10
                    anchors.rightMargin: 10
                    spacing: 8

                    Rectangle {
                        width: 14
                        height: 14
                        radius: 7
                        color: "transparent"
                        border.color: zoneItem.isSelected ? root.accentColor : Theme.textMuted
                        border.width: 1.5

                        Rectangle {
                            visible: zoneItem.isSelected
                            anchors.centerIn: parent
                            width: 7
                            height: 7
                            radius: 3.5
                            color: root.accentColor
                        }
                    }

                    Text {
                        Layout.fillWidth: true
                        text: zoneItem.modelData
                        font.pixelSize: 12
                        font.weight: zoneItem.isSelected ? Font.DemiBold : Font.Normal
                        color: zoneItem.isSelected ? Theme.textPrimary : Theme.textSecondary
                    }
                }

                MouseArea {
                    id: zoneMouse
                    anchors.fill: parent
                    enabled: root.enabled
                    hoverEnabled: true
                    cursorShape: enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
                    onClicked: root.zoneSelected(zoneItem.index)
                }
            }
        }
    }
}
