//
//  Note.swift
//  Gauth
//
//  Created by Ricky Vishwas on 27/01/26.
//

import Foundation

struct Note: Identifiable, Codable {
    let id: String
    let note: String

    enum CodingKeys: String, CodingKey {
        case id = "_id"   // 👈 matches MongoDB
        case note
    }
}

//struct API {
//    static let baseURL = "http://192.168.29.136:3000/api/" // 👈 your backend
//}
