//
//  ImmersiveView.swift
//  ImmersiveFollowerWindow
//
//  Created by Adam Gastineau on 11/15/25.
//

import SwiftUI
import RealityKit
import RealityKitContent

struct ImmersiveView: View {
    @State var windowPositionAnchor: AnchorEntity?

    let model: AppModel

    let headAnchor = AnchorEntity(.head, trackingMode: .continuous)

    var body: some View {
        // Grab a reference to the window transform so we can rerender RealityView
        let _ = self.model.windowTransform

        RealityView { content, attachments in
            let anchor = AnchorEntity(.head, trackingMode: .continuous)
            anchor.transform = self.model.windowTransform

            content.add(anchor)
            self.windowPositionAnchor = anchor

            self.assignAttachment(anchor: anchor, attachments: attachments)
        } update: { content, attachments in
            if let headAnchor = self.windowPositionAnchor {
                guard self.model.windowTransform != headAnchor.transform else {
                    return
                }

                headAnchor.move(to: self.model.windowTransform, relativeTo: nil, duration: 0.5)
            }
        } attachments: {
            Attachment(id: "window") {
                FollowerWindowView(model: self.model)
            }
        }
    }

    func assignAttachment(anchor: AnchorEntity, attachments: RealityViewAttachments) {
        guard let attachment = attachments.entity(for: "window") else {
            print("Could not find attachment")
            return
        }

        attachment.components.set(BillboardComponent())

        anchor.addChild(attachment)
    }
}
