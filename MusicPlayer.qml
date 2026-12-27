import QtQuick
import QtMultimedia

Image {
    id: player

    property var faixas: []
    property int escala: 3
    property real volume: 0.5
    property int larguraMaxTitulo: 40
    property int reiniciarAposMs: 3000

    property int indice: 0
    property bool tocarAoCarregar: false
    property bool carregando: false
    readonly property var faixaAtual: faixas.length > 0 ? faixas[indice] : null
    readonly property bool tocando: music_player.playbackState === MediaPlayer.PlayingState || tocarAoCarregar
    readonly property int duracaoMs: carregando ? 0 : music_player.duration
    readonly property real progresso: duracaoMs > 0 ? posicaoMs / duracaoMs : 0
    readonly property int posicaoMs: carregando ? 0 : music_player.position

    signal cursorMovido(real sx, real sy)

    readonly property bool sobreClicavel: mouseBarra.pressed
                                          || hoverBarra.hovered
                                          || hoverAnterior.hovered
                                          || hoverProxima.hovered
                                          || hoverPlay.hovered

    source: "images/utils/music_player.png"
    width: 160 * escala
    height: 174 * escala
    smooth: false

    function formatarTempo(ms) {
        var total = Math.max(0, Math.floor(ms / 1000))
        var min = Math.floor(total / 60)
        var seg = total % 60
        return min + ":" + (seg < 10 ? "0" : "") + seg
    }

    function alternar() {
        if (music_player.playbackState === MediaPlayer.PlayingState){
            music_player.pause()
        } else {
            music_player.play()
        }
    }

    function irParaFaixa(i, tocarDepois) {
        if (faixas.length === 0){
            return
        }
        var novo = (i + faixas.length) % faixas.length
        if (novo === indice) {
            music_player.position = 0
            if (tocarDepois){
                music_player.play()
            }
            return
        }
        carregando = true
        tocarAoCarregar = tocarDepois
        music_player.stop()
        indice = novo
    }

    function proxima() {
        irParaFaixa(indice + 1, tocando)
    }

    function anterior() {
        if (reiniciarAposMs > 0 && posicaoMs > reiniciarAposMs){
            music_player.position = 0
        } else {
            irParaFaixa(indice - 1, tocando)
        }
    }

    MediaPlayer {
        id: music_player
        source: player.faixaAtual ? player.faixaAtual.arquivo : ""
        audioOutput: AudioOutput {
            volume: player.volume
        }

        onMediaStatusChanged: {
            if (mediaStatus === MediaPlayer.LoadedMedia
                || mediaStatus === MediaPlayer.BufferedMedia){
                player.carregando = false
            }

            if (mediaStatus === MediaPlayer.InvalidMedia) {
                player.carregando = false
                player.tocarAoCarregar = false
            }

            if (mediaStatus === MediaPlayer.LoadedMedia && player.tocarAoCarregar) {
                Qt.callLater(function() {
                    music_player.play()
                    player.tocarAoCarregar = false
                })
            } else if (mediaStatus === MediaPlayer.EndOfMedia) {
                player.irParaFaixa(player.indice + 1, true)
            }
        }
    }

    FontLoader {
        id: fonteStardew
        source: "font/fonts/stardew-item-font.otf"
    }

    Image {
        id: vinil
        source: player.faixaAtual ? player.faixaAtual.disco : ""
        x: 30 * player.escala
        y: 14 * player.escala
        width: 100 * player.escala
        height: 100 * player.escala
        smooth: false

        RotationAnimator on rotation {
            from: 0
            to: 360
            duration: 6000
            loops: Animation.Infinite
            paused: !player.tocando
        }
    }

    Text {
        text: player.faixaAtual ? player.faixaAtual.titulo : ""
        font.family: fonteStardew.name
        font.pixelSize: 24
        color: "#2D2669"
        renderType: Text.NativeRendering
        elide: Text.ElideRight
        width: Math.min(implicitWidth, player.larguraMaxTitulo * player.escala)
        x: 14 * player.escala
        y: 115 * player.escala - height
    }

    Item {
        id: barra
        readonly property int larguraNativa: 138
        readonly property int preenchido: Math.round(player.progresso * larguraNativa)
        readonly property int centro: Math.min(Math.max(preenchido, 2), larguraNativa - 2)

        x: 11 * player.escala
        y: 128 * player.escala
        width: larguraNativa * player.escala
        height: 3 * player.escala

        Rectangle {
            anchors.fill: parent
            color: "#F0E6FA"
        }

        Rectangle {
            width: barra.preenchido * player.escala
            height: parent.height
            color: "#2D2669"
        }

        Rectangle {
            x: (barra.centro - 2) * player.escala
            width: 5 * player.escala
            height: 3 * player.escala
            color: "#2D2669"
        }

        Rectangle {
            x: (barra.centro - 1) * player.escala
            y: -1 * player.escala
            width: 3 * player.escala
            height: 5 * player.escala
            color: "#2D2669"
        }

        MouseArea {
            id: mouseBarra
            readonly property int folga: 3 * player.escala
            x: -folga
            y: -folga
            width: barra.width + 2 * folga
            height: barra.height + 2 * folga
            cursorShape: Qt.BlankCursor

            HoverHandler {
                id: hoverBarra
            }

            function irPara(px) {
                var p = Math.min(Math.max((px - folga) / barra.width, 0), 1)
                music_player.position = p * music_player.duration
            }
            function avisarCursor(mx, my) {
                var s = mapToItem(null, mx, my)
                player.cursorMovido(s.x, s.y)
            }

            onPressed: (m) => {
                irPara(m.x); avisarCursor(m.x, m.y)
            }
            onPositionChanged: (m) => {
                avisarCursor(m.x, m.y)
                if (pressed) irPara(m.x)
            }
        }
    }

    Text {
        text: player.formatarTempo(player.posicaoMs)
        font.family: fonteStardew.name
        font.pixelSize: 18
        color: "#54428C"
        renderType: Text.NativeRendering
        x: 11 * player.escala
        y: 133 * player.escala
    }

    Text {
        text: "-" + player.formatarTempo(player.duracaoMs - player.posicaoMs)
        font.family: fonteStardew.name
        font.pixelSize: 18
        color: "#54428C"
        renderType: Text.NativeRendering
        x: 149 * player.escala - width
        y: 133 * player.escala
    }

    Item {
        x: 36 * player.escala
        y: 146 * player.escala
        width: 24 * player.escala
        height: 18 * player.escala
        HoverHandler {
            id: hoverAnterior
        }
        TapHandler {
            onTapped: player.anterior()
        }
    }

    Item {
        x: 100 * player.escala
        y: 146 * player.escala
        width: 24 * player.escala
        height: 18 * player.escala
        HoverHandler {
            id: hoverProxima
        }
        TapHandler {
            onTapped: player.proxima()
        }
    }

    Image {
        source: player.tocando ? "images/utils/botao_pause_roxo.png"
                               : "images/utils/botao_play_roxo.png"
        x: 68 * player.escala
        y: 143 * player.escala
        width: 24 * player.escala
        height: 24 * player.escala
        smooth: false

        HoverHandler {
            id: hoverPlay
        }
        TapHandler {
            onTapped: player.alternar()
        }
    }
}
