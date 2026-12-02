import QtQuick
import Gladiators

Rectangle {
    id: root
    radius: Theme.radiusLg
    border.color: Theme.borderSubtle
    border.width: 1
    clip: true

    gradient: Gradient {
        GradientStop { position: 0.0; color: "#4D2C16" }
        GradientStop { position: 1.0; color: "#21160F" }
    }

    Canvas {
        anchors.fill: parent
        onPaint: {
            var ctx = getContext("2d");
            ctx.clearRect(0, 0, width, height);

            // Sun
            ctx.fillStyle = "#E3B35B";
            ctx.beginPath();
            ctx.arc(width * 0.72, height * 0.34, 18, 0, Math.PI * 2);
            ctx.fill();

            // Colosseum tiers
            var tiers = [
                { y: height * 0.34, h: height * 0.22, archW: 26, archH: 16 },
                { y: height * 0.56, h: height * 0.22, archW: 26, archH: 17 },
                { y: height * 0.78, h: height * 0.22, archW: 26, archH: 18 }
            ];

            for (var t = 0; t < tiers.length; t++) {
                var tier = tiers[t];
                ctx.fillStyle = t === 0 ? "#2D2118" : (t === 1 ? "#241A13" : "#1B130E");
                ctx.fillRect(0, tier.y, width, tier.h);

                ctx.fillStyle = "#120D0A";
                var count = Math.ceil(width / 34);
                for (var i = 0; i < count; i++) {
                    var x = i * 34 + 6;
                    ctx.beginPath();
                    ctx.arc(x + tier.archW / 2 - 4, tier.y + 10, 7, Math.PI, 0, false);
                    ctx.lineTo(x + tier.archW / 2 + 3, tier.y + tier.h);
                    ctx.lineTo(x + tier.archW / 2 - 11, tier.y + tier.h);
                    ctx.closePath();
                    ctx.fill();
                }
            }
        }
    }
}
