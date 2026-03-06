package org.example

import com.github.michaelbull.result.fold

fun main() {
    someFunction(2).fold(
        success = { value -> println("Success: $value") },
        failure = { error -> handleError(error) },
    )
}

private fun handleError(error: DemoError) {
    when (error) {
        ClientUpgradeRequiredError -> println("Error: This version of the app is no longer supported. Please upgrade to the latest version.")
    }
}
