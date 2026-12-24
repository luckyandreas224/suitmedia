package com.luckyandreas.suitmedia.ui.third

import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Scaffold
import androidx.compose.material3.SnackbarHost
import androidx.compose.material3.SnackbarHostState
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.pulltorefresh.PullToRefreshBox
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.remember
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import coil.compose.AsyncImage
import com.luckyandreas.suitmedia.R
import com.luckyandreas.suitmedia.data.User
import com.luckyandreas.suitmedia.ui.BackTopBar
import com.luckyandreas.suitmedia.ui.BorderColor
import com.luckyandreas.suitmedia.ui.SecondaryTextColor

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun ThirdScreen(
    state: UsersState,
    onBack: () -> Unit,
    onRefresh: () -> Unit,
    onLoadMore: () -> Unit,
    onSelect: (User) -> Unit,
) {
    val snackbar = remember { SnackbarHostState() }
    val refreshFailed = stringResource(R.string.refresh_failed)
    LaunchedEffect(state.refreshFailed) {
        if (state.refreshFailed && state.users.isNotEmpty()) snackbar.showSnackbar(refreshFailed)
    }

    Scaffold(
        topBar = { BackTopBar(stringResource(R.string.third_screen), onBack) },
        snackbarHost = { SnackbarHost(snackbar) },
    ) { insets ->
        PullToRefreshBox(
            isRefreshing = state.refreshing,
            onRefresh = onRefresh,
            modifier = Modifier
                .fillMaxSize()
                .padding(insets),
        ) {
            LazyColumn(
                Modifier.fillMaxSize(),
                contentPadding = PaddingValues(horizontal = 20.dp, vertical = 15.dp),
            ) {
                items(state.users) { user ->
                    UserRow(user, onClick = { onSelect(user) })
                }
                if (state.hasMore) {
                    item {
                        if (state.loadMoreFailed) {
                            Retry(stringResource(R.string.load_more_failed), onLoadMore)
                        } else {
                            LaunchedEffect(state.users.size, state.refreshing) { onLoadMore() }
                            Box(
                                Modifier
                                    .fillMaxWidth()
                                    .padding(16.dp),
                                contentAlignment = Alignment.Center,
                            ) { CircularProgressIndicator() }
                        }
                    }
                }
                if (state.users.isEmpty() && !state.refreshing) {
                    item {
                        Box(Modifier.fillParentMaxSize(), contentAlignment = Alignment.Center) {
                            if (state.refreshFailed) {
                                Retry(stringResource(R.string.load_failed), onRefresh)
                            } else {
                                Text(stringResource(R.string.no_users))
                            }
                        }
                    }
                }
            }
        }
    }
}

@Composable
private fun UserRow(user: User, onClick: () -> Unit) {
    Column(Modifier.clickable(onClick = onClick)) {
        Row(
            Modifier
                .fillMaxWidth()
                .heightIn(min = 79.5.dp)
                .padding(horizontal = 18.dp, vertical = 15.dp),
            horizontalArrangement = Arrangement.spacedBy(20.dp),
            verticalAlignment = Alignment.CenterVertically,
        ) {
            AsyncImage(
                model = user.avatar,
                contentDescription = null,
                modifier = Modifier
                    .size(49.dp)
                    .clip(CircleShape)
                    .background(BorderColor),
                contentScale = ContentScale.Crop,
            )
            Column(verticalArrangement = Arrangement.spacedBy(4.dp)) {
                Text(user.fullName, fontSize = 16.sp, fontWeight = FontWeight.Medium)
                Text(
                    user.email.uppercase(),
                    fontSize = 10.sp,
                    lineHeight = 15.sp,
                    fontWeight = FontWeight.Medium,
                    color = SecondaryTextColor,
                )
            }
        }
        HorizontalDivider(thickness = 0.5.dp, color = BorderColor)
    }
}

@Composable
private fun Retry(message: String, onRetry: () -> Unit) {
    Column(Modifier.fillMaxWidth(), horizontalAlignment = Alignment.CenterHorizontally) {
        Text(message)
        TextButton(onClick = onRetry) { Text(stringResource(R.string.try_again)) }
    }
}
