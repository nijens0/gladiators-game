import QtQuick
import Gladiators

Rectangle {
    id: root
    property int current: 0
    property int maximum: 100
    property color fillColor: Theme.hpRed
    property color fillEndColor: Theme.hpRedDark

    implicitHeight: 20
    radius: 10
    color: "#14110F"
    border.color: Theme.borderSubtle
    border.width: 1
    clip: true

    readonly property real ratio: maximum > 0 ? Math.max(0, Math.min(1, current / maximum)) : 0

    Rectangle {
        width: parent.width * root.ratio
        height: parent.height
        radius: parent.radius

        Behavior on width {
            NumberAnimation { duration: 180; easing.type: Easing.OutCubic }
        }

        gradient: Gradient {
            orientation: Gradient.Horizontal
            GradientStop { position: 0.0; color: root.fillColor }
            GradientStop { position: 1.0; color: root.fillEndColor }
        }
    }

    Text {
        anchors.centerIn: parent
        text: root.current + " / " + root.maximum
        font.pixelSize: 11
        font.weight: Font.DemiBold
        color: "#FFF7EE"
    }
}
