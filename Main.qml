import QtQuick

Window {
    id:mainWindow
    width: 1280
    height: 720
    visible: true
    title: qsTr("MissYou")

    Loader{
        id: startmenu
        anchors.fill: parent
        source: "StartMenu.qml"
    }
    Loader{
        id:gamescene
        anchors.fill:parent
        source:"GameScene.qml"
        active: false
    }
    function gamescene_loader()
    {
        gamescene.active=true
    }
}
