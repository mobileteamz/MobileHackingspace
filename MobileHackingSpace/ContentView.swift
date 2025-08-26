//
//  ContentView.swift
//  MobileHackingSpace
//
//  Created by Ignacio Orona on 8/26/25.
//

import SwiftUI

// MARK: - ViewModel

final class GuestsViewModel: ObservableObject {
    @Published var guests: [Guest] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    func load() async {
        isLoading = true
        errorMessage = nil
        do {
            guests = try await GuestsService.fetchGuests()
        } catch {
            errorMessage = "No se pudo cargar la lista: \(error.localizedDescription)"
        }
        isLoading = false
    }
}

// MARK: - View
struct ContentView: View {
    @StateObject private var vm = GuestsViewModel()

    var body: some View {
        NavigationView {
            Group {
                if vm.isLoading {
                    ProgressView("Cargando invitados…")
                } else if let error = vm.errorMessage {
                    VStack(spacing: 12) {
                        Text(error)
                            .multilineTextAlignment(.center)
                        Button("Reintentar") {
                            Task { await vm.load() }
                        }
                    }
                    .padding()
                } else {
                    List(vm.guests) { guest in
                        Text(guest.name)
                    }
                }
            }
            .navigationTitle("Invitados")
        }
        .task {
            await vm.load()
        }
    }
}

