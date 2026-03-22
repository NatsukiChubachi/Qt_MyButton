import QtQuick

Window {
    width: 640
    height: 480
    visible: true

    MyButton {
        width: 200
        height: 80

        // anchors.top: parent.top
        // anchors.topMargin: 50
        // anchors.left: parent.left
        // anchors.leftMargin: 20
        anchors.centerIn: parent

        onClicked: {
            console.log("MyButtonが押されました")
        }
    }
}
