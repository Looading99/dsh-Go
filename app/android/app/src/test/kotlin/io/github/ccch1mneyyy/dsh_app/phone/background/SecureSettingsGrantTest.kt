package io.github.ccch1mneyyy.dsh_app.phone.background

import io.github.ccch1mneyyy.dsh_app.R
import org.junit.Assert.*
import org.junit.Test

class SecureSettingsGrantTest {
    @Test fun suiUsesTheExistingPermissionAndGrantRoutesWithoutAnApk() {
        val sui = ShizukuStatus.fromFacts(false, true, true, false)
        assertEquals(SecureSettingsGrant.SHIZUKU_PERMISSION, SecureSettingsGrant.path(false, sui))
        assertEquals(SecureSettingsGrant.SHIZUKU, SecureSettingsGrant.path(false, sui.copy(granted = true)))
        assertEquals(SecureSettingsGrant.SETUP,
            SecureSettingsGrant.path(false, ShizukuStatus.fromFacts(false, true, false, true)))
    }

    @Test fun prefersAnAuthorizedChannelWithoutAnotherPrompt() {
        val shizuku = ShizukuStatus(installed = true, running = true, granted = true)
        assertEquals(SecureSettingsGrant.GRANTED, SecureSettingsGrant.path(true, shizuku))
        assertEquals(SecureSettingsGrant.SHIZUKU, SecureSettingsGrant.path(false, shizuku))
        assertEquals(SecureSettingsGrant.SHIZUKU_PERMISSION,
            SecureSettingsGrant.path(false, shizuku.copy(granted = false)))
    }

    @Test fun explicitSystemDenialIsNotReportedAsAGenericFailure() {
        val reason = SecureSettingsGrant.failureReason(false,
            SecureSettingsGrant.attempt(false, "systemOperationDenied"))
        assertEquals(R.string.a11y_keeper_grant_denied, reason)
        assertNotEquals(R.string.a11y_keeper_grant_failed, reason)
    }

    @Test fun acknowledgementWithoutPermissionHasItsOwnFailure() {
        assertEquals(R.string.a11y_keeper_grant_not_acquired,
            SecureSettingsGrant.failureReason(false, SecureSettingsGrant.attempt(true, null)))
    }

    @Test fun unavailableReplyDoesNotClaimAPhysicalDisconnection() {
        assertEquals(R.string.a11y_keeper_grant_unavailable,
            SecureSettingsGrant.failureReason(false, SecureSettingsGrant.attempt(false, "deviceUnavailable")))
        assertEquals(R.string.a11y_keeper_grant_unavailable,
            SecureSettingsGrant.failureReason(false, SecureSettingsGrant.Attempt.UNAVAILABLE))
    }

    @Test fun actualPermissionReadbackWinsOverEveryAttemptResult() {
        for (attempt in SecureSettingsGrant.Attempt.values()) {
            assertNull(SecureSettingsGrant.failureReason(true, attempt))
        }
    }

    @Test fun unknownAndMissingRemoteErrorsRemainGenericFailures() {
        for (error in arrayOf(null, "unexpectedRemoteError", "cancelled")) {
            assertEquals(R.string.a11y_keeper_grant_failed,
                SecureSettingsGrant.failureReason(false, SecureSettingsGrant.attempt(false, error)))
        }
    }

    @Test fun cancelledSelectionRetainsItsExistingReason() {
        assertEquals(R.string.background_selection_cancelled,
            SecureSettingsGrant.failureReason(false, SecureSettingsGrant.Attempt.CANCELLED))
    }
}
