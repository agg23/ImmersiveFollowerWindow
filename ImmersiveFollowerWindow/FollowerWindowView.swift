//
//  FollowerWindowView.swift
//  ImmersiveFollowerWindow
//
//  Created by Adam Gastineau on 11/15/25.
//

import SwiftUI

private let windowPositions: [WindowPosition] = [.topLeft, .topRight, .bottomLeft, .bottomRight]

struct FollowerWindowView: View {
    @State private var windowPosition: WindowPosition = .topLeft

    let model: AppModel

    var body: some View {
        NavigationStack {
            VStack(alignment: .center) {
                Text("Follower window")
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    // visionOS will complain with "Presentations are not currently supported in Immersive contexts." but it will still show the Menu
                    Menu {
                        Picker("Label", selection: self.$windowPosition) {
                            ForEach(windowPositions) { position in
                                Button(position.text, systemImage: position.icon) {}
                            }
                        }
                    } label: {
                        Label("Change Window Position", systemImage: self.windowPosition.icon)
                    }
                    .buttonBorderShape(.circle)
                }
            }
            .navigationTitle("Follower")
        }
        .glassBackgroundEffect(displayMode: .never)
        .frame(width: 1024, height: 768)
        .onChange(of: self.windowPosition) { _, newValue in
            self.model.setWindowPosition(newValue)
        }
    }
}
