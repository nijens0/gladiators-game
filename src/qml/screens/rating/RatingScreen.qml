import QtQuick
import QtQuick.Layouts
import Gladiators

ColumnLayout {
    spacing: 12

    RowLayout {
        Layout.fillWidth: true

        Text {
            text: "Зал славы"
            font.pixelSize: 22
            font.weight: Font.Bold
            color: Theme.textPrimary
        }

        Item { Layout.fillWidth: true }

        Rectangle {
            implicitWidth: rankLabel.implicitWidth + 24
            implicitHeight: 30
            radius: 15
            color: Theme.bgCardInner
            border.color: Theme.borderGold
            border.width: 1

            Text {
                id: rankLabel
                anchors.centerIn: parent
                text: "Ваше место: " + game.playerRank
                font.pixelSize: 12
                font.weight: Font.DemiBold
                color: Theme.gold
            }
        }
    }

    SectionCard {
        Layout.fillWidth: true
        Layout.fillHeight: true

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 1
            spacing: 0

            Rectangle {
                Layout.fillWidth: true
                implicitHeight: 38
                color: Theme.bgHeader
                radius: Theme.radiusLg

                Rectangle {
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.bottom: parent.bottom
                    height: 12
                    color: Theme.bgHeader
                }

                Rectangle {
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.bottom: parent.bottom
                    height: 1
                    color: Theme.borderSubtle
                }

                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 18
                    anchors.rightMargin: 18

                    Text {
                        Layout.preferredWidth: 80
                        text: "МЕСТО"
                        font.pixelSize: 11
                        font.weight: Font.DemiBold
                        color: Theme.textMuted
                    }
                    Text {
                        Layout.fillWidth: true
                        text: "ИМЯ"
                        font.pixelSize: 11
                        font.weight: Font.DemiBold
                        color: Theme.textMuted
                    }
                    Text {
                        Layout.preferredWidth: 80
                        text: "УРОВЕНЬ"
                        font.pixelSize: 11
                        font.weight: Font.DemiBold
                        color: Theme.textMuted
                        horizontalAlignment: Text.AlignRight
                    }
                }
            }

            ListView {
                id: ratingList
                Layout.fillWidth: true
                Layout.fillHeight: true
                clip: true
                model: game.ratingEntries

                delegate: RatingRow {
                    width: ratingList.width
                    entry: modelData
                }
            }
        }
    }
}
