import QtQuick

Item {
    id:gameScene
    anchors.fill: parent
    Loader{
        id:dialogboxx
        anchors.fill: parent
        source: "DialogBox.qml"
        z:1
    }
    Image {
        id: background
        source: "qrc:///bg/source/background_image/start_meun_bg.jpg"
        opacity: 0.8
        sourceSize: Qt.size(background.width/2, background.height/2)
        anchors.fill: parent
        fillMode: Image.PreserveAspectCrop
        z:0
    }

}
