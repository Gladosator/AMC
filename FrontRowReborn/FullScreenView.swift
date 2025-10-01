//
//  FullScreenView.swift
//  FrontRowReborn
//
//  Created by Alex Vysokai on 30/09/2025.
//

import SwiftUI

struct FullScreenView: View {
    var onClose: () -> Void

    var body: some View {
        ZStack {
            Color.black.opacity(0.85)
                .ignoresSafeArea()

            VStack(spacing: 16) {
                Image(systemName: "play.rectangle.fill")
                    .font(.system(size: 80))
                    .foregroundStyle(.white)
                Text("Front Row Reborn")
                    .font(.largeTitle)
                    .foregroundStyle(.white)
                Text("Click anywhere or press Esc to close")
                    .foregroundStyle(.white.opacity(0.8))
            }
        }
        .contentShape(Rectangle())
        .onTapGesture { onClose() }
        .onExitCommand(perform: onClose)
    }
}

#Preview {
    FullScreenView(onClose: {})
}
