package com.luckyandreas.suitmedia.ui

import androidx.lifecycle.ViewModel
import com.luckyandreas.suitmedia.data.User
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.update

data class Session(val name: String = "", val selectedUser: User? = null)

class SessionViewModel : ViewModel() {
    private val _session = MutableStateFlow(Session())
    val session = _session.asStateFlow()

    fun start(name: String) {
        _session.value = Session(name)
    }

    fun selectUser(user: User) = _session.update { it.copy(selectedUser = user) }
}
