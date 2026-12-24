package com.luckyandreas.suitmedia

import android.graphics.Color
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.SystemBarStyle
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import androidx.lifecycle.compose.dropUnlessResumed
import androidx.lifecycle.viewmodel.compose.viewModel
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.rememberNavController
import com.luckyandreas.suitmedia.data.UserRepository
import com.luckyandreas.suitmedia.ui.SessionViewModel
import com.luckyandreas.suitmedia.ui.SuitmediaTheme
import com.luckyandreas.suitmedia.ui.first.FirstScreen
import com.luckyandreas.suitmedia.ui.second.SecondScreen
import com.luckyandreas.suitmedia.ui.third.ThirdScreen
import com.luckyandreas.suitmedia.ui.third.UsersViewModel

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val lightBars = SystemBarStyle.light(Color.TRANSPARENT, Color.TRANSPARENT)
        enableEdgeToEdge(statusBarStyle = lightBars, navigationBarStyle = lightBars)
        setContent { SuitmediaTheme { SuitmediaNavigation() } }
    }
}

@Composable
private fun SuitmediaNavigation(sessionViewModel: SessionViewModel = viewModel()) {
    val navController = rememberNavController()
    val session by sessionViewModel.session.collectAsStateWithLifecycle()

    NavHost(navController, startDestination = "first") {
        composable("first") {
            FirstScreen(
                onNext = { name ->
                    sessionViewModel.start(name)
                    navController.navigate("second") { launchSingleTop = true }
                },
            )
        }
        composable("second") {
            SecondScreen(
                session = session,
                onBack = dropUnlessResumed { navController.popBackStack() },
                onChooseUser = dropUnlessResumed { navController.navigate("third") },
            )
        }
        composable("third") {
            val viewModel = viewModel { UsersViewModel(UserRepository()) }
            val state by viewModel.state.collectAsStateWithLifecycle()
            ThirdScreen(
                state = state,
                onBack = dropUnlessResumed { navController.popBackStack() },
                onRefresh = viewModel::refresh,
                onLoadMore = viewModel::loadMore,
                onSelect = { user ->
                    sessionViewModel.selectUser(user)
                    navController.popBackStack("second", inclusive = false)
                },
            )
        }
    }
}
