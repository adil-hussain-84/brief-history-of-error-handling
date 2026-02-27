//
//  main.swift
//  SwiftErrorHandlingExample
//
//  Created by Adil Hussain on 27/02/2026.
//

import Foundation

struct ClientUpgradeRequiredError: Error {}

func someFunction(clientAppVersion: Int) throws(ClientUpgradeRequiredError) -> String {
    if (clientAppVersion < 2) {
        throw ClientUpgradeRequiredError()
    }
    return "Some result"
}

do {
    let result = try someFunction(clientAppVersion: 2)
    print("Success: \(result)")
} catch {
    print("Error: This version of the app is no longer supported. Please upgrade to the latest version.")
}
