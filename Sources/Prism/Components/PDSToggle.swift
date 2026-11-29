import SwiftUI

// MARK: - Toggle Style

/// PDS toggle style: the label in Prism type, with the system switch tinted in the accent color.
///
/// The switch is the system one, so it follows the look of the iOS version it runs on.
public struct PDSToggleStyle: ToggleStyle {
    public var isEnabled: Bool = true

    public init(isEnabled: Bool = true) {
        self.isEnabled = isEnabled
    }

    public func makeBody(configuration: Configuration) -> some View {
        Toggle(isOn: configuration.$isOn) {
            configuration.label
                .typography(Typography.body2)
                .foregroundColor(isEnabled ? Colors.textPrimary : Colors.textDisabled)
        }
        .toggleStyle(.switch)
        .tint(Colors.accent)
        .disabled(!isEnabled)
    }
}

/// The system switch on its own, tinted in the accent color.
///
/// It has no visible label. Add `accessibilityLabel(_:)` so VoiceOver can name it.
public struct PDSSwitch: View {
    @Binding public var isOn: Bool
    public var isEnabled: Bool = true

    public init(
        isOn: Binding<Bool>,
        isEnabled: Bool = true
    ) {
        self._isOn = isOn
        self.isEnabled = isEnabled
    }

    public var body: some View {
        Toggle(isOn: $isOn) { EmptyView() }
            .labelsHidden()
            .toggleStyle(.switch)
            .tint(Colors.accent)
            .disabled(!isEnabled)
    }
}

// MARK: - Toggle with Description

/// Toggle style with a secondary description text
public struct PDSToggleWithDescriptionStyle: ToggleStyle {
    public let description: String
    public var isEnabled: Bool = true

    public init(
        description: String,
        isEnabled: Bool = true
    ) {
        self.description = description
        self.isEnabled = isEnabled
    }

    public func makeBody(configuration: Configuration) -> some View {
        Toggle(isOn: configuration.$isOn) {
            VStack(alignment: .leading, spacing: Spacing.xxs) {
                configuration.label
                    .typography(Typography.body2)
                    .foregroundColor(isEnabled ? Colors.textPrimary : Colors.textDisabled)

                Text(description)
                    .typography(Typography.body4)
                    .foregroundColor(isEnabled ? Colors.textSecondary : Colors.textDisabled)
            }
        }
        .toggleStyle(.switch)
        .tint(Colors.accent)
        .disabled(!isEnabled)
    }
}

// MARK: - Compact Toggle Style

/// Compact toggle style: the switch only. The label is hidden but still read by VoiceOver.
public struct PDSCompactToggleStyle: ToggleStyle {
    public var isEnabled: Bool = true

    public init(isEnabled: Bool = true) {
        self.isEnabled = isEnabled
    }

    public func makeBody(configuration: Configuration) -> some View {
        Toggle(isOn: configuration.$isOn) { configuration.label }
            .labelsHidden()
            .toggleStyle(.switch)
            .tint(Colors.accent)
            .disabled(!isEnabled)
    }
}

// MARK: - View Extensions

extension View {
    /// Applies PDS toggle style
    public func pdsToggle(isEnabled: Bool = true) -> some View {
        self.toggleStyle(PDSToggleStyle(isEnabled: isEnabled))
    }
    
    /// Applies PDS toggle style with description
    public func pdsToggle(description: String, isEnabled: Bool = true) -> some View {
        self.toggleStyle(PDSToggleWithDescriptionStyle(description: description, isEnabled: isEnabled))
    }
    
    /// Applies compact PDS toggle style (switch only)
    public func pdsCompactToggle(isEnabled: Bool = true) -> some View {
        self.toggleStyle(PDSCompactToggleStyle(isEnabled: isEnabled))
    }
}

// MARK: - Preview

/// Preview content, also rendered by the snapshot tests.
struct PDSTogglePreview: View {
    var body: some View {
        VStack(spacing: Spacing.xl) {
            // Standard toggle
            VStack(alignment: .leading, spacing: PDSTextScale.content.lineSpacing) {
                Text("Standard Toggle")
                    .typography(PDSTextScale.content.headline)
                    .foregroundColor(Colors.textPrimary)
            
                Toggle("Notifications", isOn: .constant(true))
                    .pdsToggle()
            
                Toggle("Dark Mode", isOn: .constant(false))
                    .pdsToggle()
            }
        
            Rectangle()
                .fill(Colors.separator)
                .frame(height: 1)
                .background(Colors.separator)
        
            // Toggle with description
            VStack(alignment: .leading, spacing: PDSTextScale.content.lineSpacing) {
                Text("With Description")
                    .typography(PDSTextScale.content.headline)
                    .foregroundColor(Colors.textPrimary)
            
                Toggle("Push Notifications", isOn: .constant(true))
                    .pdsToggle(description: "Receive notifications about activity on your posts")
            }
        
            Rectangle()
                .fill(Colors.separator)
                .frame(height: 1)
                .background(Colors.separator)
        
            // Compact toggle
            VStack(alignment: .leading, spacing: PDSTextScale.content.lineSpacing) {
                Text("Compact (Switch Only)")
                    .typography(PDSTextScale.content.headline)
                    .foregroundColor(Colors.textPrimary)
            
                HStack {
                    Text("Wi-Fi")
                        .typography(Typography.body2)
                        .foregroundColor(Colors.textPrimary)
                
                    Spacer()
                
                    Toggle("", isOn: .constant(true))
                        .pdsCompactToggle()
                }
            }
        
            Rectangle()
                .fill(Colors.separator)
                .frame(height: 1)
                .background(Colors.separator)
        
            // Disabled toggles
            VStack(alignment: .leading, spacing: PDSTextScale.content.lineSpacing) {
                Text("Disabled")
                    .typography(PDSTextScale.content.headline)
                    .foregroundColor(Colors.textPrimary)
            
                Toggle("Disabled On", isOn: .constant(true))
                    .pdsToggle(isEnabled: false)
            
                Toggle("Disabled Off", isOn: .constant(false))
                    .pdsToggle(isEnabled: false)
            }
        }
        .padding(Spacing.lg)
        .background(Colors.backgroundSurface)
    }
}

#Preview("Toggle Styles") {
    PDSTogglePreview()
}
