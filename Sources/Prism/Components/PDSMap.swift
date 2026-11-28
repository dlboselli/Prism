//
//  PDSMap.swift
//  Prism
//
//  Part of the Prism Design System (PDS)
//
//  A map component wrapping MapKit's SwiftUI Map with PDS tokens.
//  Supports framed (card) and full-bleed presentations, optional
//  markers, and configurable interaction modes. Does not request
//  user location, so no location permission is required.
//
//  Usage:
//  ```swift
//  // Framed card map
//  PDSMap(markers: markers)
//      .frame(height: 260)
//
//  // Full-bleed screen map
//  PDSMap(span: 0.09, markers: markers, cornerRadius: CornerRadius.square)
//      .ignoresSafeArea()
//
//  // Static preview (no pan/zoom)
//  PDSMap(interactionModes: [])
//
//  // Selectable markers, bound to the selected marker's id
//  PDSMap(markers: markers, selection: $selectedMarkerID)
//  ```
//

import SwiftUI
import MapKit

// MARK: - Map Marker

/// A point of interest displayed on a PDSMap
public struct PDSMapMarker: Identifiable {
    public let id: String
    public let title: String
    public let latitude: Double
    public let longitude: Double

    public init(
        id: String = UUID().uuidString,
        title: String,
        latitude: Double,
        longitude: Double
    ) {
        self.id = id
        self.title = title
        self.latitude = latitude
        self.longitude = longitude
    }

    public var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}

// MARK: - PDSMap

/// A map component with token-driven framing and accent-tinted markers
public struct PDSMap: View {
    public let markers: [PDSMapMarker]
    public let interactionModes: MapInteractionModes
    public let cornerRadius: CGFloat
    public let selection: Binding<String?>?

    @State private var position: MapCameraPosition

    public init(
        latitude: Double = 37.7749,
        longitude: Double = -122.4194,
        span: Double = 0.05,
        markers: [PDSMapMarker] = [],
        interactionModes: MapInteractionModes = .all,
        cornerRadius: CGFloat = CornerRadius.media,
        selection: Binding<String?>? = nil
    ) {
        self.markers = markers
        self.interactionModes = interactionModes
        self.cornerRadius = cornerRadius
        self.selection = selection
        _position = State(initialValue: .region(
            MKCoordinateRegion(
                center: CLLocationCoordinate2D(latitude: latitude, longitude: longitude),
                span: MKCoordinateSpan(latitudeDelta: span, longitudeDelta: span)
            )
        ))
    }

    public var body: some View {
        map
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
            .accessibilityLabel("Map")
    }

    @ViewBuilder
    private var map: some View {
        if let selection = selection {
            Map(position: $position, interactionModes: interactionModes, selection: selection) {
                markerContent
            }
        } else {
            Map(position: $position, interactionModes: interactionModes) {
                markerContent
            }
        }
    }

    @MapContentBuilder
    private var markerContent: some MapContent {
        ForEach(markers) { marker in
            Marker(marker.title, coordinate: marker.coordinate)
                .tint(Colors.accent)
                .tag(marker.id)
        }
    }
}

// MARK: - Preview

/// Preview content, also rendered by the snapshot tests.
struct PDSMapPreview: View {
    var body: some View {
        VStack(spacing: Spacing.mdPlus) {
            PDSMap(markers: [
                PDSMapMarker(title: "Ferry Building", latitude: 37.7955, longitude: -122.3937),
                PDSMapMarker(title: "Coit Tower", latitude: 37.8024, longitude: -122.4058)
            ])
                .frame(height: 260)

            PDSMap(span: 0.02, interactionModes: [])
                .frame(height: 160)
        }
        .padding(Spacing.mdPlus)
    }
}

#Preview {
    PDSMapPreview()
}
