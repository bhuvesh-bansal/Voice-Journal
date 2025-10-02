//
//  View.swift
//  Voice Journal
//
//  Created by Bhuvesh Bansal on 02/10/25.
//

import Foundation
import SwiftUI
import Combine

extension View {
    
    // MARK: - Layout Helpers
    @ViewBuilder
    func hSpacing(_ alignment: Alignment = .center) -> some View {
        self.frame(maxWidth: .infinity, alignment: alignment)
    }
    
    @ViewBuilder
    func vSpacing(_ alignment: Alignment = .center) -> some View {
        self.frame(maxHeight: .infinity, alignment: alignment)
    }
    
    @ViewBuilder
    func fillWidth() -> some View {
        self.frame(maxWidth: .infinity)
    }
    
    @ViewBuilder
    func fillHeight() -> some View {
        self.frame(maxHeight: .infinity)
    }
    
    @ViewBuilder
    func fillScreen() -> some View {
        self.frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    // MARK: - Corner Radius
    @ViewBuilder
    func appCornerRadius(_ radius: CGFloat = Constants.CORNER_RADIUS) -> some View {
        self.cornerRadius(radius)
    }
    
    @ViewBuilder
    func smallCornerRadius() -> some View {
        self.cornerRadius(Constants.SMALL_CORNER_RADIUS)
    }
    
    @ViewBuilder
    func largeCornerRadius() -> some View {
        self.cornerRadius(Constants.LARGE_CORNER_RADIUS)
    }
    
    // MARK: - Padding
    @ViewBuilder
    func appPadding(_ edges: Edge.Set = .all, _ size: CGFloat = Constants.PADDING_MEDIUM) -> some View {
        self.padding(edges, size)
    }
    
    @ViewBuilder
    func smallPadding(_ edges: Edge.Set = .all) -> some View {
        self.padding(edges, Constants.PADDING_SMALL)
    }
    
    @ViewBuilder
    func largePadding(_ edges: Edge.Set = .all) -> some View {
        self.padding(edges, Constants.PADDING_LARGE)
    }
    
    @ViewBuilder
    func xLargePadding(_ edges: Edge.Set = .all) -> some View {
        self.padding(edges, Constants.PADDING_XLARGE)
    }
    
    // MARK: - Shadows
    @ViewBuilder
    func appShadow(_ color: Color = Color.shadowLight, radius: CGFloat = 8, x: CGFloat = 0, y: CGFloat = 4) -> some View {
        self.shadow(color: color, radius: radius, x: x, y: y)
    }
    
    @ViewBuilder
    func lightShadow() -> some View {
        self.shadow(color: Color.shadowLight, radius: 4, x: 0, y: 2)
    }
    
    @ViewBuilder
    func mediumShadow() -> some View {
        self.shadow(color: Color.shadowMedium, radius: 8, x: 0, y: 4)
    }
    
    @ViewBuilder
    func heavyShadow() -> some View {
        self.shadow(color: Color.shadowDark, radius: 12, x: 0, y: 6)
    }
    
    // MARK: - Backgrounds
    @ViewBuilder
    func appBackground() -> some View {
        self.background(Color.backgroundPrimary)
    }
    
    @ViewBuilder
    func surfaceBackground() -> some View {
        self.background(Color.surfacePrimary)
    }
    
    @ViewBuilder
    func elevatedBackground() -> some View {
        self.background(Color.surfaceElevated)
    }
    
    // MARK: - Animations
    func appAnimation(_ animation: Animation = .easeInOut(duration: Constants.ANIMATION_DURATION)) -> some View {
        self.animation(animation, value: UUID())
    }
    
    func smoothAnimation() -> some View {
        self.animation(.easeInOut(duration: Constants.ANIMATION_DURATION), value: UUID())
    }
    
    func springAnimation() -> some View {
        self.animation(.spring(response: 0.5, dampingFraction: 0.8), value: UUID())
    }
    
    // MARK: - Placeholder
    @ViewBuilder
    func placeholder<Content: View>(
        when shouldShow: Bool,
        alignment: Alignment = .leading,
        @ViewBuilder placeholder: () -> Content
    ) -> some View {
        ZStack(alignment: alignment) {
            placeholder().opacity(shouldShow ? 1 : 0)
            self
        }
    }
    
    // MARK: - Screen Utilities
    func getRect() -> CGRect {
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            return windowScene.screen.bounds
        }
        return UIScreen.main.bounds
    }
    
