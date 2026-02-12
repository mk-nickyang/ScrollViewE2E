import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 16) {
            withScrollView
//            noScrollView
//            noButton
        }
        .padding()
    }

    private var noScrollView: some View {
        Button(
            action: {
                print("runner row tapped")
            },
            label: {
                HStack(spacing: 12) {
                    button(title: "One", id: "runner-row-scrollview-button-one")
                    button(title: "Two", id: "runner-row-scrollview-button-two")
                    button(title: "Three", id: "runner-row-scrollview-button-three")
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
            }
        )
        .accessibilityIdentifier("runner-row")
    }

    private var withScrollView: some View {
        Button(
            action: {
                print("runner row tapped")
            },
            label: {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        button(title: "One", id: "runner-row-scrollview-button-one")
                        button(title: "Two", id: "runner-row-scrollview-button-two")
                        button(title: "Three", id: "runner-row-scrollview-button-three")
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                }
                .accessibilityIdentifier("runner-row-scrollview")
            }
        )
        .accessibilityIdentifier("runner-row")
    }

    private var noButton: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                button(title: "One", id: "runner-row-scrollview-button-one")
                button(title: "Two", id: "runner-row-scrollview-button-two")
                button(title: "Three", id: "runner-row-scrollview-button-three")
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
        }
        .accessibilityIdentifier("runner-row-scrollview")
    }

    private func button(title: String, id: String) -> some View {
        Button(title) {
            print("runner row ScrollView button tapped: \(title)")
        }
        .accessibilityIdentifier(id)
        .buttonStyle(.borderedProminent)
    }
}
