import QtQuick
import QtQuick.Layouts
import Gladiators

Rectangle {
    id: root
    property var opponent: ({})
    signal fightClicked()

    readonly property string status: opponent ? opponent.status : "locked"
    readonly property bool isAvailable: status === "available"
    readonly property bool isDefeated: status === "defeated"

    implicitHeight: 48
    radius: Theme.radiusMd
    color: isAvailable ? Theme.bgRowSelected : Theme.bgCardInner
    border.color: isAvailable ? Theme.borderGold : Theme.borderSubtle
    border.width: isAvailable ? 1.5 : 1
    opacity: status === "locked" ? 0.48 : 1.0

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 14
        anchors.rightMargin: 14
        spacing: 12

        Text {
            text: root.isDefeated ? "✓" : (root.isAvailable ? "⚔" : "🔒")
            font.pixelSize: 14
            color: root.isDefeated ? Theme.successGreen : (root.isAvailable ? Theme.gold : Theme.textMuted)
        }

        Text {
            Layout.fillWidth: true
            text: root.opponent.name + " · ур. " + root.opponent.level
            font.pixelSize: 13
            font.weight: root.isAvailable ? Font.DemiBold : Font.Normal
            color: root.isAvailable ? Theme.gold : Theme.textPrimary
        }

        Text {
            text: "HP " + root.opponent.maxHp + " · Урон " + root.opponent.damage + " · Броня " + root.opponent.armor
            font.pixelSize: 12
            color: Theme.textSecondary
        }

        Text {
            Layout.preferredWidth: 92
            horizontalAlignment: Text.AlignRight
            text: root.isDefeated ? "Побеждён" : (root.isAvailable ? "Доступен" : "Закрыт")
            font.pixelSize: 12
            font.weight: Font.Medium
            color: root.isDefeated ? Theme.successGreen : (root.isAvailable ? Theme.gold : Theme.textMuted)
        }
    }

    MouseArea {
        anchors.fill: parent
        enabled: root.isAvailable
        cursorShape: enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
        onDoubleClicked: root.fightClicked()
    }
}
