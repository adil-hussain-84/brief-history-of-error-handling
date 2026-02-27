//
//  main.swift
//  SwiftErrorHandlingExample
//
//  Created by Adil Hussain on 27/02/2026.
//

import Foundation

do {
    let result = try someFunction(clientAppVersion: 1)
    print("Success: \(result)")
} catch is ClientUpgradeRequiredError {
    print("Error: This version of the app is no longer supported. Please upgrade to the latest version.")
} catch {
    print("Error: Something went wrong. Please try again.")
}

