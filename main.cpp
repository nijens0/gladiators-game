#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QQuickStyle>

// #include "src/console/ConsoleGame.h"
#include "src/ui/GameController.h"

int main(int argc, char *argv[]) {
    // QCoreApplication a(argc, argv);
    // ConsoleGame game;
    // return game.run();

    QGuiApplication app(argc, argv);
    app.setOrganizationName("Gladiators");
    app.setApplicationName("Gladiators");
    QQuickStyle::setStyle("Basic");

    QQmlApplicationEngine engine;
    GameController controller;
    engine.rootContext()->setContextProperty("game", &controller);

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection
    );

    engine.loadFromModule("Gladiators", "Main");
    return app.exec();
}
