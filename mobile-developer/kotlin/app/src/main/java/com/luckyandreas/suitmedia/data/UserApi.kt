package com.luckyandreas.suitmedia.data

import retrofit2.http.GET
import retrofit2.http.Header
import retrofit2.http.Query

interface UserApi {
    @GET("api/users")
    suspend fun users(
        @Header("x-api-key") apiKey: String,
        @Query("page") page: Int,
        @Query("per_page") perPage: Int,
    ): UserPage
}
