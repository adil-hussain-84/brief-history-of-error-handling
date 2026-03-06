//
//  main.swift
//  SwiftErrorHandlingExample
//
//  Created by Adil Hussain on 27/02/2026.
//

import Foundation

do {
    let value = try someFunction(clientAppVersion: 2)
    print("Success: \(value)")
} catch {
    switch error {
    case .clientUpgradeRequired:
        print("Error: This version of the app is no longer supported. Please upgrade to the latest version.")
    }
}
