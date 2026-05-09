import QtQuick
import org.kde.plasma.plasmoid

WallpaperItem {
  id: root

  Timer {
    interval: 60000
    running: true
    repeat: true
    triggeredOnStart: true
    onTriggered: updateLogic()
  }

  Image {
    id: img1
    anchors.fill: parent
    fillMode: Image.PreserveAspectCrop
    asynchronous: true
  }

  Image {
    id: img2
    anchors.fill: parent
    fillMode: Image.PreserveAspectCrop
    asynchronous: true
    opacity: 0.0
  }

  function updateLogic() {
    var arr = ["01-Early-Morning.png", "02-Mid-Morning.png", "03-Late-Morning.png", "04-Early-Afternoon.png", "05-Mid-Afternoon.png", "06-Late-Afternoon.png", "07-Early-Evening.png", "08-Mid-Evening.png", "09-Late-Evening.png", "10-Early-Night.png", "11-Mid-Night.png", "12-Late-Night.png"];
    var d = new Date();
    var mins = d.getHours() * 60 + d.getMinutes();
    // 1440 minutes / 12 images = 120 minutes per image
    var idx = Math.floor(mins / 120);
    var nextIdx = (idx + 1) % 12;
    var prog = (mins % 120) / 120.0;

    // Portable relative path
    var path = "../images/";
    img1.source = path + arr[idx];
    img2.source = path + arr[nextIdx];
    img2.opacity = prog;
  }
}
