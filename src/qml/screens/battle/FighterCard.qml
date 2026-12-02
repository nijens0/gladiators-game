import QtQuick
import QtQuick.Layouts
import Gladiators

SectionCard {
    id: root
    property string fighterName: ""
    property int fighterLevel: 1
    property int hp: 0
    property int maxHp: 100
    property bool isOpponent: false

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 18
        spacing: 10

        Item { Layout.fillHeight: true }

        FighterAvatar {
            Layout.alignment: Qt.AlignHCenter
            isOpponent: root.isOpponent
            implicitWidth: 92
            implicitHeight: 92
        }

        Text {
            Layout.alignment: Qt.AlignHCenter
            Layout.fillWidth: true
            horizontalAlignment: Text.AlignHCenter
            text: root.fighterName
            font.pixelSize: 20
            font.weight: Font.Bold
            color: Theme.textPrimary
            elide: Text.ElideRight
        }

        Text {
            Layout.alignment: Qt.AlignHCenter
            text: "Уровень " + root.fighterLevel
            font.pixelSize: 12
            color: Theme.textSecondary
        }

        HpBar {
            Layout.fillWidth: true
            Layout.topMargin: 4
            current: root.hp
            maximum: root.maxHp
        }

        Item { Layout.fillHeight: true }
    }
}
