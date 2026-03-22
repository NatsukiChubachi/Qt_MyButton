import QtQuick
import QtQuick.Controls

Item {
    id: _root

    width: 100
    height: 100

    signal clicked()

    Rectangle {
        id: _rect

        anchors.fill: parent

        color: (_mouseArea.containsMouse===true) ? "#ff8888" : "#ffffff"
        border.width: 2
        border.color: "#000000"
    }

    Image {
        id: _image

        anchors.left: parent.left
        anchors.leftMargin: 10
        anchors.top: parent.top
        anchors.topMargin: 10
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 10

        width: _image.height
        source: "./MyButtonImage.png"
    }
    Label {
        id: _label

        anchors.verticalCenter: parent.verticalCenter
        anchors.left: _image.right
        anchors.leftMargin: 10

        text: "私のパーツ！"
        color: "#000000"
        font.pixelSize: 16
    }

    MouseArea {
        id: _mouseArea
        anchors.fill: parent

        hoverEnabled: true

        onClicked: _root.clicked()
    }
}
