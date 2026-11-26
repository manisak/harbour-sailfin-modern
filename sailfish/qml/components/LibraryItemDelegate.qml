/*
Sailfin: a Jellyfin client written using Qt
Copyright (C) 2020 Chris Josten

This library is free software; you can redistribute it and/or
modify it under the terms of the GNU Lesser General Public
License as published by the Free Software Foundation; either
version 2.1 of the License, or (at your option) any later version.

This library is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
Lesser General Public License for more details.

You should have received a copy of the GNU Lesser General Public
License along with this library; if not, write to the Free Software
Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA  02110-1301  USA
*/
import QtQuick 2.6
import Sailfish.Silica 1.0

import ".."

/**
 * Delegate for displaying an item in the library.
 */
BackgroundItem {
    id: root
    property alias poster: posterImage.source
    property alias title: titleText.text
    property alias blurhash: posterImage.blurhash
    property bool landscape: false
    property real progress: 0.0

    width: Constants.libraryDelegateWidth
    height: landscape ? Constants.libraryDelegateHeight : Constants.libraryDelegatePosterHeight

    // Modern card-like appearance with rounded corners
    Rectangle {
        id: cardBackground
        anchors.fill: parent
        radius: Theme.paddingSmall
        color: Theme.rgba(Theme.highlightBackgroundColor, 0.1)
        visible: false // Only used for clipping
    }

    RemoteImage {
        id: posterImage
        clip: true
        anchors {
            left: parent.left
            top: parent.top
            right: parent.right
            bottom: parent.bottom
        }
        fillMode: Image.PreserveAspectCrop
        fallbackColor: Utils.colorFromString(title)
        highlighted: root.highlighted
        
        // Rounded corners effect
        layer.enabled: true
        layer.effect: ShaderEffect {
            property variant source: posterImage
            fragmentShader: "
                uniform sampler2D source;
                varying highp vec2 qt_TexCoord0;
                uniform lowp float qt_Opacity;
                void main() {
                    lowp vec4 tex = texture2D(source, qt_TexCoord0);
                    gl_FragColor = tex * qt_Opacity;
                }
            "
        }
    }

    // Subtle gradient overlay at bottom for better text readability
    Rectangle {
        id: gradientOverlay
        anchors {
            left: parent.left
            right: parent.right
            bottom: parent.bottom
        }
        height: parent.height * 0.5
        gradient: Gradient {
            GradientStop { position: 0.0; color: "transparent" }
            GradientStop { position: 1.0; color: Theme.rgba(Theme.overlayBackgroundColor, 0.8) }
        }
    }

    Shim {
        anchors {
            left: parent.left
            right: parent.right
            bottom: parent.bottom
        }
        height: titleText.height * 1.8 + Theme.paddingSmall * 2
        opacity: 0.9
    }

    Label {
        id: titleText
        anchors {
            left: parent.left
            bottom: parent.bottom
            right: parent.right
            leftMargin: Theme.paddingMedium
            rightMargin: Theme.paddingMedium
            bottomMargin: Theme.paddingSmall
        }
        truncationMode: TruncationMode.Fade
        horizontalAlignment: Text.AlignLeft
        font.pixelSize: Theme.fontSizeSmall
        color: Theme.primaryColor
        maximumLineCount: 2
        wrapMode: Text.Wrap
    }

    // Modern progress bar with rounded corners
    Rectangle {
        id: progressBackground
        anchors {
            left: parent.left
            right: parent.right
            bottom: parent.bottom
            leftMargin: Theme.paddingSmall
            rightMargin: Theme.paddingSmall
            bottomMargin: Theme.paddingSmall
        }
        height: Theme.paddingSmall / 2
        radius: height / 2
        color: Theme.rgba(Theme.primaryColor, 0.2)
        visible: root.progress > 0
    }

    Rectangle {
        id: progress
        anchors {
            left: progressBackground.left
            bottom: progressBackground.bottom
        }
        height: progressBackground.height
        radius: height / 2
        color: Theme.highlightColor
        width: root.progress * progressBackground.width
        visible: root.progress > 0
        Behavior on width { SmoothedAnimation {} }
    }
}
