import SwiftUI

// MARK: - Toggle Style

/// PDS Toggle style - custom switch appearance
public struct PDSToggleStyle: ToggleStyle {
    public var isEnabled: Bool = true

    public init(isEnabled: Bool = true) {
        self.isEnabled = isEnabled
    }
    
    public func makeBody(configuration: Configuration) -> some View {
        HStack {
            configuration.label
                .typography(Typography.body2)
                .foregroundColor(isEnabled ? Colors.textPrimary : Colors.textDisabled)
            
            Spacer()
            
            PDSSwitch(isOn: configuration.$isOn, isEnabled: isEnabled)
        }
    }
}

/// Standalone PDS Switch component
public struct PDSSwitch: View {
    @Binding public var isOn: Bool
    public var isEnabled: Bool = true
    
    private let trackWidth: CGFloat = 51
    private let trackHeight: CGFloat = 31
    private let thumbSize: CGFloat = 27
    private let thumbPadding: CGFloat = 2

    public init(
        isOn: Binding<Bool>,
        isEnabled: Bool = true
    ) {
        self._isOn = isOn
        self.isEnabled = isEnabled
    }
    
    public var body: some View {
        Button {
            if isEnabled {
                isOn.toggle()
            }
        } label: {
            ZStack(alignment: isOn ? .trailing : .leading) {
                // Track
                RoundedRectangle(cornerRadius: trackHeight / 2)
                    .fill(trackColor)
                    .frame(width: trackWidth, height: trackHeight)
                
                // Thumb
                thumbView
                    .padding(thumbPadding)
            }
            .animation(Motion.standard, value: isOn)
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Toggle")
        .accessibilityValue(isOn ? "On" : "Off")
        .accessibilityAddTraits(isEnabled ? .isButton : [.isButton, .isStaticText])
        .accessibilityHint(isEnabled ? "Double tap to toggle" : "Disabled")
    }
    
    private var trackColor: Color {
        if !isEnabled {
            return Colors.switchDisabledBackground
        }
        return isOn ? Colors.switchOnBackground : Colors.switchOffBackground
    }
    
    private var thumbColor: Color {
        if !isEnabled {
            return Colors.switchDisabledHandle
        }
        return isOn ? Colors.switchOnHandle : Colors.switchOffHandle
    }
    
    @ViewBuilder
    private var thumbView: some View {
        if isEnabled {
            Circle()
                .fill(thumbColor)
                .frame(width: thumbSize, height: thumbSize)
                .shadow(Shadows.raised)
        } else {
            Circle()
                .fill(thumbColor)
                .frame(width: thumbSize, height: thumbSize)
        }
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
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: Spacing.xxs) {
                configuration.label
                    .typography(Typography.body2)
                    .foregroundColor(isEnabled ? Colors.textPrimary : Colors.textDisabled)
                
                Text(description)
                    .typography(Typography.body4)
                    .foregroundColor(isEnabled ? Colors.textSecondary : Colors.textDisabled)
            }
            
            Spacer()
            
            PDSSwitch(isOn: configuration.$isOn, isEnabled: isEnabled)
        }
    }
}

// MARK: - Compact Toggle Style

/// Compact toggle style without label
public struct PDSCompactToggleStyle: ToggleStyle {
    public var isEnabled: Bool = true

    public init(isEnabled: Bool = true) {
        self.isEnabled = isEnabled
    }
    
    public func makeBody(configuration: Configuration) -> some View {
        PDSSwitch(isOn: configuration.$isOn, isEnabled: isEnabled)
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
