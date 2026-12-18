//
//  APIError.swift
//  HappyNewYear2027
//
//  Created by Koussaïla Ben Mamar on 05/12/2026.
//

enum APIError: Error, Sendable {
    case errorMessage(String)
        
    var errorMessageString: String {
        switch self {
        case .errorMessage(let message):
            return message
        }
    }
}
