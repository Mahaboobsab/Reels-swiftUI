//
//  ViewModel.swift
//  ReelsDemo
//
//  Created by Meheboob on 11/12/25.
//
import SwiftUI
import Combine
import AVKit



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
}


// MARK: - ViewModel (Local video names)
/*
 @MainActor
 class ReelsViewModel: ObservableObject {
 @Published var players: [AVPlayer] = []
 
 let localVideos = ["vid1", "vid2", "vid3", "vid4","vid5", "vid2", "vid3", "vid4","vid3", "vid1", "vid2", "vid3", "vid5"]
 
 init(){
 var urls: [URL] = []
 
 for name in localVideos {
 if let url = Bundle.main.url(forResource: name, withExtension: "mp4") {
 urls.append(url)
 } else {
 print("⚠️ Missing video: \(name).mp4")
 }
 }
 
 self.players = urls.map { AVPlayer(url: $0) }
 }
 
 func play(at index: Int) {
 stopAll()
 if index < players.count { players[index].play() }
 }
 
 func stopAll() {
 players.forEach { $0.pause() }
 }
 }
 */
