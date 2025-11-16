//
//  AppModel.swift
//  ImmersiveFollowerWindow
//
//  Created by Adam Gastineau on 11/15/25.
//

import SwiftUI
import RealityKit

enum WindowPosition: Identifiable, Equatable {
    var id: Self { self }

    case topLeft
    case topRight
    case bottomLeft
    case bottomRight

    var text: String {
        switch self {
        case .topLeft: "Top Left"
        case .topRight: "Top Right"
        case .bottomLeft: "Bottom Left"
        case .bottomRight: "Bottom Right"
        }
    }

    var icon: String {
        let direction = switch self {
        case .topLeft: "topleft"
        case .topRight: "topright"
        case .bottomLeft: "bottomleft"
        case .bottomRight: "bottomright"
        }

        return "inset.filled.\(direction).rectangle"
    }
}

/// Maintains app-wide state
@MainActor
@Observable
class AppModel {
    let immersiveSpaceID = "ImmersiveSpace"

    enum ImmersiveSpaceState {
        case closed
        case inTransition
        case open
    }
    var immersiveSpaceState = ImmersiveSpaceState.closed

    var windowTransform = Transform.topLeft

    func setWindowPosition(_ position: WindowPosition) {
        switch position {
        case .topLeft:
            self.windowTransform = Transform.topLeft
        case .topRight:
            self.windowTransform = Transform.topRight
        case .bottomLeft:
            self.windowTransform = Transform.bottomLeft
        case .bottomRight:
            self.windowTransform = Transform.bottomRight
        }
    }
}


extension Transform {
    private static let windowZDepth: Float = -1.7
    private static let xOffset: Float = 0.5
    private static let yOffset: Float = 0.25

    static let topLeft = Transform(translation: .init(x: -xOffset, y: yOffset, z: windowZDepth))
    static let topRight = Transform(translation: .init(x: xOffset, y: yOffset, z: windowZDepth))
    static let bottomLeft = Transform(translation: .init(x: -xOffset, y: -yOffset, z: windowZDepth))
    static let bottomRight = Transform(translation: .init(x: xOffset, y: -yOffset, z: windowZDepth))
}
