#include "player.hpp"

namespace {

struct Animacao {
    const char *pasta;
    int quadros;
    qreal fps;
    bool repete;
};

constexpr Animacao kAnimacoes[] = {
    { "pose", 3, 4.0, true },
    { "andando", 4, 10.0, true },
    { "pulando", 4, 0.0, false },
    { "chutando", 4, 12.0, false },
    { "beijo", 2, 4.0, false },
    };

constexpr qreal kBufferPulo = 0.12;

const Animacao &animacaoDe(Character::Acao acao) {
    return kAnimacoes[static_cast<int>(acao)];
}

}

Player::Player(QObject *parent) : Character(parent) {
    atualizarSprite(Parada, 0);
}

void Player::setVelocidadeAndar(qreal velocidade){
    if (m_velocidadeAndar == velocidade) {
        return;
    }
    m_velocidadeAndar = velocidade;
    emit velocidadeAndarChanged();
}

void Player::setForcaPulo(qreal velocidade)
{
    if (m_forcaPulo == velocidade){
        return;
    }
    m_forcaPulo = velocidade;
    emit forcaPuloChanged();
}

bool Player::teclaPressionada(int tecla, bool repetida)
{
    switch (tecla) {
    case Qt::Key_Left:
    case Qt::Key_A:
        m_esquerda = true;
        return true;
    case Qt::Key_Right:
    case Qt::Key_D:
        m_direita = true;
        return true;
    case Qt::Key_Up:
    case Qt::Key_W:
    case Qt::Key_Space:
        if (!repetida){
            pular();
        }
        return true;
    case Qt::Key_Z:
    case Qt::Key_J:
        if (!repetida) {
            chutar();
        }
        return true;
    case Qt::Key_X:
    case Qt::Key_K:
        if (!repetida) {
            beijar();
        }
        return true;
    default:
        return false;
    }
}

bool Player::teclaSolta(int tecla) {
    switch (tecla) {
    case Qt::Key_Left:
    case Qt::Key_A:
        m_esquerda = false;
        return true;
    case Qt::Key_Right:
    case Qt::Key_D:
        m_direita = false;
        return true;
    case Qt::Key_Up:
    case Qt::Key_W:
    case Qt::Key_Space:
    case Qt::Key_Z:
    case Qt::Key_J:
    case Qt::Key_X:
    case Qt::Key_K:
        return true;
    default:
        return false;
    }
}

void Player::soltarTeclas() {
    m_esquerda = false;
    m_direita = false;
    m_bufferPulo = 0;
}

void Player::pular() {
    m_bufferPulo = kBufferPulo;
}

void Player::chutar() {
    iniciarAcao(Chutando);
}

void Player::beijar() {
    iniciarAcao(Beijando);
}

void Player::iniciarAcao(Acao acao) {
    if (!noChao() || m_tempoAcao > 0) {
        return;
    }
    const Animacao &anim = animacaoDe(acao);
    m_acaoTemporaria = acao;
    m_tempoAcao = anim.quadros / anim.fps;
    m_tempoAnimacao = 0;
}

void Player::atualizar(qreal dt) {
    dt = qBound<qreal>(0.0, dt, 0.05);

    if (m_tempoAcao > 0){
        m_tempoAcao = qMax<qreal>(0.0, m_tempoAcao - dt);
    }
    if (m_bufferPulo > 0){
        m_bufferPulo = qMax<qreal>(0.0, m_bufferPulo - dt);
    }

    const bool emAcao = m_tempoAcao > 0;
    const int eixo = (m_direita ? 1 : 0) - (m_esquerda ? 1 : 0);

    if (emAcao) {
        setVelocidadeX(0);
    } else {
        setVelocidadeX(eixo * m_velocidadeAndar);
        if (eixo != 0){
            setDirecao(eixo > 0 ? Direita : Esquerda);
        }
    }

    if (m_bufferPulo > 0 && noChao() && !emAcao) {
        m_bufferPulo = 0;
        setVelocidadeY(-m_forcaPulo);
        setNoChao(false);
    }

    Character::atualizar(dt);

    Acao nova;

    if (m_tempoAcao > 0){
        nova = m_acaoTemporaria;
    } else if (!noChao()){
        nova = Pulando;
    } else if (velocidadeX() != 0){
        nova = Andando;
    } else {
        nova = Parada;
    }

    if (nova != acao()) {
        setAcao(nova);
        m_tempoAnimacao = 0;
    } else {
        m_tempoAnimacao += dt;
    }

    const Animacao &anim = animacaoDe(nova);
    int quadro = 0;
    if (nova == Pulando) {
        const qreal t = m_forcaPulo > 0
                            ? qBound<qreal>(0.0, (velocidadeY() + m_forcaPulo) / (2 * m_forcaPulo), 0.999)
                            : 0.0;
        quadro = static_cast<int>(t * anim.quadros);
    } else {
        const int indice = static_cast<int>(m_tempoAnimacao * anim.fps);
        quadro = anim.repete ? indice % anim.quadros : qMin(indice, anim.quadros - 1);
    }

    atualizarSprite(nova, quadro);
}

void Player::atualizarSprite(Acao acao, int quadro) {
    const QString novo = QStringLiteral("images/sprites_sabrina/%1/frame%2.png")
    .arg(QLatin1String(animacaoDe(acao).pasta))
        .arg(quadro + 1);
    if (novo == m_sprite){
        return;
    }
    m_sprite = novo;
    emit spriteChanged();
}
