import QtQuick
import QtQuick.Controls
import Gladiators

Button {
    id: root
    property bool danger: false
    implicitHeight: 40
    implicitWidth: 120
    HoverHandler {
        cursorShape: root.enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
    }

    background: Rectangle {
        radius: Theme.radiusMd
        color: !root.enabled ? "#191512"
             : (root.down ? "#2B221B" : (root.hovered ? "#2F261F" : Theme.bgCardInner))
        border.color: !root.enabled ? Theme.borderSubtle
                    : (root.danger ? Theme.borderRed : (root.hovered ? Theme.goldDark : Theme.borderSubtle))
        border.width: 1
    }

    contentItem: Text {
        text: root.text
        font.pixelSize: 13
        font.weight: Font.Medium
        color: !root.enabled ? Theme.textMuted
             : (root.danger ? Theme.dangerRed : Theme.textPrimary)
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }
}
