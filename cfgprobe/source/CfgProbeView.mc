import Toybox.Application;
import Toybox.Graphics;
import Toybox.System;
import Toybox.WatchUi;

// Draws what the app can see: one settings property, the launch counter,
// the memory budget, the device part number and the Connect IQ version.
class CfgProbeView extends WatchUi.View {

    function initialize() {
        View.initialize();
    }

    // Turn any value into text, including null.
    function show(v) {
        if (v == null) {
            return "(null)";
        }
        return v.toString();
    }

    function onUpdate(dc) {
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
        dc.clear();

        var stats = System.getSystemStats();
        var ds = System.getDeviceSettings();
        var mv = ds.monkeyVersion;

        var lines = [
            "note: " + show(Application.Properties.getValue("note")),
            "launches: " + show(Application.Storage.getValue("launches")),
            "mem used: " + show(stats.usedMemory / 1024) + " KB",
            "mem free: " + show(stats.freeMemory / 1024) + " KB",
            "mem total: " + show(stats.totalMemory / 1024) + " KB",
            "part: " + show(ds.partNumber),
            "CIQ: " + show(mv[0]) + "." + show(mv[1]) + "." + show(mv[2])
        ];

        var step = 40;
        var y = (dc.getHeight() - step * lines.size()) / 2;
        for (var i = 0; i < lines.size(); i++) {
            dc.drawText(dc.getWidth() / 2, y + step * i, Graphics.FONT_XTINY, lines[i], Graphics.TEXT_JUSTIFY_CENTER);
        }
    }
}
