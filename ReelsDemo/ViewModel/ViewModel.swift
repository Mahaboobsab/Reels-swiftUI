//
//  ViewModel.swift
//  ReelsDemo
//
//  Created by Meheboob on 11/12/25.
//
import SwiftUI
import Combine
import AVKit
import AVFoundation

/*

@MainActor
class ReelsViewModel: ObservableObject {
    @Published var players: [AVPlayer] = []
    
    /// Add ANY number of remote URLs here
    private let remoteVideos: [String] = [
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/Sintel.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/TearsOfSteel.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscape.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerFun.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerMeltdowns.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/Sintel.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/TearsOfSteel.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscape.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerFun.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerMeltdowns.mp4"
    ]
    
    init() {
        let urls = remoteVideos.compactMap { URL(string: $0) }
        self.players = urls.map { AVPlayer(url: $0) }
    }
    
    func play(at index: Int) {
        stopAll()
        guard index < players.count else { return }
        players[index].play()
    }
    
    func stopAll() {
        players.forEach { $0.pause() }
    }
    
    func warmupPlayer(_ player: AVPlayer) {
        player.currentItem?.preferredForwardBufferDuration = 2
        player.currentItem?.preventsDisplaySleepDuringVideoPlayback = true
        player.currentItem?.canUseNetworkResourcesForLiveStreamingWhilePaused = true
    }
    
    func preloadPlayers() {
        players = remoteVideos.compactMap { urlString in
            guard let url = URL(string: urlString) else { return nil }
            
            let player = AVPlayer(url: url)
            player.automaticallyWaitsToMinimizeStalling = false
            
            warmupPlayer(player)     // ⭐ ADD HERE ⭐
            
            return player
        }
    }


    
}
*/




@MainActor
class ReelsViewModel: ObservableObject {
    @Published var players: [AVPlayer] = []
    @Published var currentIndex: Int = 0
    
    let remoteVideos = [
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/Sintel.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/TearsOfSteel.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4",
       // "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscape.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerFun.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerMeltdowns.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/Sintel.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/TearsOfSteel.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4",
       // "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscape.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerFun.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4",
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerMeltdowns.mp4"
    ]
    
    init() {
        preloadPlayers()
    }
    
    func preloadPlayers() {
        players = remoteVideos.compactMap { urlString in
            guard let url = URL(string: urlString) else { return nil }
            let player = AVPlayer(url: url)
            player.automaticallyWaitsToMinimizeStalling = false
            return player
        }
    }
    
    func play(at index: Int) {
        guard players.indices.contains(index) else { return }
        
        stopAll()
        
        let player = players[index]
        currentIndex = index
        
        player.currentItem?.preferredForwardBufferDuration = 3
        
        player.play()
    }
    
    func stopAll() {
        players.forEach { $0.pause() }
    }
    
    func preloadNeighbors(current index: Int) {
        let neighbors = [index - 1, index + 1]
        
        for n in neighbors where players.indices.contains(n) {
            let player = players[n]
            
            if player.status == .readyToPlay {
                player.preroll(atRate: 1.0) { _ in }
            }
        }
    }
}
