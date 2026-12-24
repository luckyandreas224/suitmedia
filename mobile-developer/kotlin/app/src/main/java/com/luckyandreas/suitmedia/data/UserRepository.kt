package com.luckyandreas.suitmedia.data

import com.luckyandreas.suitmedia.BuildConfig
import kotlinx.serialization.json.Json
import okhttp3.MediaType.Companion.toMediaType
import retrofit2.Retrofit
import retrofit2.converter.kotlinx.serialization.asConverterFactory
import retrofit2.create

class UserRepository(private val api: UserApi = createApi()) {
    suspend fun fetchUsers(page: Int): UserPage =
        api.users(BuildConfig.REQRES_API_KEY, page, perPage = 10)
}

private fun createApi(): UserApi {
    val json = Json { ignoreUnknownKeys = true }
    return Retrofit.Builder()
        .baseUrl("https://reqres.in/")
        .addConverterFactory(json.asConverterFactory("application/json".toMediaType()))
        .build()
        .create()
}
