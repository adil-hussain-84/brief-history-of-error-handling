//
//  Demo.swift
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
