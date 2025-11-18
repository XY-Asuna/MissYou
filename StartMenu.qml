import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

Item {
    id:startMeun
    anchors.fill: parent
    Image {
        id: background
        source: "qrc:///bg/source/background_image/start_meun_bg.jpg"
        opacity: 0.8
        sourceSize: Qt.size(background.width/2, background.height/2)
        anchors.fill: parent
        fillMode: Image.PreserveAspectCrop
    }
    ColumnLayout{
        id:mainLayout
        anchors.fill: parent
        spacing: 40
        anchors.leftMargin: 40
        Text {
            id: gametitle
            text: qsTr("MissYou")
            color: "white"
            font{
                pixelSize: 80;
                italic:true
            }
            anchors.left: parent.left
            anchors.leftMargin: 100
            anchors.top: parent.top
            anchors.topMargin: 80
            //标题动画效果
            //阴影
        }
        component Mybutton: Button{
            id:button_class
            property color normalColor: "white"        // 正常状态文字颜色 黑色
            property color hoveredColor: "lightgray"     // 悬停状态文字颜色
            property color pressedColor: "darkgray"    // 按下状态文字颜色
            property int textSize: 40
            flat:true
            focusPolicy: Qt.NoFocus
            highlighted: false
            background:Rectangle{
                visible: false
            }
            contentItem:Text {
                text:button_class.text
                color: button_class.hovered ? button_class.hoveredColor :
                       button_class.pressed ? button_class.pressedColor : button_class.normalColor
                font.pixelSize: button_class.textSize
            }
            /*onClicked:{
                startMeun.parent.source=""
            }*/
        }
        ColumnLayout{
            id:meunbuttons
            anchors.right: parent.right
            anchors.rightMargin: 150
            anchors.top: gametitle.bottom
            anchors.topMargin: 70
            Mybutton{
                id:startgame
                text: "开始游戏"
                onClicked: {
                    startmenu.active=false
                    mainWindow.gamescene_loader()
                }
            }
            Mybutton{
                id:setting
                text: "设置"
            }
            Mybutton{
                id:load
                text: "读档"
            }
            Mybutton{
                id:quit
                text: "退出"
            }
        }
    }
}
