//
//  CustomFonts.swift
//  Voice Journal
//
//  Created by Bhuvesh Bansal on 02/10/25.
//

import Foundation
import UIKit
import SwiftUI

extension Font {
    
    enum CustomFont: String {
        case systemRegular = "SF Pro Display Regular"
        case systemMedium = "SF Pro Display Medium"
        case systemSemiBold = "SF Pro Display SemiBold"
        case systemBold = "SF Pro Display Bold"
        case systemLight = "SF Pro Display Light"
        case systemThin = "SF Pro Display Thin"
        case systemHeavy = "SF Pro Display Heavy"
        case systemBlack = "SF Pro Display Black"
        
        // Alternative fonts (if you want to use custom fonts)
        case poppinsRegular = "Poppins-Regular"
        case poppinsMedium = "Poppins-Medium"
        case poppinsSemiBold = "Poppins-SemiBold"
        case poppinsBold = "Poppins-Bold"
        case poppinsLight = "Poppins-Light"
    }
    
    // MARK: - System Fonts (Recommended for iOS)
    static func systemFont(_ weight: Font.Weight, size: CGFloat) -> Font {
        return Font.system(size: size, weight: weight, design: .default)
    }
    
    static func systemFont(_ weight: Font.Weight, size: CGFloat, design: Font.Design) -> Font {
        return Font.system(size: size, weight: weight, design: design)
    }
    
    // MARK: - Custom Font Methods
    static func custom(_ type: CustomFont, size: CGFloat) -> Font {
        return Font.custom(type.rawValue, size: size)
    }
    
    // MARK: - Predefined Font Styles
    static var largeTitle: Font {
        return systemFont(.bold, size: 34)
    }
    
    static var title1: Font {
        return systemFont(.bold, size: 28)
    }
    
    static var title2: Font {
        return systemFont(.bold, size: 22)
    }
    
    static var title3: Font {
        return systemFont(.semibold, size: 20)
    }
    
    static var headline: Font {
        return systemFont(.semibold, size: 17)
    }
    
    static var body: Font {
        return systemFont(.regular, size: 17)
    }
    
    static var callout: Font {
        return systemFont(.regular, size: 16)
    }
    
    static var subheadline: Font {
        return systemFont(.regular, size: 15)
    }
    
    static var footnote: Font {
        return systemFont(.regular, size: 13)
    }
    
    static var caption1: Font {
        return systemFont(.regular, size: 12)
    }
    
    static var caption2: Font {
        return systemFont(.regular, size: 11)
    }
    
    // MARK: - Custom App Fonts
    static var appTitle: Font {
        return systemFont(.bold, size: 32)
    }
    
    static var appSubtitle: Font {
        return systemFont(.medium, size: 18)
    }
    
    static var appBody: Font {
        return systemFont(.regular, size: 16)
    }
    
    static var appCaption: Font {
        return systemFont(.regular, size: 14)
    }
    
    static var appButton: Font {
        return systemFont(.semibold, size: 16)
    }
    
    static var appNavigationTitle: Font {
        return systemFont(.semibold, size: 20)
    }
    
    static var appTabBar: Font {
        return systemFont(.medium, size: 12)
    }
    
    // MARK: - Recording Interface Fonts
    static var recordingTitle: Font {
        return systemFont(.bold, size: 24)
    }
    
    static var recordingSubtitle: Font {
        return systemFont(.medium, size: 16)
    }
    
    static var recordingDuration: Font {
        return systemFont(.regular, size: 18, design: .monospaced)
    }
    
    static var recordingStatus: Font {
        return systemFont(.medium, size: 14)
    }
    
    // MARK: - Journal Entry Fonts
    static var entryTitle: Font {
        return systemFont(.semibold, size: 18)
    }
    
    static var entryContent: Font {
        return systemFont(.regular, size: 16)
    }
    
    static var entryTimestamp: Font {
        return systemFont(.regular, size: 12)
    }
    
    static var entryDuration: Font {
        return systemFont(.regular, size: 12, design: .monospaced)
    }
    
    // MARK: - Onboarding Fonts
    static var onboardingTitle: Font {
        return systemFont(.bold, size: 28)
    }
    
    static var onboardingSubtitle: Font {
        return systemFont(.medium, size: 20)
    }
    
    static var onboardingDescription: Font {
        return systemFont(.regular, size: 16)
    }
    
    // MARK: - Error and Alert Fonts
    static var errorTitle: Font {
        return systemFont(.semibold, size: 18)
    }
    
    static var errorMessage: Font {
        return systemFont(.regular, size: 16)
    }
    
    static var alertTitle: Font {
        return systemFont(.semibold, size: 17)
    }
    
    static var alertMessage: Font {
        return systemFont(.regular, size: 15)
    }
    
    // MARK: - Accessibility Fonts
    static func accessibleFont(_ baseFont: Font, accessibilitySize: CGFloat) -> Font {
        return Font.system(size: accessibilitySize)
    }
    
    // MARK: - Dynamic Type Support
    static func dynamicFont(_ style: UIFont.TextStyle, weight: Font.Weight = .regular) -> Font {
        return Font(UIFont.preferredFont(forTextStyle: style))
    }
}

// MARK: - Font Weight Extensions
extension Font.Weight {
    static var appRegular: Font.Weight { return .regular }
    static var appMedium: Font.Weight { return .medium }
    static var appSemibold: Font.Weight { return .semibold }
    static var appBold: Font.Weight { return .bold }
    static var appLight: Font.Weight { return .light }
    static var appThin: Font.Weight { return .thin }
    static var appHeavy: Font.Weight { return .heavy }
    static var appBlack: Font.Weight { return .black }
}

// MARK: - Font Design Extensions
extension Font.Design {
    static var appDefault: Font.Design { return .default }
    static var appSerif: Font.Design { return .serif }
    static var appRounded: Font.Design { return .rounded }
    static var appMonospaced: Font.Design { return .monospaced }
}
