//
//  Model.swift
//  MobileHackingSpace
//
//  Created by Ignacio Orona on 8/26/25.
//

import Foundation

struct Guest: Identifiable, Decodable {
    let id = UUID()
    let name: String
}
