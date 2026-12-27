import QtQuick
import QtQuick.Controls.Basic

ApplicationWindow {
    id: window
    width: 1920
    height: 1080
    visible: true
    title: qsTr("Sabrina's World")
    visibility: GameController.telaCheia ? Window.FullScreen : Window.Windowed

    FontLoader {
        id: fonteStardew
        source: "font/fonts/stardew-item-font.otf"
    }

    Image {
        id: main_bg
        anchors.fill: parent
        source: "images/backgrounds/cenario09_pixel_1280.png"
        smooth: false

        property point posMouse: Qt.point(0, 0)

        HoverHandler {
            id: mouse
            cursorShape: Qt.BlankCursor
            onPointChanged: main_bg.posMouse = point.position
        }

        MusicPlayer {
            visible: GameController.estado === GameController.Menu_P
                     || GameController.estado === GameController.Menu_S
            volume: GameController.volumeMusica
            id: player
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.margins: 40
            escala: 3
            onCursorMovido: (sx, sy) => main_bg.posMouse = main_bg.mapFromItem(null, sx, sy)

            faixas: [
                {
                    titulo: "Espresso",
                    arquivo: "musics/espresso.mp3",
                    disco: "images/discos/vinil_espresso.png"
                },
                {
                    titulo: "Juno",
                    arquivo: "musics/Juno.mp3",
                    disco: "images/discos/juno_vinil.png"
                },
                {
                    titulo: "Feather",
                    arquivo: "musics/feather.mp3",
                    disco: "images/discos/feather_vinil.png"
                },
                {
                    titulo: "House Tour",
                    arquivo: "musics/house_tour.mp3",
                    disco: "images/discos/house_tour_vinil.png"
                },
                {
                    titulo: "Taste",
                    arquivo: "musics/taste.mp3",
                    disco: "images/discos/taste_vinil.png"
                },
                {
                    titulo: "Tears",
                    arquivo: "musics/tears.mp3",
                    disco: "images/discos/tears_vinil.png"
                },
                {
                    titulo: "Please Please Please",
                    arquivo: "musics/please.mp3",
                    disco: "images/discos/please_vinil.png"
                },
                {
                    titulo: "Manchild",
                    arquivo: "musics/manchild.mp3",
                    disco: "images/discos/manchild_vinil.png"
                }
            ]
        }

        MenuPrincipal {
            id: menu_principal
            visible: GameController.estado === GameController.Menu_P
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 60
            anchors.horizontalCenter: parent.horizontalCenter

            onEscolhido: (acao) => {
                if (acao === "iniciar"){
                    GameController.menuSecundario()
                } else if (acao === "opcoes"){
                    GameController.opcoes()
                }
                else if (acao === "sair"){
                    GameController.sair()
                }
            }
        }

        MenuSecundario {
            id: menu_secundario
            visible: GameController.estado === GameController.Menu_S

            anchors.bottom: parent.bottom
            anchors.bottomMargin: 60
            anchors.horizontalCenter: parent.horizontalCenter

            onEscolhido: (acao) => {
                if (acao === "novo"){
                    GameController.iniciarJogo()
                } else if (acao === "carregar"){
                    GameController.carregarSave()
                }
                else if (acao === "voltar"){
                    GameController.menuPrincipal()
                }
            }
        }
        Loader {
            id: telaLoader

            anchors.fill: parent
            source: {
                switch (GameController.estado) {
                case GameController.Options: return "Options.qml"
                case GameController.Save: return "LoadSave.qml"
                case GameController.Jogando:
                case GameController.Pausado: return "Fase" + GameController.faseAtual + ".qml"
                default: return ""
                }
            }
        }

        Image {
            id: cursorImg
            z: 9999
            smooth: false
            width: sourceSize.width
            height: sourceSize.height

            readonly property bool maoAtiva: player.sobreClicavel || menu_principal.sobreClicavel
            || menu_secundario.sobreClicavel || (telaLoader.item as TelaBase)?.sobreClicavel === true

            visible: mouse.hovered || maoAtiva
            source: maoAtiva ? "images/cursor/mao_pixelart.png"
                             : "images/cursor/seta_pixelart.png"

            readonly property point hot: maoAtiva ? Qt.point(17, 1) : Qt.point(1, 1)
            x: main_bg.posMouse.x - hot.x
            y: main_bg.posMouse.y - hot.y
        }
    }
}
