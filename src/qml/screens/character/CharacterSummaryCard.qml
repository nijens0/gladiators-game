import QtQuick
import QtQuick.Layouts
import Gladiators

SectionCard {
    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 22
        spacing: 14

        FighterAvatar {
            Layout.alignment: Qt.AlignHCenter
            Layout.topMargin: 6
            implicitWidth: 108
            implicitHeight: 108
        }

        Text {
            Layout.alignment: Qt.AlignHCenter
            text: game.playerName
            font.pixelSize: 22
            font.weight: Font.Bold
            color: Theme.textPrimary
        }

        Rectangle {
            Layout.alignment: Qt.AlignHCenter
            implicitWidth: levelText.implicitWidth + 24
            implicitHeight: 28
            radius: 14
            color: Theme.bgCardInner
            border.color: Theme.borderGold
            border.width: 1

            Text {
                id: levelText
                anchors.centerIn: parent
                text: "★  Уровень " + game.playerLevel
                font.pixelSize: 12
                font.weight: Font.DemiBold
                color: Theme.gold
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            Layout.topMargin: 8
            spacing: 6

            RowLayout {
                Layout.fillWidth: true
                Text {
                    text: "★  Опыт"
                    font.pixelSize: 12
                    color: Theme.textSecondary
                }
                Item { Layout.fillWidth: true }
                Text {
                    text: game.playerExperience
                    font.pixelSize: 13
                    font.weight: Font.DemiBold
                    color: "#6DB8E8"
                }
            }

            Rectangle {
                Layout.fillWidth: true
                height: 10
                radius: 5
                color: "#14110F"
                border.color: Theme.borderSubtle
                border.width: 1

                Rectangle {
                    width: parent.width
                    height: parent.height
                    radius: parent.radius
                    opacity: game.playerExperience > 0 ? 1.0 : 0.2
                    gradient: Gradient {
                        orientation: Gradient.Horizontal
                        GradientStop { position: 0.0; color: "#3B8EC4" }
                        GradientStop { position: 1.0; color: "#5EB4EB" }
                    }
                }
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 6

            Text {
                text: "♥  Здоровье"
                font.pixelSize: 12
                color: Theme.textSecondary
            }

            HpBar {
                Layout.fillWidth: true
                current: game.playerHp
                maximum: game.playerMaxHp
            }
        }

        Item { Layout.fillHeight: true }

        RowLayout {
            Layout.alignment: Qt.AlignHCenter
            spacing: 8

            GoldBadge {
                amount: game.playerGold
            }

            Text {
                text: "золота"
                font.pixelSize: 13
                color: Theme.textSecondary
            }
        }
    }
}
