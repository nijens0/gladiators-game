import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Gladiators

ApplicationWindow {
    id: window
    width: 900
    height: 600
    minimumWidth: 900
    maximumWidth: 900
    minimumHeight: 600
    maximumHeight: 600
    visible: true
    title: "Гладиаторы"
    color: Theme.bgWindow

    property int currentTab: 0

    Shortcut {
        sequence: "Escape"
        enabled: game.inGame
        onActivated: {
            if (!exitToMenuDialog.opened) {
                exitToMenuDialog.open()
            }
        }
    }

    Connections {
        target: game
        function onBattleStarted() {
            window.currentTab = 4
        }
        function onInGameChanged() {
            if (game.inGame) {
                window.currentTab = 0
            }
        }
        function onBattleChanged() {
            if (!game.battleActive && window.currentTab === 4) {
                window.currentTab = 3
            }
        }
    }

    StartScreen {
        anchors.fill: parent
        visible: !game.inGame
        onPlayRequested: {
            if (!game.startGame()) {
                createDialog.openForNew()
            }
        }
        onResetRequested: resetConfirmDialog.open()
        onExitRequested: Qt.quit()
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 0
        visible: game.inGame

        AppTabBar {
            Layout.fillWidth: true
            currentIndex: window.currentTab
            battleEnabled: game.battleActive
            goldAmount: game.playerGold
            onTabSelected: function(index) {
                window.currentTab = index
            }
        }

        StackLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.margins: 16
            currentIndex: window.currentTab

            CharacterScreen {}
            InventoryScreen {}
            ShopScreen {}
            ArenaScreen {}
            BattleScreen {}
            RatingScreen {}
        }
    }

    CreateGladiatorDialog {
        id: createDialog
        onConfirmed: function(name) {
            game.createNewPlayer(name)
        }
    }

    ConfirmDialog {
        id: resetConfirmDialog
        dialogTitle: "Сброс прогресса"
        message: "Удалить сохранение? Гладиатор, вещи и победы на арене будут потеряны навсегда."
        confirmText: "Сбросить"
        cancelText: "Отмена"
        dangerConfirm: true
        onAccepted: game.resetProgress()
    }

    ConfirmDialog {
        id: exitToMenuDialog
        dialogTitle: "Выход в меню"
        message: "Выйти в главное меню? Текущий прогресс будет сохранён."
        confirmText: "В меню"
        cancelText: "Остаться"
        onAccepted: game.exitToMenu()
    }
}
