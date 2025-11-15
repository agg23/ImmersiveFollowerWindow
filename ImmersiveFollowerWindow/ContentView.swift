//
//  ContentView.swift
//  ImmersiveFollowerWindow
//
//  Created by Adam Gastineau on 11/15/25.
//

import SwiftUI
import RealityKit

struct ContentView: View {

    var body: some View {
        VStack {
            ToggleImmersiveSpaceButton()
        }
    }
}

#Preview(windowStyle: .automatic) {
    ContentView()
        .environment(AppModel())
}
