package com.luckyandreas.suitmedia.ui.second

import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.BiasAlignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.luckyandreas.suitmedia.R
import com.luckyandreas.suitmedia.ui.BackTopBar
import com.luckyandreas.suitmedia.ui.PrimaryButton
import com.luckyandreas.suitmedia.ui.Session

@Composable
fun SecondScreen(session: Session, onBack: () -> Unit, onChooseUser: () -> Unit) {
    Scaffold(
        topBar = { BackTopBar(stringResource(R.string.second_screen), onBack) },
    ) { insets ->
        Column(
            Modifier
                .fillMaxSize()
                .padding(insets)
                .padding(start = 20.dp, top = 22.dp, end = 20.dp, bottom = 28.5.dp),
        ) {
            Text(stringResource(R.string.welcome), fontSize = 12.sp, lineHeight = 18.sp)
            Text(
                session.name,
                fontSize = 18.sp,
                lineHeight = 27.sp,
                fontWeight = FontWeight.SemiBold,
                maxLines = 2,
                overflow = TextOverflow.Ellipsis,
            )
            Box(
                Modifier
                    .weight(1f)
                    .fillMaxWidth(),
                contentAlignment = BiasAlignment(0f, -0.07f),
            ) {
                Text(
                    session.selectedUser?.fullName ?: stringResource(R.string.selected_user_name),
                    fontSize = 24.sp,
                    lineHeight = 36.sp,
                    fontWeight = FontWeight.SemiBold,
                    textAlign = TextAlign.Center,
                )
            }
            PrimaryButton(
                stringResource(R.string.choose_user),
                onChooseUser,
                Modifier.padding(horizontal = 12.dp),
            )
        }
    }
}
