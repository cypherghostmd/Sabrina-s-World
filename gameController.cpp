#include "gameController.hpp"

#include <QCoreApplication>
#include <QDateTime>
#include <QDir>
#include <QFile>
#include <QSettings>
#include <QSaveFile>
#include <QStandardPaths>
#include <QTextStream>

GameController::GameController(QObject *parent)
    : QObject(parent),
    m_config(diretorioDados() + "/config.ini", QSettings::IniFormat) {
    m_volumeMusica = qBound<qreal>(0.0, m_config.value("audio/volume", 0.5).toReal(), 1.0);
    m_telaCheia = m_config.value("video/telaCheia", false).toBool();
    m_dadosSave = lerArquivoSave();
}

void GameController::setEstado(Estado estado){
    if (m_estado == estado){
        return;
    }
    m_estado = estado;
    emit estadoChanged();
}

void GameController::setFaseAtual(int fase){
    fase = qBound(1, fase, kTotalFases);
    if (m_faseAtual == fase){
        return;
    }
    m_faseAtual = fase;
    emit faseAtualChanged();
}

void GameController::setPoints(int points){
    if (m_points == points){
        return;
    }
    m_points = points;
    emit pointsChanged();
}

void GameController::setVolumeMusica(qreal volume){
    volume = qBound<qreal>(0.0, volume, 1.0);
    if (m_volumeMusica == volume){
        return;
    }
    m_volumeMusica = volume;
    m_config.setValue("audio/volume", m_volumeMusica);
    emit volumeMusicaChanged();
}

void GameController::setTelaCheia(bool telaCheia){
    if (m_telaCheia == telaCheia){
        return;
    }
    m_telaCheia = telaCheia;
    m_config.setValue("video/telaCheia", m_telaCheia);
    emit telaCheiaChanged();
}

QString GameController::diretorioDados(){
    const QString dir = QStandardPaths::writableLocation(QStandardPaths::AppDataLocation);
    QDir().mkpath(dir);
    return dir;
}

QString GameController::caminhoSave() const{
    return diretorioDados() + "/save.txt";
}

QVariantMap GameController::lerArquivoSave() const{
    QVariantMap dados;

    QFile file(caminhoSave());
    if (!file.open(QIODevice::ReadOnly | QIODevice::Text)){
        return dados;
    }
    QTextStream in(&file);
    while (!in.atEnd()) {
        const QString linha = in.readLine().trimmed();
        if (linha.isEmpty() || linha.startsWith('#')){
            continue;
        }
        const int igual = linha.indexOf('=');
        if (igual <= 0){
            continue;
        }
        const QString chave = linha.left(igual).trimmed();
        const QString valor = linha.mid(igual + 1).trimmed();

        if (chave == "fase" || chave == "points") {
            bool ok = false;
            const int aux = valor.toInt(&ok);
            if (ok){
                dados.insert(chave, aux);
            }
        } else {
            dados.insert(chave, valor);
        }
    }

    if (!dados.contains("fase")) {
        dados.clear();
    }

    return dados;
}

QString GameController::textoSave() const{
    QFile file(caminhoSave());
    if (!file.open(QIODevice::ReadOnly | QIODevice::Text))
    {
        return QString();
    }
    return QString::fromUtf8(file.readAll());
}

void GameController::recarregarSave(){
    m_dadosSave = lerArquivoSave();
    emit dadosSaveChanged();
}

bool GameController::salvar(){
    QSaveFile file(caminhoSave());
    if (!file.open(QIODevice::WriteOnly | QIODevice::Text)) {
        emit erroSave(tr("Não foi possível abrir o arquivo de save: %1").arg(file.errorString()));
        return false;
    }

    QTextStream out(&file);
    out << "fase=" << m_faseAtual << '\n'
        << "points=" << m_points << '\n'
        << "data=" << QDateTime::currentDateTime().toString(Qt::ISODate) << '\n';

    if (!file.commit()) {
        emit erroSave(tr("Falha ao gravar o save: %1").arg(file.errorString()));
        return false;
    }

    recarregarSave();
    return true;
}

bool GameController::apagarSave(){
    const bool ok = QFile::remove(caminhoSave());
    recarregarSave();
    return ok;
}

void GameController::menuPrincipal() { setEstado(Menu_P); }
void GameController::menuSecundario() { setEstado(Menu_S); }
void GameController::opcoes() { setEstado(Options); }

void GameController::carregarSave(){
    recarregarSave();
    setEstado(Save);
}

void GameController::sair(){
    QCoreApplication::quit();
}


void GameController::iniciarJogo(){
    setPoints(0);
    setFaseAtual(1);
    setEstado(Jogando);
}

bool GameController::carregarJogo(){
    recarregarSave();

    if (!temSave()) {
        emit erroSave(tr("Nenhum save encontrado."));
        setEstado(Menu_S);
        return false;
    }

    setPoints(m_dadosSave.value("points", 0).toInt());
    setFaseAtual(m_dadosSave.value("fase", 1).toInt());
    setEstado(Jogando);
    return true;
}

void GameController::proximaFase(){
    if (m_faseAtual >= kTotalFases) {
        emit jogoFinalizado();
        setEstado(Menu_P);
        return;
    }
    setFaseAtual(m_faseAtual + 1);
    setEstado(Jogando);
}

void GameController::irParaFase(int fase){
    setFaseAtual(fase);
    setEstado(Jogando);
}

void GameController::pausar(){
    if (m_estado == Jogando){
        setEstado(Pausado);
    }
}

void GameController::retomar(){
    if (m_estado == Pausado){
        setEstado(Jogando);
    }
}
