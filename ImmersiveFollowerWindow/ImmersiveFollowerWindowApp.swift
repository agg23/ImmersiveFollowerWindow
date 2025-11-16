//
//  ImmersiveFollowerWindowApp.swift
//  ImmersiveFollowerWindow
//
//  Created by Adam Gastineau on 11/15/25.
//

import SwiftUI

@main
struct ImmersiveFollowerWindowApp: App {
    let immersiveSpaceID = "ImmersiveSpace"

    @State private var appModel = AppModel()

    var body: some Scene {
        WindowGroup {
            ContentView(model: self.appModel)
                .environment(self.appModel)
        }

        ImmersiveSpace(id: immersiveSpaceID) {
            ImmersiveView(model: self.appModel)
                .onAppear {
                    self.appModel.immersiveSpaceState = .open
                }
                .onDisappear {
                    self.appModel.immersiveSpaceState = .closed
                }
        }
        .immersionStyle(selection: .constant(.mixed), in: .mixed)
    }
}
