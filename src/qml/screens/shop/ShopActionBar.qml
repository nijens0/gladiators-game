import QtQuick
import QtQuick.Layouts
import Gladiators

RowLayout {
    id: root
    property var selectedItem: null
    property string feedbackMessage: ""
    signal buyClicked()

    spacing: 12

    Text {
        Layout.fillWidth: true
        text: {
            if (root.feedbackMessage !== "") return root.feedbackMessage
            if (!root.selectedItem) return "Выберите предмет"
            var base = root.selectedItem.name + " — " + root.selectedItem.price + " золота"
            if (!root.selectedItem.meetsLevel) return base + " (нужен уровень " + root.selectedItem.requiredLevel + ")"
            if (!root.selectedItem.canAfford) return base + " (не хватает золота)"
            return base
        }
        font.pixelSize: 13
        color: {
            if (root.feedbackMessage.indexOf("Куплено") === 0) return Theme.successGreen
            if (root.selectedItem && !root.selectedItem.canBuy) return Theme.dangerRed
            return Theme.textPrimary
        }
        elide: Text.ElideRight
    }

    PrimaryButton {
        text: "Купить"
        implicitWidth: 120
        implicitHeight: 38
        enabled: root.selectedItem !== null && root.selectedItem.canBuy
        onClicked: root.buyClicked()
    }
}