    var safeArea: UIEdgeInsets {
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            return windowScene.keyWindow?.safeAreaInsets ?? .zero
        }
        return .zero
    }
    
    // MARK: - Keyboard Handling
    func keyboardObserving(offset: CGFloat = 0.0) -> some View {
        self.modifier(KeyboardObserving(offset: offset))
    }
    
    // MARK: - Popup and Overlay
    @ViewBuilder
    func showPopup<Content: View>(
        isPresented: Bool,
        transition: AnyTransition = .scale,
        @ViewBuilder content: @escaping () -> Content
    ) -> some View {
        self
            .overlay {
                if isPresented {
                    Color.black.opacity(0.3)
                        .ignoresSafeArea()
                }
            }
            .overlay {
                if isPresented {
                    content()
                        .transition(transition)
                }
            }
    }
    
    @ViewBuilder
    func showLoader(isPresented: Binding<Bool>) -> some View {
        self
            .overlay {
                if isPresented.wrappedValue {
                    Loader()
                }
            }
    }
    
    // MARK: - Alerts
    @ViewBuilder
    func showAlert(isPresented: Binding<Bool>, message: String) -> some View {
        self.modifier(AlertModifier(showAlert: isPresented, message: message))
    }
    
    @ViewBuilder
    func showAlertWithAction(
        isPresented: Binding<Bool>,
        message: String,
        actionTitle: String = "OK",
        action: @escaping () -> Void
    ) -> some View {
        self.modifier(AlertModifierWithAction(
            showAlert: isPresented,
            message: message,
            actionTitle: actionTitle,
            action: action
        ))
    }
    
    // MARK: - Haptic Feedback
    func hapticFeedback(_ style: UIImpactFeedbackGenerator.FeedbackStyle = .medium) -> some View {
        self.onTapGesture {
            CommonMethods.hapticFeedback(style)
        }
    }
    
    // MARK: - Accessibility
    // Note: These functions are removed to avoid recursive calls
    // Use SwiftUI's built-in accessibility modifiers directly
    
    // MARK: - Recording States
    @ViewBuilder
    func recordingState(_ state: String) -> some View {
        switch state {
        case Constants.RECORDING_IDLE:
            self.opacity(0.7)
        case Constants.RECORDING_ACTIVE:
            self.scaleEffect(1.05)
        case Constants.RECORDING_PROCESSING:
            self.opacity(0.5)
        case Constants.RECORDING_COMPLETE:
            self.scaleEffect(1.0)
        default:
            self
        }
    }
}

// MARK: - Supporting Modifiers
struct AlertModifier: ViewModifier {
    @Binding var showAlert: Bool
    var message: String
    
    func body(content: Content) -> some View {
        content
            .alert(Constants.APP_NAME, isPresented: $showAlert, actions: {}) {
                Text(message)
            }
    }
}

struct AlertModifierWithAction: ViewModifier {
    @Binding var showAlert: Bool
    var message: String
    var actionTitle: String
    var action: () -> Void
    
    func body(content: Content) -> some View {
        content
            .alert(Constants.APP_NAME, isPresented: $showAlert) {
                Button(actionTitle, role: .cancel, action: action)
            } message: {
                Text(message)
            }
    }
}

struct KeyboardObserving: ViewModifier {
    var offset: CGFloat
    @State var keyboardHeight: CGFloat = 0
    @State var keyboardAnimationDuration: Double = 0
    
    func body(content: Content) -> some View {
        if #available(iOS 17.0, *) {
            content
                .safeAreaPadding([.bottom], keyboardHeight)
                .edgesIgnoringSafeArea((keyboardHeight > 0) ? [.bottom] : [])
                .animation(.easeOut(duration: keyboardAnimationDuration), value: keyboardHeight)
                .onReceive(
                    NotificationCenter.default.publisher(for: UIResponder.keyboardWillChangeFrameNotification)
                        .receive(on: RunLoop.main),
                    perform: updateKeyboardHeight
                )
        } else {
            content
                .padding([.bottom], keyboardHeight)
                .edgesIgnoringSafeArea((keyboardHeight > 0) ? [.bottom] : [])
                .animation(.easeOut(duration: keyboardAnimationDuration), value: keyboardHeight)
                .onReceive(
                    NotificationCenter.default.publisher(for: UIResponder.keyboardWillChangeFrameNotification)
                        .receive(on: RunLoop.main),
                    perform: updateKeyboardHeight
                )
        }
    }
    
    func updateKeyboardHeight(_ notification: Notification) {
        guard let info = notification.userInfo else { return }
        
        keyboardAnimationDuration = (info[UIResponder.keyboardAnimationDurationUserInfoKey] as? Double) ?? 0.25
        
        guard let keyboardFrame = info[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect else { return }
        
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           keyboardFrame.origin.y == windowScene.screen.bounds.height {
            keyboardHeight = 0
        } else {
            keyboardHeight = keyboardFrame.height + offset
        }
    }
}
