package com.luckyandreas.suitmedia

private val notLetterOrDigit = Regex("[^\\p{L}\\p{N}]")

fun isPalindrome(sentence: String): Boolean {
    val letters = sentence.lowercase().replace(notLetterOrDigit, "")
    return letters.isNotEmpty() && letters == letters.reversed()
}
