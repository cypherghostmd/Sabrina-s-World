import QtQuick

TelaBase {
    id: fase

    property url fundo: ""
    property real chaoRelativo: 0
    property real alturaSabrina: 0.28
    property int pontosAoConcluir: 100

    readonly property bool pausado: GameController.estado === GameController.Pausado
    property bool posicionada: false
    property bool concluida: false
    property string mensagem: ""

    sobreClicavel: pausado && (btnRetomar.hovered || btnSalvar.hovered || btnMenu.hovered)

    focus: true

    FontLoader {
        id: fonteStardew
        source: "font/fonts/stardew-item-font.otf"
    }

    Image {
        anchors.fill: parent
        source: fase.fundo
        smooth: false
    }

    Player {
        id: sabrina
        larguraMundo: fase.width
        chao: fase.height * fase.chaoRelativo
        larguraCorpo: spriteSabrina.width
    }

    SpriteSabrina {
        id: spriteSabrina
        visible: fase.posicionada
        personagem: sabrina
        alturaAlvo: fase.height * fase.alturaSabrina
    }

    FrameAnimation {
        running: GameController.estado === GameController.Jogando
                 && fase.posicionada && !fase.concluida
        onTriggered: sabrina.atualizar(frameTime)
    }

    Connections {
        target: sabrina
        function onXChanged() {
            if (fase.posicionada && !fase.concluida
                && sabrina.x >= sabrina.larguraMundo - sabrina.larguraCorpo / 2 - 1){
                    fase.concluir()
            }
        }
    }

    Rectangle {
        x: 24
        y: 24
        width: hud.implicitWidth + 36
        height: hud.implicitHeight + 20
        color: "#CBB3EC"
        border.color: "#9B80D4"
        border.width: 3

        Text {
            id: hud
            anchors.centerIn: parent
            text: qsTr("Stage ") + GameController.faseAtual + " / " + GameController.totalFases
                  + "     " + qsTr("Points ") + GameController.points
            font.family: fonteStardew.name
            font.pixelSize: 26
            color: "#F0E6FA"
            renderType: Text.NativeRendering
        }
    }

    Text {
        id: dica
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 24
        text: qsTr("A/D or Left/Right move    Space jump    Z kick    X kiss    Esc pause")
        font.family: fonteStardew.name
        font.pixelSize: 24
        color: "#F0E6FA"
        style: Text.Outline
        styleColor: "#2D2669"
        renderType: Text.NativeRendering

        SequentialAnimation on opacity {
            running: true
            PauseAnimation {
                duration: 7000
            }
            NumberAnimation {
                to: 0;
                duration: 1200
            }
        }
    }

    Rectangle {
        anchors.fill: parent
        visible: fase.pausado
        color: "#99000000"

        MouseArea {
            anchors.fill: parent
        }

        Column {
            anchors.centerIn: parent
            spacing: 10

            CaixaInfo {
                anchors.horizontalCenter: parent.horizontalCenter
                texto: qsTr("Paused")
                tamanho: 38
            }

            CaixaInfo {
                anchors.horizontalCenter: parent.horizontalCenter
                visible: fase.mensagem.length > 0
                texto: fase.mensagem
                tamanho: 24
                comDivisor: false
            }

            BotaoPixel {
                id: btnRetomar
                anchors.horizontalCenter: parent.horizontalCenter
                texto: qsTr("Resume")
                onClicado: GameController.retomar()
            }

            BotaoPixel {
                id: btnSalvar
                anchors.horizontalCenter: parent.horizontalCenter
                texto: qsTr("Save game")
                onClicado: {
                    if (GameController.salvar()){
                        fase.mensagem = qsTr("Game saved!")
                    }
                }
            }

            BotaoPixel {
                id: btnMenu
                anchors.horizontalCenter: parent.horizontalCenter
                texto: qsTr("Main menu")
                onClicado: GameController.menuPrincipal()
            }
        }
    }

    Connections {
        target: GameController
        function onErroSave(mensagem) {
            fase.mensagem = mensagem
        }
    }

    onPausadoChanged: mensagem = ""

    function iniciar() {
        if (posicionada || width <= 0 || height <= 0){
            return
        }
        sabrina.posicionar(width * 0.1)
        posicionada = true
    }

    function alternarPausa() {
        if (GameController.estado === GameController.Jogando) {
            sabrina.soltarTeclas()
            GameController.pausar()
        } else if (pausado) {
            GameController.retomar()
        }
    }

    function concluir() {
        concluida = true
        sabrina.soltarTeclas()
        GameController.points += pontosAoConcluir
        Qt.callLater(function() {
            GameController.proximaFase()
        })
    }

    onWidthChanged: iniciar()
    onHeightChanged: iniciar()

    Component.onCompleted: {
        forceActiveFocus()
        iniciar()
    }

    Keys.onPressed: (event) => {
        if (event.key === Qt.Key_Escape) {
            if (!event.isAutoRepeat){
                alternarPausa()
            }
            event.accepted = true
            return
        }
        if (GameController.estado !== GameController.Jogando){
            return
        }
        event.accepted = sabrina.teclaPressionada(event.key, event.isAutoRepeat)
    }

    Keys.onReleased: (event) => {
        if (event.isAutoRepeat){
            return
        }
        event.accepted = sabrina.teclaSolta(event.key)
    }
}
