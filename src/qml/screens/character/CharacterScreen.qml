import QtQuick
import QtQuick.Layouts
import Gladiators

RowLayout {
    spacing: 16

    CharacterSummaryCard {
        Layout.preferredWidth: 270
        Layout.fillHeight: true
    }

    CharacterStatsCard {
        Layout.fillWidth: true
        Layout.fillHeight: true
    }
}
