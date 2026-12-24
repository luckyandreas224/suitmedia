package com.luckyandreas.suitmedia.data

import kotlinx.serialization.SerialName
import kotlinx.serialization.Serializable

@Serializable
data class User(
    val id: Int,
    val email: String,
    @SerialName("first_name") val firstName: String,
    @SerialName("last_name") val lastName: String,
    val avatar: String,
) {
    val fullName get() = "$firstName $lastName"
}

@Serializable
data class UserPage(
    @SerialName("total_pages") val totalPages: Int,
    val data: List<User>,
)
