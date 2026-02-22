import Quickshell
import Quickshell.Io
import QtQuick

Item {
  id: root
  implicitWidth: Math.min(trackText.implicitWidth, maxWidth)
  implicitHeight: 24
  property var theme
  property string trackName: "No songs are playing"
  property int maxWidth: 160
  Process {
    id: playerctlProcess
    command: [
      "sh", "-c",
      "playerctl metadata --format '{{ artist }} - {{ title }}' --follow"
    ]
    running: true
    stdout: SplitParser{
      onRead: data => {
        var line = data.trim();
        if (line !== ""){
          root.trackName = line
        }
      }
    }
    stderr: SplitParser{
      onRead: data => {
        root.trackName = "No songs are playing";
      }
    }
  }
  Item {
    id: scrollContainer
    anchors.verticalCenter: parent.verticalCenter
    width: root.implicitWidth
    height: trackText.implicitHeight
    clip: true
    
    Text {
      id: trackText
      text: root.trackName
      color: root.theme ? root.theme.foreground : "#FFF"
      font.family: root.theme ? root.theme.mainFont : "Sans"
      x: 0

      SequentialAnimation on x {
        id: scrollAnim
        running: trackText.implicitWidth > scrollContainer.width
        loops: Animation.Infinite
        PauseAnimation { duration: 2500 }
        NumberAnimation {
          from: 0
          to: scrollContainer.width - trackText.implicitWidth
          duration: (trackText.implicitWidth - scrollContainer.width) * 40
        }
        PauseAnimation { duration: 2000 }
        NumberAnimation {
          to: 0
          duration: 800
          easing.type: Easing.InOutQuad
        }
      }
      onTextChanged: {
        if (trackText.implicitWidth <= scrollContainer.width){
          trackText.x = 0;
        }
      }
    }
  }
}
