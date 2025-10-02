import Foundation
import AVFoundation
import Observation

@Observable
class AudioPlayer: NSObject {
    private var audioPlayer: AVAudioPlayer?
    private var audioSession: AVAudioSession = AVAudioSession.sharedInstance()
    
    var isPlaying = false
    var currentTime: TimeInterval = 0
    var duration: TimeInterval = 0
    var playbackError: String?
    
    override init() {
        super.init()
        setupAudioSession()
    }
    
    private func setupAudioSession() {
        do {
            try audioSession.setCategory(.playback, mode: .default)
            try audioSession.setActive(true)
        } catch {
            playbackError = "Failed to setup audio session: \(error.localizedDescription)"
        }
    }
    
    func playAudio(from data: Data) {
        do {
            audioPlayer = try AVAudioPlayer(data: data)
            audioPlayer?.delegate = self
            audioPlayer?.enableRate = true  // Enable rate control
            audioPlayer?.prepareToPlay()
            
            duration = audioPlayer?.duration ?? 0
            currentTime = 0
            
            let success = audioPlayer?.play() ?? false
            if success {
                isPlaying = true
                playbackError = nil
            } else {
                playbackError = "Failed to play audio"
            }
        } catch {
            playbackError = "Failed to create audio player: \(error.localizedDescription)"
        }
    }
    
    func playAudio(from url: URL) {
        do {
            audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer?.delegate = self
            audioPlayer?.enableRate = true  // Enable rate control
            audioPlayer?.prepareToPlay()
            
            duration = audioPlayer?.duration ?? 0
            currentTime = 0
            
            let success = audioPlayer?.play() ?? false
            if success {
                isPlaying = true
                playbackError = nil
            } else {
                playbackError = "Failed to play audio"
            }
        } catch {
            playbackError = "Failed to create audio player: \(error.localizedDescription)"
        }
    }
    
    func pause() {
        audioPlayer?.pause()
        isPlaying = false
    }
    
    func resume() {
        audioPlayer?.play()
        isPlaying = true
    }
    
    func stop() {
        audioPlayer?.stop()
        audioPlayer?.currentTime = 0
        isPlaying = false
        currentTime = 0
    }
    
    func seek(to time: TimeInterval) {
        audioPlayer?.currentTime = time
        currentTime = time
    }
    
    func setPlaybackRate(_ rate: Float) {
        audioPlayer?.rate = rate
    }
    
    func updateCurrentTime() {
        currentTime = audioPlayer?.currentTime ?? 0
    }
}

extension AudioPlayer: AVAudioPlayerDelegate {
    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        isPlaying = false
        currentTime = 0
    }
    
    func audioPlayerDecodeErrorDidOccur(_ player: AVAudioPlayer, error: Error?) {
        playbackError = "Audio playback error: \(error?.localizedDescription ?? "Unknown error")"
        isPlaying = false
    }
}
