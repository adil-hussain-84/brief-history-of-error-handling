package org.example

import com.github.michaelbull.result.Err
import com.github.michaelbull.result.Ok
import com.github.michaelbull.result.Result

sealed interface DemoError

object ClientUpgradeRequiredError : DemoError

fun someFunction(clientAppVersion: Int): Result<String, DemoError> {
    return if (clientAppVersion < 2) {
        Err(ClientUpgradeRequiredError)
    } else {
        Ok("Some value")
    }
}
