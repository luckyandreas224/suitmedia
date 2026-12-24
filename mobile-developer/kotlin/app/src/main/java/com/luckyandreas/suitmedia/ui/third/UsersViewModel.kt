package com.luckyandreas.suitmedia.ui.third

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.luckyandreas.suitmedia.data.User
import com.luckyandreas.suitmedia.data.UserRepository
import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.Job
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.launch

data class UsersState(
    val users: List<User> = emptyList(),
    val refreshing: Boolean = false,
    val refreshFailed: Boolean = false,
    val hasMore: Boolean = false,
    val loadMoreFailed: Boolean = false,
)

class UsersViewModel(private val repository: UserRepository) : ViewModel() {
    private val _state = MutableStateFlow(UsersState())
    val state = _state.asStateFlow()

    private var page = 0
    private var job: Job? = null

    init {
        refresh()
    }

    fun refresh() {
        job?.cancel()
        _state.update { it.copy(refreshing = true, refreshFailed = false) }
        job = load(1, onFailure = { it.copy(refreshing = false, refreshFailed = true) }) {
            UsersState(users = it)
        }
    }

    fun loadMore() {
        if (job?.isActive == true || !_state.value.hasMore) return
        _state.update { it.copy(loadMoreFailed = false) }
        job = load(page + 1, onFailure = { it.copy(loadMoreFailed = true) }) { newUsers ->
            _state.value.copy(users = _state.value.users + newUsers)
        }
    }

    private fun load(
        nextPage: Int,
        onFailure: (UsersState) -> UsersState,
        onSuccess: (List<User>) -> UsersState,
    ) = viewModelScope.launch {
        try {
            val result = repository.fetchUsers(nextPage)
            page = nextPage
            _state.value = onSuccess(result.data).copy(hasMore = nextPage < result.totalPages)
        } catch (e: CancellationException) {
            throw e
        } catch (_: Exception) {
            _state.update(onFailure)
        }
    }
}
