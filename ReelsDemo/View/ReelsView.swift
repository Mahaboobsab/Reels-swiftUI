//
//  ReelsView.swift
//  ReelsDemo
//
//  Created by Meheboob on 11/12/25.
//
import SwiftUI
import AVKit

// MARK: - Vertical Paging Reels View
struct ReelsView: View {
    @ObservedObject var viewModel: ReelsViewModel
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            LazyVStack(spacing: 0) {
                ForEach(Array(viewModel.players.enumerated()), id: \.offset) { index, player in
                    
                    ReelPlayerView(player: player)
                        .frame(height: UIScreen.main.bounds.height)
                        .onAppear {
                            viewModel.play(at: index)
                            viewModel.preloadNeighbors(current: index)
                        }
                        .onDisappear {
                            player.pause()
                        }
                }
            }
        }
        .scrollTargetLayout()
        .scrollTargetBehavior(.paging)
        .ignoresSafeArea()
    }
}


