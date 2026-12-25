package io.github.ccch1mneyyy.dsh_app.root

import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class RootAccessTest {
    @Test fun onlyExitZeroWithUidZeroCountsAsGranted() {
        assertTrue(RootAccess.accepted(0, "0\n"))
        assertTrue(RootAccess.accepted(0, " 0 "))
        assertFalse(RootAccess.accepted(0, "2000"))
        assertFalse(RootAccess.accepted(1, "0"))
        assertFalse(RootAccess.accepted(0, null))
        assertFalse(RootAccess.accepted(0, ""))
    }
}
