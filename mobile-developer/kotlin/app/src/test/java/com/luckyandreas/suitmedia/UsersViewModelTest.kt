package com.luckyandreas.suitmedia

import com.luckyandreas.suitmedia.data.User
import com.luckyandreas.suitmedia.data.UserApi
import com.luckyandreas.suitmedia.data.UserPage
import com.luckyandreas.suitmedia.data.UserRepository
import com.luckyandreas.suitmedia.ui.third.UsersViewModel
import java.io.IOException
import kotlinx.coroutines.CompletableDeferred
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.ExperimentalCoroutinesApi
import kotlinx.coroutines.test.UnconfinedTestDispatcher
import kotlinx.coroutines.test.resetMain
import kotlinx.coroutines.test.setMain
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Before
import org.junit.Test

@OptIn(ExperimentalCoroutinesApi::class)
class UsersViewModelTest {
    private var total = 12
    private var online = true
    private var slowPageTwo: CompletableDeferred<Unit>? = null

    private val api = object : UserApi {
        override suspend fun users(apiKey: String, page: Int, perPage: Int): UserPage {
            if (!online) throw IOException()
            if (page == 2) slowPageTwo?.await()
            val ids = (1..total).drop((page - 1) * perPage).take(perPage)
            return UserPage(
                totalPages = (total + perPage - 1) / perPage,
                data = ids.map { User(it, "user$it@reqres.in", "First$it", "Last$it", "") },
            )
        }
    }

    private fun viewModel() = UsersViewModel(UserRepository(api))

    @Before
    fun setUp() = Dispatchers.setMain(UnconfinedTestDispatcher())

    @After
    fun tearDown() = Dispatchers.resetMain()

    @Test
    fun loadsBothPagesThenStops() {
        val viewModel = viewModel()
        assertEquals(10, viewModel.state.value.users.size)
        viewModel.loadMore()
        viewModel.loadMore()
        assertEquals((1..12).toList(), viewModel.state.value.users.map { it.id })
        assertFalse(viewModel.state.value.hasMore)
    }

    @Test
    fun emptyListIsNotAFailure() {
        total = 0
        val state = viewModel().state.value
        assertTrue(state.users.isEmpty())
        assertFalse(state.refreshing || state.refreshFailed || state.hasMore)
    }

    @Test
    fun recoversFromAFailedFirstLoad() {
        online = false
        val viewModel = viewModel()
        assertTrue(viewModel.state.value.refreshFailed)
        online = true
        viewModel.refresh()
        assertFalse(viewModel.state.value.refreshFailed)
        assertEquals(10, viewModel.state.value.users.size)
    }

    @Test
    fun keepsTheListWhenTheNextPageFails() {
        val viewModel = viewModel()
        online = false
        viewModel.loadMore()
        assertTrue(viewModel.state.value.loadMoreFailed)
        assertEquals(10, viewModel.state.value.users.size)
        online = true
        viewModel.loadMore()
        assertEquals(12, viewModel.state.value.users.size)
    }

    @Test
    fun refreshDropsANextPageInFlight() {
        val viewModel = viewModel()
        slowPageTwo = CompletableDeferred()
        viewModel.loadMore()
        viewModel.refresh()
        slowPageTwo?.complete(Unit)
        assertEquals(10, viewModel.state.value.users.size)
        viewModel.loadMore()
        assertEquals(12, viewModel.state.value.users.size)
    }
}
