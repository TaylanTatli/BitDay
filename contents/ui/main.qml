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
    id: wallpaperImage
    anchors.fill: parent
    fillMode: Image.PreserveAspectCrop
    asynchronous: true
  }

  function updateLogic() {
    var slots = [
      {
        start: 0,
        file: "12-Late-Night.png"
      },
      {
        start: 300,
        file: "01-Early-Morning.png"
      },
      {
        start: 420,
        file: "02-Mid-Morning.png"
      },
      {
        start: 540,
        file: "03-Late-Morning.png"
      },
      {
        start: 660,
        file: "04-Early-Afternoon.png"
      },
      {
        start: 780,
        file: "05-Mid-Afternoon.png"
      },
      {
        start: 900,
        file: "06-Late-Afternoon.png"
      },
      {
        start: 1020,
        file: "07-Early-Evening.png"
      },
      {
        start: 1140,
        file: "08-Mid-Evening.png"
      },
      {
        start: 1260,
        file: "09-Late-Evening.png"
      },
      {
        start: 1320,
        file: "10-Early-Night.png"
      },
      {
        start: 1380,
        file: "11-Mid-Night.png"
      }
    ];
    var d = new Date();
    var mins = d.getHours() * 60 + d.getMinutes();
    var idx = 0;
    for (var i = 0; i < slots.length; i++) {
      if (mins >= slots[i].start)
        idx = i;
    }

    var path = "../images/";
    wallpaperImage.source = path + slots[idx].file;
  }
}
