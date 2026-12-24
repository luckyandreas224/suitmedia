package com.luckyandreas.suitmedia

import org.junit.Assert.assertEquals
import org.junit.Test

class PalindromeTest {
    @Test
    fun checksSentences() {
        mapOf(
            "kasur rusak" to true,
            "step on no pets" to true,
            "put it up" to true,
            "suitmedia" to false,
            "Kasur Rusak" to true,
            "A man, a plan, a canal: Panama" to true,
            "?!" to false,
        ).forEach { (sentence, expected) ->
            assertEquals(sentence, expected, isPalindrome(sentence))
        }
    }
}
