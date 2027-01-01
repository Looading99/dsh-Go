package io.github.ccch1mneyyy.dsh_app.overlay

import android.view.WindowManager
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class StatusOverlayPolicyTest {
    @Test fun windowFlagsNeverFocusableAndToggleTouchable() {
        val interactive = StatusOverlayPolicy.windowFlags(passthrough = false)
        assertTrue((interactive and WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE) != 0)
        assertTrue((interactive and WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE) == 0)

        val passthrough = StatusOverlayPolicy.windowFlags(passthrough = true)
        assertTrue((passthrough and WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE) != 0)
        assertTrue((passthrough and WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE) != 0)
    }

    @Test fun formatsElapsedDurationsCompactly() {
        assertEquals("0s", StatusOverlayPolicy.formatElapsed(-500))
        assertEquals("0s", StatusOverlayPolicy.formatElapsed(999))
        assertEquals("14s", StatusOverlayPolicy.formatElapsed(14_200))
        assertEquals("1:05", StatusOverlayPolicy.formatElapsed(65_000))
        assertEquals("1:02:03", StatusOverlayPolicy.formatElapsed(3_723_000))
    }

    @Test fun clampsPositionInsideScreenBounds() {
        assertEquals(6 to 6, StatusOverlayPolicy.clampPosition(-50, -20, 200, 40, 1080, 2400, 6))
        assertEquals(874 to 2354, StatusOverlayPolicy.clampPosition(2000, 3000, 200, 40, 1080, 2400, 6))
        assertEquals(300 to 120, StatusOverlayPolicy.clampPosition(300, 120, 200, 40, 1080, 2400, 6))
    }

    @Test fun pulsesOnlyForActivePhases() {
        assertTrue(StatusOverlayPolicy.shouldPulse("thinking"))
        assertTrue(StatusOverlayPolicy.shouldPulse("tool"))
        assertTrue(StatusOverlayPolicy.shouldPulse("replying"))
        assertTrue(StatusOverlayPolicy.shouldPulse("attention"))
        assertTrue(StatusOverlayPolicy.shouldPulse("stopping"))
        assertFalse(StatusOverlayPolicy.shouldPulse("done"))
        assertFalse(StatusOverlayPolicy.shouldPulse("error"))
    }

    @Test fun marqueeLoopsContinuouslyAfterInitialPause() {
        // Short text never scrolls.
        assertEquals(0f, StatusOverlayPolicy.marqueeOffsetPx(5_000L, 80f, 120f, 36f, 40f), 0.01f)
        // Within initial pause: holds at 0.
        assertEquals(0f, StatusOverlayPolicy.marqueeOffsetPx(500L, 200f, 120f, 36f, 40f, 700L), 0.01f)
        // 1s after pause at 40 px/s -> 40 px.
        assertEquals(40f, StatusOverlayPolicy.marqueeOffsetPx(1_700L, 200f, 120f, 36f, 40f, 700L), 0.01f)
        // Wraps seamlessly modulo (200 + 36 = 236): 6s * 40 = 240 -> 4 px.
        assertEquals(4f, StatusOverlayPolicy.marqueeOffsetPx(6_700L, 200f, 120f, 36f, 40f, 700L), 0.01f)
    }
}
