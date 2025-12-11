//
//  ReelPlayerView.swift
//  ReelsDemo
//
//  Created by Meheboob on 11/12/25.
//

import SwiftUI
import AVKit
import UIKit

// MARK: - Reel Player View (Video + Like/Comment/Share)

struct ReelPlayerView: View {
    let player: AVPlayer
    
    @State private var isLiked = false
    @State private var showHeart = false
    @State private var heartScale: CGFloat = 0.1
    @State private var heartOpacity: CGFloat = 0.0
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                
                /// Full-screen video
                FullScreenPlayerView(player: player)
                    .frame(width: geo.size.width, height: geo.size.height)
                    .clipped()
                    .ignoresSafeArea()
                
                /// Big double-tap heart
                if showHeart {
                    Image(systemName: "heart.fill")
                        .resizable()
                        .frame(width: 140, height: 140)
                        .foregroundColor(.white.opacity(0.9))
                        .scaleEffect(heartScale)
                        .opacity(heartOpacity)
                }
                
                /// Right-side action menu
                VStack(spacing: 24) {
                    Spacer()
                    
                    // LIKE
                    Button {
                        withAnimation(.spring()) { isLiked.toggle() }
                    } label: {
                        Image(systemName: isLiked ? "heart.fill" : "heart")
                            .font(.system(size: 34))
                            .foregroundColor(isLiked ? .red : .white)
                    }
                    
                    // COMMENT
                    Button { print("Comment") } label: {
                        Image(systemName: "bubble.right")
                            .font(.system(size: 32))
                            .foregroundColor(.white)
                    }
                    
                    // SHARE
                    Button { print("Share") } label: {
                        Image(systemName: "paperplane")
                            .font(.system(size: 30))
                            .foregroundColor(.white)
                    }
                    
                    // PROFILE
                    Button { print("Profile") } label: {
                        Image(systemName: "person.crop.circle.fill")
                            .font(.system(size: 42))
                            .foregroundColor(.white)
                    }
                }
                .padding(.trailing, 20)
                .padding(.bottom, 70)
                .frame(maxWidth: .infinity, alignment: .trailing)
            }
            .contentShape(Rectangle())
            .onTapGesture(count: 2) { playDoubleTapAnimation() }
        }
    }
    
    // MARK: - Double Tap Animation
    private func playDoubleTapAnimation() {
        isLiked = true
        
        heartScale = 0.1
        heartOpacity = 0.0
        showHeart = true
        
        withAnimation(.easeOut(duration: 0.25)) {
            heartScale = 1.2
            heartOpacity = 1.0
        }
        
        withAnimation(.easeOut(duration: 0.35).delay(0.2)) {
            heartScale = 0.9
            heartOpacity = 0.0
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
            showHeart = false
        }
    }
}
