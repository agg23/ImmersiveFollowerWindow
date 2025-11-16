//
//  ContentView.swift
//  ImmersiveFollowerWindow
//
//  Created by Adam Gastineau on 11/15/25.
//

import SwiftUI
import RealityKit

struct ContentView: View {
    let model: AppModel

    var body: some View {
        VStack {
            ToggleImmersiveSpaceButton(model: self.model)
        }
    }
}
