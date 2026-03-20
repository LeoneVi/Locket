import QtQuick
import org.kde.plasma.plasmoid
import org.kde.plasma.components as PlasmaComponents

PlasmoidItem {
    width: 400
    height: 300
    Plasmoid.backgroundHints: "NoBackground"

    property real innerWidthFactor: 0.7
    property real innerHeightFactor: 0.7

    Item {
        id: photoWindow
        anchors.centerIn: parent
        width: parent.width * innerWidthFactor
        height: parent.height * innerHeightFactor
        clip: true

        Image {
            id: photo
            anchors.centerIn: parent
            source: "../images/photos/image.jpeg"
            fillMode: Image.PreserveAspectCrop
            width: parent.width
            height: parent.height
        }
    }

    Image {
        id: frame
        anchors.fill: parent
        source: "../images/frames/01.png"
        fillMode: Image.PreserveAspectFit
        z: 1
    }
}