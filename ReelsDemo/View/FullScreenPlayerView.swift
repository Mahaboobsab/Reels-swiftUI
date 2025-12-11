//
//  FullScreenPlayerView.swift
//  ReelsDemo
//
//  Created by Meheboob on 11/12/25.
//
import SwiftUI
import AVKit
import UIKit

// MARK: - Custom Full Screen Player (No black bars)
struct FullScreenPlayerView: UIViewRepresentable {
    let player: AVPlayer

    func makeUIView(context: Context) -> UIView {
        PlayerUIView(player: player)
    }

    func updateUIView(_ uiView: UIView, context: Context) {}
}

class PlayerUIView: UIView {
    private let playerLayer = AVPlayerLayer()

    init(player: AVPlayer) {
        super.init(frame: .zero)
        playerLayer.player = player
        playerLayer.videoGravity = .resizeAspectFill   // 👈 FULL SCREEN
        layer.addSublayer(playerLayer)
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        playerLayer.frame = bounds
    }

    required init?(coder: NSCoder) { fatalError() }
}
