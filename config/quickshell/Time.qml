import Quickshell
import QtQuick
import Qt5Compat.GraphicalEffects

Rectangle {

  id: root
  implicitWidth: contentRow.width + 25
  implicitHeight: 28

  property var theme
  property string timeFormat: "hh:mm  dd MMM yyyy"

  color: root.theme ? root.theme.accent : "#333"
  radius: 15

  Row {
    id: contentRow
    anchors.centerIn: parent
    spacing: 10
    width: 180

    Item{
      width: 20
      height: 20
      anchors.verticalCenter: parent.verticalCenter

      Image{
        id: icon
        source: "icons/clock.svg"
        sourceSize.width: 20
        sourceSize.height: 20
        visible: false
      }

      ColorOverlay {
        implicitWidth: icon.implicitWidth
        implicitHeight: icon.implicitHeight
        anchors.fill: icon
        source: icon
        color: root.theme.foreground
        anchors.verticalCenter: parent.verticalCenter
      }
    }

    Text {
      id: timeLabel
      anchors.verticalCenter: parent.verticalCenter
      color: root.theme.foreground
      font.pixelSize: root.theme.fontSize
      font.bold: true
      font.family: (root.theme && root.theme.mainFont) ? root.theme.mainFont : "Sans"
      text: Qt.formatDateTime(new Date(), root.timeFormat)
    }

  }

  Timer {
    interval: 1000
    running: true
    repeat: true
    onTriggered: {
      var now = new Date();
      timeLabel.text = Qt.formatDateTime(now, root.timeFormat)
    }
  }

}
