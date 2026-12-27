import QtQuick

TelaBase {
    id: options

    signal cursorMovido(real sx, real sy)
    property point posMouse: Qt.point(0, 0)

    HoverHandler {
        id: mouse
        cursorShape: Qt.BlankCursor
        onPointChanged: options.posMouse = point.position
    }

    sobreClicavel: areaVolume.containsMouse || areaVolume.pressed
                   || btnTela.hovered || btnVoltar.hovered
    readonly property real passoVolume: 0.05

    onCursorMovido: (sx, sy) => options.posMouse = options.mapFromItem(null, sx, sy)

    focus: true
    Component.onCompleted: forceActiveFocus()

    FontLoader {
        id: fonteStardew
        source: "font/fonts/stardew-item-font.otf"
    }

    Image {
        id: painel
        signal cursorMovido(real sx, real sy)

        source: "images/utils/load.png"
        anchors.centerIn: parent
        width: 160 * 3
        height: 174 * 3
        smooth: false

        Column {
            anchors.top: parent.top
            anchors.topMargin: 60
            anchors.horizontalCenter: parent.horizontalCenter
            width: parent.width
            spacing: 10

            CaixaInfo {
                anchors.horizontalCenter: parent.horizontalCenter
                texto: qsTr("Options")
                tamanho: 38
            }

            CaixaInfo {
                anchors.horizontalCenter: parent.horizontalCenter
                comDivisor: false
                tamanho: 26
                texto: qsTr("Music ") + Math.round(GameController.volumeMusica * 100) + "%"
            }

            Item {
                id: slider
                anchors.horizontalCenter: parent.horizontalCenter
                width: 117 * 3
                height: 36

                Rectangle {
                    id: trilho
                    width: parent.width
                    height: 14
                    anchors.verticalCenter: parent.verticalCenter
                    color: "#F0E6FA"
                    border.color: "#9B80D4"
                    border.width: 3
                }

                Rectangle {
                    id: preenchimento
                    x: 3
                    width: (trilho.width - 6) * GameController.volumeMusica
                    height: trilho.height - 6
                    anchors.verticalCenter: parent.verticalCenter
                    color: "#2D2669"
                }

                Rectangle {
                    width: 12
                    height: 30
                    x: 3 + preenchimento.width - width / 2
                    anchors.verticalCenter: parent.verticalCenter
                    color: "#2D2669"
                    border.color: "#F0E6FA"
                    border.width: 2
                }

                MouseArea {
                    id: areaVolume
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.BlankCursor

                    function ajustar(px) {
                        GameController.volumeMusica = Math.min(Math.max((px - 3) / (width - 6), 0), 1)
                    }
                    onPressed: (mouse) => ajustar(mouse.x)
                    onPositionChanged: (mouse) => { if (pressed) ajustar(mouse.x) }
                }
            }

            BotaoPixel {
                id: btnTela
                anchors.horizontalCenter: parent.horizontalCenter
                texto: GameController.telaCheia ? qsTr("Fullscreen: On") : qsTr("Fullscreen: Off")
                onClicado: GameController.telaCheia = !GameController.telaCheia
            }

            BotaoPixel {
                id: btnVoltar
                anchors.horizontalCenter: parent.horizontalCenter
                texto: qsTr("Go back")
                onClicado: GameController.menuPrincipal()
            }
        }
    }

    Keys.onEscapePressed: GameController.menuPrincipal()
    Keys.onLeftPressed: GameController.volumeMusica = Math.max(0, GameController.volumeMusica - passoVolume)
    Keys.onRightPressed: GameController.volumeMusica = Math.min(1, GameController.volumeMusica + passoVolume)
    Keys.onReturnPressed: GameController.menuPrincipal()
}
