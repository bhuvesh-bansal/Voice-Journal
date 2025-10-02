//
//  CustomColors.swift
//  Voice Journal
//
//  Created by Bhuvesh Bansal on 02/10/25.
//

import Foundation
import SwiftUI

extension Color {
    
    // MARK: - Primary Colors
    static var primaryBlue: Color {
        return Color("PrimaryBlue")
    }
    
    static var primaryPurple: Color {
        return Color("PrimaryPurple")
    }
    
    static var primaryGreen: Color {
        return Color("PrimaryGreen")
    }
    
    // MARK: - Secondary Colors
    static var secondaryBlue: Color {
        return Color("SecondaryBlue")
    }
    
    static var secondaryPurple: Color {
        return Color("SecondaryPurple")
    }
    
    static var secondaryGreen: Color {
        return Color("SecondaryGreen")
    }
    
    // MARK: - Accent Colors
    static var accentOrange: Color {
        return Color("AccentOrange")
    }
    
    static var accentPink: Color {
        return Color("AccentPink")
    }
    
    static var accentYellow: Color {
        return Color("AccentYellow")
    }
    
    // MARK: - Background Colors
    static var backgroundPrimary: Color {
        return Color("BackgroundPrimary")
    }
    
    static var backgroundSecondary: Color {
        return Color("BackgroundSecondary")
    }
    
    static var backgroundTertiary: Color {
        return Color("BackgroundTertiary")
    }
    
    // MARK: - Surface Colors
    static var surfacePrimary: Color {
        return Color("SurfacePrimary")
    }
    
    static var surfaceSecondary: Color {
        return Color("SurfaceSecondary")
    }
    
    static var surfaceElevated: Color {
        return Color("SurfaceElevated")
    }
    
    // MARK: - Text Colors
    static var textPrimary: Color {
        return Color("TextPrimary")
    }
    
    static var textSecondary: Color {
        return Color("TextSecondary")
    }
    
    static var textTertiary: Color {
        return Color("TextTertiary")
    }
    
    static var textInverse: Color {
        return Color("TextInverse")
    }
    
    // MARK: - Status Colors
    static var successColor: Color {
        return Color("SuccessColor")
    }
    
    static var warningColor: Color {
        return Color("WarningColor")
    }
    
    static var errorColor: Color {
        return Color("ErrorColor")
    }
    
    static var infoColor: Color {
        return Color("InfoColor")
    }
    
    // MARK: - Recording States
    static var recordingIdle: Color {
        return Color("RecordingIdle")
    }
    
    static var recordingActive: Color {
        return Color("RecordingActive")
    }
    
    static var recordingProcessing: Color {
        return Color("RecordingProcessing")
    }
    
    static var recordingComplete: Color {
        return Color("RecordingComplete")
    }
    
    // MARK: - Border Colors
    static var borderPrimary: Color {
        return Color("BorderPrimary")
    }
    
    static var borderSecondary: Color {
        return Color("BorderSecondary")
    }
    
    static var borderFocus: Color {
        return Color("BorderFocus")
    }
    
    // MARK: - Shadow Colors
    static var shadowLight: Color {
        return Color("ShadowLight")
    }
    
    static var shadowMedium: Color {
        return Color("ShadowMedium")
    }
    
    static var shadowDark: Color {
        return Color("ShadowDark")
    }
    
    // MARK: - Gradient Colors
    static var gradientStart: Color {
        return Color("GradientStart")
    }
    
    static var gradientEnd: Color {
        return Color("GradientEnd")
    }
    
    static var gradientMiddle: Color {
        return Color("GradientMiddle")
    }
    
    // MARK: - Custom Gradients
    static var primaryGradient: LinearGradient {
        return LinearGradient(
            colors: [primaryBlue, primaryPurple],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
    
    static var secondaryGradient: LinearGradient {
        return LinearGradient(
            colors: [secondaryBlue, secondaryPurple],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
    
    static var accentGradient: LinearGradient {
        return LinearGradient(
            colors: [accentOrange, accentPink],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
    
    static var recordingGradient: LinearGradient {
        return LinearGradient(
            colors: [recordingActive, recordingComplete],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
    
    // MARK: - Dynamic Colors (iOS 13+)
    @available(iOS 13.0, *)
    static var adaptiveBackground: Color {
        return Color(UIColor.systemBackground)
    }
    
    @available(iOS 13.0, *)
    static var adaptiveSecondaryBackground: Color {
        return Color(UIColor.secondarySystemBackground)
    }
    
    @available(iOS 13.0, *)
    static var adaptiveTertiaryBackground: Color {
        return Color(UIColor.tertiarySystemBackground)
    }
    
    @available(iOS 13.0, *)
    static var adaptiveLabel: Color {
        return Color(UIColor.label)
    }
    
    @available(iOS 13.0, *)
    static var adaptiveSecondaryLabel: Color {
        return Color(UIColor.secondaryLabel)
    }
    
    @available(iOS 13.0, *)
    static var adaptiveTertiaryLabel: Color {
        return Color(UIColor.tertiaryLabel)
    }
    
    // MARK: - Semantic Colors
    static var semanticPositive: Color {
        return successColor
    }
    
    static var semanticNegative: Color {
        return errorColor
    }
    
    static var semanticNeutral: Color {
        return textSecondary
    }
    
    static var semanticHighlight: Color {
        return primaryBlue
    }
}
