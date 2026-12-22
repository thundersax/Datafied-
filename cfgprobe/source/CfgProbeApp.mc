import Toybox.Application;
import Toybox.WatchUi;

class CfgProbeApp extends Application.AppBase {

    function initialize() {
        AppBase.initialize();
    }

    // Count app starts. Shows that Storage survives between runs.
    function onStart(state) {
        var n = Application.Storage.getValue("launches");
        if (n == null) {
            n = 0;
        }
        Application.Storage.setValue("launches", n + 1);
    }

    function getInitialView() {
        return [ new CfgProbeView() ];
    }
}
