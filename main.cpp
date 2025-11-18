#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <GameEngine.h>
#include <QImage>
int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    //qmlRegisterType<GameEngine>("GalGame", 1, 0, "GameEngine");

    QQmlApplicationEngine engine;

   // GameEngine gameEngine;
    //engine.rootContext()->setContextProperty("gameEngine", &gameEngine);

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("MissYou", "Main");

    return app.exec();
}
