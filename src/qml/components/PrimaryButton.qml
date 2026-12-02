import QtQuick
import QtQuick.Controls
import Gladiators

Button {
    id: root
    implicitHeight: 40
    implicitWidth: 150
    HoverHandler {
        cursorShape: root.enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
    }

    background: Rectangle {
        radius: Theme.radiusMd
        gradient: Gradient {
            GradientStop {
                position: 0.0
                color: !root.enabled ? "#3A3229" : (root.down ? "#C59540" : (root.hovered ? "#F0C46E" : Theme.gold))
            }
            GradientStop {
                position: 1.0
                color: !root.enabled ? "#2D2720" : (root.down ? "#9F7429" : (root.hovered ? "#D4A34C" : Theme.goldDark))
            }
        }
        border.color: root.enabled ? "#F5CE7E" : Theme.borderSubtle
        border.width: 1
    }

    contentItem: Text {
        text: root.text
        font.pixelSize: 14
        font.weight: Font.DemiBold
        color: root.enabled ? "#1B140C" : Theme.textMuted
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }
}
