//
//  ExploreTabView.swift
//  Prism
//
//  Full-bleed PDSMap with sample places. Selecting a marker
//  raises a PDSPlaceCard above the tab bar.
//

import Prism
import SwiftUI

struct ExploreTabView: View {
    @State private var selectedPlaceID: String?

    private var selectedPlace: PlaceData? {
        samplePlaces.first { $0.id == selectedPlaceID }
    }

    var body: some View {
        PDSMap(
            latitude: 37.7902,
            longitude: -122.4124,
            span: 0.06,
            markers: samplePlaces.map(\.marker),
            cornerRadius: CornerRadius.square,
            selection: $selectedPlaceID
        )
        .ignoresSafeArea()
        .overlay(alignment: .top) {
            // Legibility scrim behind the large title over busy map content
            LinearGradient(
                stops: [
                    .init(color: Colors.scrimSurface, location: 0.0),
                    .init(color: Colors.scrimSurfaceSoft, location: 0.5),
                    .init(color: Colors.scrimSurfaceClear, location: 1.0)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .frame(height: 190)
            .ignoresSafeArea(edges: .top)
            .allowsHitTesting(false)
        }
        .overlay(alignment: .bottom) {
            if let place = selectedPlace {
                PDSPlaceCard(place: place, subtitle: place.category)
                    .id(place.id)
                    .padding(.horizontal, Spacing.pagePadding)
                    .padding(.bottom, Spacing.sm)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .animation(Motion.spring, value: selectedPlaceID)
    }
}

#Preview {
    ExploreTabView()
}
