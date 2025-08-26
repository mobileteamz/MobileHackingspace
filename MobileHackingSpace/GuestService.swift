//
//  GuestService.swift
//  MobileHackingSpace
//
//  Created by Ignacio Orona on 8/26/25.
//

import Foundation

enum GuestsService {
    static let url = URL(string: "https://68adbe41a0b85b2f2cf47cec.mockapi.io/api/v1/getGuests")!

    static func fetchGuests() async throws -> [Guest] {
        let (data, _) = try await URLSession.shared.data(from: url)
        
        if let guests = try? JSONDecoder().decode([Guest].self, from: data) {
            return guests
        }
        
        if let jsonString = try? JSONDecoder().decode(String.self, from: data),
           let innerData = jsonString.data(using: .utf8),
           let guests = try? JSONDecoder().decode([Guest].self, from: innerData) {
            return guests
        }

        throw URLError(.cannotParseResponse)
    }
}
