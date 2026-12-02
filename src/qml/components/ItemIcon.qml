import QtQuick
import Gladiators

Item {
    id: root
    // 0: WEAPON, 1: ARMOR, 2: HELMET, 3: SHIELD
    property int itemType: 0
    property color iconColor: Theme.gold
    implicitWidth: 28
    implicitHeight: 28

    onItemTypeChanged: canvas.requestPaint()
    onIconColorChanged: canvas.requestPaint()

    Canvas {
        id: canvas
        anchors.fill: parent
        onPaint: {
            var ctx = getContext("2d");
            ctx.clearRect(0, 0, width, height);
            ctx.strokeStyle = root.iconColor;
            ctx.fillStyle = root.iconColor;
            ctx.lineWidth = 2;
            ctx.lineCap = "round";
            ctx.lineJoin = "round";

            var w = width;
            var h = height;

            if (root.itemType === 0) {
                // Sword
                ctx.beginPath();
                ctx.moveTo(w * 0.22, h * 0.78);
                ctx.lineTo(w * 0.78, h * 0.22);
                ctx.moveTo(w * 0.60, h * 0.22);
                ctx.lineTo(w * 0.78, h * 0.22);
                ctx.lineTo(w * 0.78, h * 0.40);
                ctx.moveTo(w * 0.28, h * 0.58);
                ctx.lineTo(w * 0.42, h * 0.72);
                ctx.stroke();
            } else if (root.itemType === 1) {
                // Armor chestplate
                ctx.beginPath();
                ctx.moveTo(w * 0.30, h * 0.22);
                ctx.lineTo(w * 0.42, h * 0.22);
                ctx.lineTo(w * 0.50, h * 0.32);
                ctx.lineTo(w * 0.58, h * 0.22);
                ctx.lineTo(w * 0.70, h * 0.22);
                ctx.lineTo(w * 0.78, h * 0.40);
                ctx.lineTo(w * 0.68, h * 0.46);
                ctx.lineTo(w * 0.68, h * 0.78);
                ctx.lineTo(w * 0.32, h * 0.78);
                ctx.lineTo(w * 0.32, h * 0.46);
                ctx.lineTo(w * 0.22, h * 0.40);
                ctx.closePath();
                ctx.stroke();
            } else if (root.itemType === 2) {
                // Helmet
                ctx.beginPath();
                ctx.arc(w * 0.50, h * 0.48, w * 0.26, Math.PI, 0, false);
                ctx.lineTo(w * 0.76, h * 0.74);
                ctx.lineTo(w * 0.58, h * 0.74);
                ctx.lineTo(w * 0.58, h * 0.56);
                ctx.lineTo(w * 0.42, h * 0.56);
                ctx.lineTo(w * 0.42, h * 0.74);
                ctx.lineTo(w * 0.24, h * 0.74);
                ctx.closePath();
                ctx.stroke();
            } else {
                // Shield
                ctx.beginPath();
                ctx.moveTo(w * 0.26, h * 0.24);
                ctx.lineTo(w * 0.74, h * 0.24);
                ctx.lineTo(w * 0.74, h * 0.54);
                ctx.quadraticCurveTo(w * 0.50, h * 0.82, w * 0.50, h * 0.82);
                ctx.quadraticCurveTo(w * 0.26, h * 0.54, w * 0.26, h * 0.54);
                ctx.closePath();
                ctx.stroke();
            }
        }
    }
}
