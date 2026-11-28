//
//  PDSMedia.swift
//  Prism
//
//  Prism Design System - Media Component
//

import SwiftUI

// MARK: - PDSMediaRatio

/// Predefined aspect ratios for media content
public enum PDSMediaRatio: CaseIterable, Identifiable {
    case ratio16x9   // Widescreen video
    case ratio3x2    // Classic photography
    case ratio4x3    // Standard monitor
    case ratio5x4    // Large format
    case ratio1x1    // Square
    case ratio4x5    // Portrait photo
    case ratio3x5    // Tall portrait
    case ratio9x16   // Vertical video/stories
    case custom(width: CGFloat, height: CGFloat)
    
    public var id: String { label }
    
    public var aspectRatio: CGFloat {
        switch self {
        case .ratio16x9: return 16 / 9
        case .ratio3x2: return 3 / 2
        case .ratio4x3: return 4 / 3
        case .ratio5x4: return 5 / 4
        case .ratio1x1: return 1
        case .ratio4x5: return 4 / 5
        case .ratio3x5: return 3 / 5
        case .ratio9x16: return 9 / 16
        case .custom(let width, let height): return width / height
        }
    }
    
    public var label: String {
        switch self {
        case .ratio16x9: return "16:9"
        case .ratio3x2: return "3:2"
        case .ratio4x3: return "4:3"
        case .ratio5x4: return "5:4"
        case .ratio1x1: return "1:1"
        case .ratio4x5: return "4:5"
        case .ratio3x5: return "3:5"
        case .ratio9x16: return "9:16"
        case .custom(let width, let height): return "\(Int(width)):\(Int(height))"
        }
    }
    
    // CaseIterable conformance for standard cases only
    public static var allCases: [PDSMediaRatio] {
        [.ratio16x9, .ratio3x2, .ratio4x3, .ratio5x4, .ratio1x1, .ratio4x5, .ratio3x5, .ratio9x16]
    }
}

// MARK: - PDSMediaContentMode

/// Content mode for media display
public enum PDSMediaContentMode {
    case fill       // Scales to fill, may crop
    case fit        // Scales to fit, may letterbox
}

// MARK: - PDSMedia

/// A media container component with configurable aspect ratios
public struct PDSMedia<Content: View>: View {
    public let ratio: PDSMediaRatio
    public let cornerRadius: CGFloat
    public let contentMode: PDSMediaContentMode
    public let content: () -> Content
    
    public init(
        ratio: PDSMediaRatio = .ratio16x9,
        cornerRadius: CGFloat = CornerRadius.media,
        contentMode: PDSMediaContentMode = .fill,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.ratio = ratio
        self.cornerRadius = cornerRadius
        self.contentMode = contentMode
        self.content = content
    }
    
    public var body: some View {
        Color.clear
            .aspectRatio(ratio.aspectRatio, contentMode: .fit)
            .overlay {
                content()
                    .scaledToFill()
            }
            .clipped()
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
    }
}

// MARK: - PDSMediaImage

/// A media component specifically for images
public struct PDSMediaImage: View {
    public let image: Image
    public let ratio: PDSMediaRatio
    public let cornerRadius: CGFloat
    
    public init(
        _ image: Image,
        ratio: PDSMediaRatio = .ratio16x9,
        cornerRadius: CGFloat = CornerRadius.media
    ) {
        self.image = image
        self.ratio = ratio
        self.cornerRadius = cornerRadius
    }
    
    public init(
        systemName: String,
        ratio: PDSMediaRatio = .ratio16x9,
        cornerRadius: CGFloat = CornerRadius.media
    ) {
        self.image = Image(systemName: systemName)
        self.ratio = ratio
        self.cornerRadius = cornerRadius
    }
    
    public var body: some View {
        PDSMedia(ratio: ratio, cornerRadius: cornerRadius) {
            image
                .resizable()
        }
    }
}

// MARK: - PDSAsyncMedia

/// A media component for loading remote images
public struct PDSAsyncMedia: View {
    public let url: URL?
    public let ratio: PDSMediaRatio
    public let cornerRadius: CGFloat
    
    public init(
        url: URL?,
        ratio: PDSMediaRatio = .ratio16x9,
        cornerRadius: CGFloat = CornerRadius.media
    ) {
        self.url = url
        self.ratio = ratio
        self.cornerRadius = cornerRadius
    }
    
    public var body: some View {
        PDSMedia(ratio: ratio, cornerRadius: cornerRadius) {
            AsyncImage(url: url) { phase in
                switch phase {
                case .empty:
                    placeholder
                case .success(let image):
                    image
                        .resizable()
                case .failure:
                    errorView
                @unknown default:
                    placeholder
                }
            }
        }
    }
    
