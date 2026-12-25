package io.github.ccch1mneyyy.dsh_app.i18n

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class AppStringsTest {
    @Test fun onlyChineseAndEnglishAreSupported() {
        assertEquals("zh", AppStrings.supportedLanguage("zh-CN"))
        assertEquals("zh", AppStrings.supportedLanguage("zh_CN"))
        assertEquals("en", AppStrings.supportedLanguage("en-US"))
        for (raw in listOf("ja", "ja-JP", "ru", "ru-RU", "es", "es-ES", "ko", "ko-KR", "fr")) {
            assertNull(raw, AppStrings.supportedLanguage(raw))
        }
    }

    @Test fun blankAndRemovedSavedChoicesFollowTheSystem() {
        assertNull(AppStrings.supportedLanguage(null))
        assertNull(AppStrings.supportedLanguage("  "))
        assertNull(AppStrings.supportedLanguage("ja"))
    }
}
