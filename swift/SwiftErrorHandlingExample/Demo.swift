//
//  Demo.swift
//  SwiftErrorHandlingExample
//
//  Created by Adil Hussain on 27/02/2026.
//

import Foundation

enum DemoError: Error {
    case clientUpgradeRequired
}

func someFunction(clientAppVersion: Int) throws(DemoError) -> String {
    if (clientAppVersion < 2) {
        throw .clientUpgradeRequired
    }
    return "Some result"
}