    private var placeholder: some View {
        Rectangle()
            .fill(Colors.backgroundSubtle)
            .overlay {
                ProgressView()
                    .tint(Colors.iconSecondary)
            }
    }
    
    private var errorView: some View {
        Rectangle()
            .fill(Colors.backgroundSubtle)
            .overlay {
                Image(systemName: "photo")
                    .font(.system(size: IconSize.hero))
                    .foregroundColor(Colors.iconSecondary)
            }
    }
}

// MARK: - PDSMediaPlaceholder

/// A placeholder media component for empty states
public struct PDSMediaPlaceholder: View {
    public let ratio: PDSMediaRatio
    public let cornerRadius: CGFloat
    public let icon: String
    
    public init(
        ratio: PDSMediaRatio = .ratio16x9,
        cornerRadius: CGFloat = CornerRadius.media,
        icon: String = "photo"
    ) {
        self.ratio = ratio
        self.cornerRadius = cornerRadius
        self.icon = icon
    }
    
    public var body: some View {
        PDSMedia(ratio: ratio, cornerRadius: cornerRadius) {
            Rectangle()
                .fill(Colors.backgroundSubtle)
                .overlay {
                    Image(systemName: icon)
                        .font(.system(size: IconSize.hero))
                        .foregroundColor(Colors.iconSecondary)
                }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Media placeholder")
    }
}

// MARK: - Preview

/// Preview content, also rendered by the snapshot tests.
struct PDSMediaPreview: View {
    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.lg) {
                // Landscape ratios
                sectionHeader("Landscape Ratios")
            
                ForEach([PDSMediaRatio.ratio16x9, .ratio3x2, .ratio4x3, .ratio5x4], id: \.label) { ratio in
                    VStack(alignment: .leading, spacing: Spacing.xs) {
                        Text(ratio.label)
                            .typography(Typography.caption1Emphasized)
                            .foregroundColor(Colors.textSecondary)
                    
                        PDSMediaPlaceholder(ratio: ratio)
                    }
                }
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
                    .padding(.vertical, Spacing.xs)
            
                // Square
                sectionHeader("Square")
            
                VStack(alignment: .leading, spacing: Spacing.xs) {
                    Text("1:1")
                        .typography(Typography.caption1Emphasized)
                        .foregroundColor(Colors.textSecondary)
                
                    PDSMediaPlaceholder(ratio: .ratio1x1)
                }
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
                    .padding(.vertical, Spacing.xs)
            
                // Portrait ratios
                sectionHeader("Portrait Ratios")
            
                HStack(alignment: .top, spacing: Spacing.md) {
                    ForEach([PDSMediaRatio.ratio4x5, .ratio3x5, .ratio9x16], id: \.label) { ratio in
                        VStack(alignment: .leading, spacing: Spacing.xs) {
                            Text(ratio.label)
                                .typography(Typography.caption1Emphasized)
                                .foregroundColor(Colors.textSecondary)
                        
                            PDSMediaPlaceholder(ratio: ratio)
                        }
                    }
                }
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
                    .padding(.vertical, Spacing.xs)
            
                // Custom ratio
                sectionHeader("Custom Ratio")
            
                VStack(alignment: .leading, spacing: Spacing.xs) {
                    Text("21:9 (Ultrawide)")
                        .typography(Typography.caption1Emphasized)
                        .foregroundColor(Colors.textSecondary)
                
                    PDSMediaPlaceholder(ratio: .custom(width: 21, height: 9))
                }
            }
            .padding(Spacing.mdPlus)
        }
        .background(Colors.backgroundSurface)
    }
}

#Preview("PDSMedia Ratios") {
    PDSMediaPreview()
}

#Preview("PDSMedia with Images") {
    ScrollView {
        VStack(spacing: Spacing.lg) {
            Text("With Async Image")
                .typography(Typography.headline4Emphasized)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            PDSAsyncMedia(
                url: URL(string: "https://picsum.photos/800/450"),
                ratio: .ratio16x9
            )
            
            PDSAsyncMedia(
                url: URL(string: "https://picsum.photos/400/400"),
                ratio: .ratio1x1
            )
            
            Text("Placeholder States")
                .typography(Typography.headline4Emphasized)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.top, Spacing.md)
            
            HStack(spacing: Spacing.md) {
                PDSMediaPlaceholder(ratio: .ratio1x1, icon: "photo")
                PDSMediaPlaceholder(ratio: .ratio1x1, icon: "video")
                PDSMediaPlaceholder(ratio: .ratio1x1, icon: "music.note")
            }
        }
        .padding(Spacing.mdPlus)
    }
    .background(Colors.backgroundSurface)
}

// MARK: - Preview Helper

private func sectionHeader(_ title: String) -> some View {
    Text(title)
        .typography(Typography.headline4Emphasized)
        .foregroundColor(Colors.textPrimary)
        .frame(maxWidth: .infinity, alignment: .leading)
}

