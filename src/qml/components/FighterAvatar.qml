import QtQuick
import Gladiators

Rectangle {
    id: root
    property bool isOpponent: false
    property color ringColor: isOpponent ? Theme.borderRed : Theme.borderGold
    property color helmetColor: isOpponent ? "#9DA5AE" : Theme.gold
    property color crestColor: isOpponent ? "#8E2828" : "#B23232"

    implicitWidth: 96
    implicitHeight: 96
    radius: width / 2
    color: "#1B1612"
    border.color: ringColor
    border.width: 2

    onHelmetColorChanged: helmetCanvas.requestPaint()
    onCrestColorChanged: helmetCanvas.requestPaint()

    Canvas {
        id: helmetCanvas
        anchors.fill: parent
        anchors.margins: 14

        onPaint: {
            var ctx = getContext("2d");
            ctx.clearRect(0, 0, width, height);
            var w = width;
            var h = height;

            // Crest
            ctx.fillStyle = root.crestColor;
            ctx.beginPath();
            ctx.arc(w * 0.50, h * 0.34, w * 0.25, Math.PI, 0, false);
            ctx.lineTo(w * 0.68, h * 0.38);
            ctx.lineTo(w * 0.32, h * 0.38);
            ctx.closePath();
            ctx.fill();

            // Helmet body
            ctx.fillStyle = root.helmetColor;
            ctx.beginPath();
            ctx.arc(w * 0.50, h * 0.50, w * 0.26, Math.PI, 0, false);
            ctx.lineTo(w * 0.76, h * 0.84);
            ctx.lineTo(w * 0.58, h * 0.84);
            ctx.lineTo(w * 0.58, h * 0.62);
            ctx.lineTo(w * 0.54, h * 0.62);
            ctx.lineTo(w * 0.54, h * 0.52);
            ctx.lineTo(w * 0.46, h * 0.52);
            ctx.lineTo(w * 0.46, h * 0.62);
            ctx.lineTo(w * 0.42, h * 0.62);
            ctx.lineTo(w * 0.42, h * 0.84);
            ctx.lineTo(w * 0.24, h * 0.84);
            ctx.closePath();
            ctx.fill();
        }
    }
}
