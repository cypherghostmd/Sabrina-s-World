#ifndef GAMECONTROLLER_HPP
#define GAMECONTROLLER_HPP

#include <QObject>
#include <QSettings>
#include <QString>
#include <QVariantMap>
#include <QtQml/qqmlregistration.h>

class GameController : public QObject {
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

public:
    enum Estado {
        Menu_P,
        Menu_S,
        Jogando,
        Pausado,
        Options,
        Save
    };
    Q_ENUM(Estado)

    Q_PROPERTY(int points READ points WRITE setPoints NOTIFY pointsChanged FINAL)
    Q_PROPERTY(int faseAtual READ faseAtual NOTIFY faseAtualChanged FINAL)
    Q_PROPERTY(int totalFases READ totalFases CONSTANT FINAL)
    Q_PROPERTY(Estado estado READ estado NOTIFY estadoChanged FINAL)

    Q_PROPERTY(bool temSave READ temSave NOTIFY dadosSaveChanged FINAL)
    Q_PROPERTY(QVariantMap dadosSave READ dadosSave NOTIFY dadosSaveChanged FINAL)
    Q_PROPERTY(QString caminhoSave READ caminhoSave CONSTANT FINAL)

    Q_PROPERTY(qreal volumeMusica READ volumeMusica WRITE setVolumeMusica NOTIFY volumeMusicaChanged FINAL)
    Q_PROPERTY(bool telaCheia READ telaCheia WRITE setTelaCheia NOTIFY telaCheiaChanged FINAL)

    explicit GameController(QObject *parent = nullptr);

    int points() const { return m_points; }
    int faseAtual() const { return m_faseAtual; }
    int totalFases() const { return kTotalFases; }
    Estado estado() const { return m_estado; }
    bool temSave() const { return m_dadosSave.contains("fase"); }
    QVariantMap dadosSave() const { return m_dadosSave; }
    QString caminhoSave() const;
    qreal volumeMusica() const { return m_volumeMusica; }
    bool telaCheia() const { return m_telaCheia; }

    void setPoints(int points);
    void setVolumeMusica(qreal volume);
    void setTelaCheia(bool telaCheia);

    Q_INVOKABLE void menuPrincipal();
    Q_INVOKABLE void menuSecundario();
    Q_INVOKABLE void opcoes();
    Q_INVOKABLE void carregarSave();
    Q_INVOKABLE void sair();

    Q_INVOKABLE void iniciarJogo();
    Q_INVOKABLE bool carregarJogo();
    Q_INVOKABLE void proximaFase();
    Q_INVOKABLE void irParaFase(int fase);
    Q_INVOKABLE void pausar();
    Q_INVOKABLE void retomar();

    Q_INVOKABLE bool salvar();
    Q_INVOKABLE void recarregarSave();
    Q_INVOKABLE bool apagarSave();
    Q_INVOKABLE QString textoSave() const;

    static constexpr int kTotalFases = 7;

private:
    void setEstado(Estado estado);
    void setFaseAtual(int fase);
    QVariantMap lerArquivoSave() const;
    static QString diretorioDados();

    int m_points = 0;
    int m_faseAtual = 1;
    Estado m_estado = Menu_P;
    QVariantMap m_dadosSave;
    qreal m_volumeMusica = 0.5;
    bool m_telaCheia = false;
    QSettings m_config;

signals:
    void pointsChanged();
    void faseAtualChanged();
    void estadoChanged();
    void dadosSaveChanged();
    void volumeMusicaChanged();
    void telaCheiaChanged();
    void erroSave(const QString &mensagem);
    void jogoFinalizado();
};

#endif
