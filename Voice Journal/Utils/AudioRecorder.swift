//
//  AudioRecorder.swift
//  Voice Journal
//
//  Created by Bhuvesh Bansal on 02/10/25.
//

import Foundation
import AVFoundation
import Speech

@Observable
class AudioRecorder: NSObject {
    private var audioRecorder: AVAudioRecorder?
    private var audioSession: AVAudioSession = AVAudioSession.sharedInstance()
    private var recordingTimer: Timer?
    
    var isRecording = false
    var isPaused = false
    var recordingDuration: TimeInterval = 0
    var audioLevel: Float = 0.0
    var recordingError: String?
    
    override init() {
        super.init()
        setupAudioSession()
    }
    
    private func setupAudioSession() {
        do {
            try audioSession.setCategory(.playAndRecord, mode: .default, options: [.defaultToSpeaker, .allowBluetoothHFP])
            try audioSession.setActive(true)
        } catch {
            recordingError = "Failed to setup audio session: \(error.localizedDescription)"
            print("Audio session setup error: \(error)")
        }
    }
    
    func requestMicrophonePermission() async -> Bool {
        return await withCheckedContinuation { continuation in
            AVAudioApplication.requestRecordPermission { granted in
                continuation.resume(returning: granted)
            }
        }
    }
    
    func startRecording() async -> Bool {
        print("🎤 Starting recording process...")
        
        // Check microphone permission
        let hasPermission = await requestMicrophonePermission()
        guard hasPermission else {
            recordingError = "Microphone permission denied"
            print("❌ Microphone permission denied")
            return false
        }
        print("✅ Microphone permission granted")
        
        // Ensure audio session is active
        do {
            try audioSession.setActive(true)
            print("✅ Audio session activated")
        } catch {
            recordingError = "Failed to activate audio session: \(error.localizedDescription)"
            print("❌ Audio session activation failed: \(error)")
            return false
        }
        
        // Create recording file
        let documentsPath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let audioFilename = documentsPath.appendingPathComponent("recording_\(Date().timeIntervalSince1970).m4a")
        print("📁 Recording file: \(audioFilename.path)")
        
        let settings = [
            AVFormatIDKey: Int(kAudioFormatMPEG4AAC),
            AVSampleRateKey: 44100,
            AVNumberOfChannelsKey: 2,
            AVEncoderAudioQualityKey: AVAudioQuality.high.rawValue
        ]
        
        do {
            // Stop any existing recording first
            if let existingRecorder = audioRecorder {
                existingRecorder.stop()
                print("🛑 Stopped existing recorder")
            }
            
            audioRecorder = try AVAudioRecorder(url: audioFilename, settings: settings)
            audioRecorder?.delegate = self
            audioRecorder?.isMeteringEnabled = true
            
            // Prepare the recorder
            guard audioRecorder?.prepareToRecord() == true else {
                recordingError = "Failed to prepare audio recorder"
                print("❌ Failed to prepare audio recorder")
                return false
            }
            print("✅ Audio recorder prepared")
            
            // Start recording
            guard audioRecorder?.record() == true else {
                recordingError = "Failed to start audio recording"
                print("❌ Failed to start audio recording")
                return false
            }
            print("🎙️ Recording started successfully")
            
            isRecording = true
            recordingDuration = 0
            recordingError = nil
            
            startMonitoring()
            return true
        } catch {
            recordingError = "Failed to start recording: \(error.localizedDescription)"
            print("❌ Recording start error: \(error)")
            return false
        }
    }
    
    func pauseRecording() {
        guard let recorder = audioRecorder, isRecording else { return }
        
        recorder.pause()
        isPaused = true
        stopMonitoring()
    }
    
    func resumeRecording() {
        guard let recorder = audioRecorder, isPaused else { return }
        
        recorder.record()
        isPaused = false
        startMonitoring()
    }
    
    func stopRecording() -> URL? {
        guard let recorder = audioRecorder else { return nil }
        
        recorder.stop()
        isRecording = false
        isPaused = false
        stopMonitoring()
        
        return recorder.url
    }
    
    private func startMonitoring() {
        print("📊 Starting recording monitoring...")
        recordingTimer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            guard let self = self, let recorder = self.audioRecorder, !self.isPaused else { return }
            
            self.recordingDuration = recorder.currentTime
            recorder.updateMeters()
            self.audioLevel = recorder.averagePower(forChannel: 0)
            
            // Debug: Print recording status every 5 seconds
            if Int(self.recordingDuration) % 5 == 0 && self.recordingDuration > 0 {
                print("🎙️ Recording: \(String(format: "%.1f", self.recordingDuration))s, Level: \(String(format: "%.1f", self.audioLevel))dB")
            }
        }
    }
    
    private func stopMonitoring() {
        recordingTimer?.invalidate()
        recordingTimer = nil
    }
}

extension AudioRecorder: AVAudioRecorderDelegate {
    func audioRecorderDidFinishRecording(_ recorder: AVAudioRecorder, successfully flag: Bool) {
        if !flag {
            recordingError = "Recording failed"
        }
    }
    
    func audioRecorderEncodeErrorDidOccur(_ recorder: AVAudioRecorder, error: Error?) {
        recordingError = "Recording error: \(error?.localizedDescription ?? "Unknown error")"
    }
}
