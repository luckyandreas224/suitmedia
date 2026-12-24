package com.luckyandreas.suitmedia.ui.first

import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.safeDrawingPadding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.BasicTextField
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.LocalTextStyle
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.BiasAlignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.LocalFocusManager
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.ImeAction
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.luckyandreas.suitmedia.R
import com.luckyandreas.suitmedia.isPalindrome
import com.luckyandreas.suitmedia.ui.BorderColor
import com.luckyandreas.suitmedia.ui.ErrorColor
import com.luckyandreas.suitmedia.ui.PrimaryButton
import com.luckyandreas.suitmedia.ui.SecondaryTextColor
import com.luckyandreas.suitmedia.ui.TextColor

@Composable
fun FirstScreen(onNext: (name: String) -> Unit) {
    var name by rememberSaveable { mutableStateOf("") }
    var sentence by rememberSaveable { mutableStateOf("") }
    var nameMissing by rememberSaveable { mutableStateOf(false) }
    var sentenceMissing by rememberSaveable { mutableStateOf(false) }
    var result by rememberSaveable { mutableStateOf<Boolean?>(null) }
    val focus = LocalFocusManager.current

    Box(Modifier.fillMaxSize()) {
        Image(
            painterResource(R.drawable.background),
            contentDescription = null,
            modifier = Modifier.fillMaxSize(),
            contentScale = ContentScale.Crop,
        )
        Column(
            Modifier
                .fillMaxSize()
                .safeDrawingPadding()
                .verticalScroll(rememberScrollState())
                .padding(horizontal = 32.dp, vertical = 24.dp),
            verticalArrangement = Arrangement.spacedBy(0.dp, BiasAlignment.Vertical(-0.12f)),
            horizontalAlignment = Alignment.CenterHorizontally,
        ) {
            Image(
                painterResource(R.drawable.ic_photo),
                contentDescription = null,
                modifier = Modifier.size(116.dp),
            )
            Spacer(Modifier.height(58.dp))
            Field(
                label = stringResource(R.string.name),
                value = name,
                onValueChange = {
                    name = it
                    nameMissing = false
                },
                error = stringResource(R.string.enter_name).takeIf { nameMissing },
                imeAction = ImeAction.Next,
            )
            Spacer(Modifier.height(22.dp))
            Field(
                label = stringResource(R.string.palindrome),
                value = sentence,
                onValueChange = {
                    sentence = it
                    sentenceMissing = false
                },
                error = stringResource(R.string.enter_sentence).takeIf { sentenceMissing },
                imeAction = ImeAction.Done,
            )
            Spacer(Modifier.height(41.5.dp))
            PrimaryButton(
                stringResource(R.string.check),
                onClick = {
                    sentenceMissing = sentence.isBlank()
                    if (!sentenceMissing) {
                        focus.clearFocus()
                        result = isPalindrome(sentence)
                    }
                },
            )
            Spacer(Modifier.height(8.dp))
            PrimaryButton(
                stringResource(R.string.next),
                onClick = {
                    nameMissing = name.isBlank()
                    if (!nameMissing) {
                        focus.clearFocus()
                        onNext(name.trim())
                    }
                },
            )
        }
    }

    result?.let { isPalindrome ->
        AlertDialog(
            onDismissRequest = { result = null },
            confirmButton = {
                TextButton(onClick = { result = null }) { Text(stringResource(R.string.ok)) }
            },
            text = {
                val message = if (isPalindrome) R.string.is_palindrome else R.string.not_palindrome
                Text(stringResource(message))
            },
        )
    }
}

@Composable
private fun Field(
    label: String,
    value: String,
    onValueChange: (String) -> Unit,
    error: String?,
    imeAction: ImeAction,
) {
    val shape = RoundedCornerShape(12.dp)
    val border = if (error == null) BorderStroke(0.5.dp, BorderColor) else BorderStroke(1.dp, ErrorColor)
    val style = LocalTextStyle.current.copy(
        fontSize = 16.sp,
        fontWeight = FontWeight.Medium,
        color = TextColor,
    )
    Column(Modifier.fillMaxWidth()) {
        BasicTextField(
            value = value,
            onValueChange = onValueChange,
            modifier = Modifier.fillMaxWidth(),
            textStyle = style,
            singleLine = true,
            keyboardOptions = KeyboardOptions(imeAction = imeAction),
            decorationBox = { innerTextField ->
                Box(
                    Modifier
                        .heightIn(min = 40.dp)
                        .background(Color.White, shape)
                        .border(border, shape)
                        .padding(horizontal = 20.dp, vertical = 8.dp),
                    contentAlignment = Alignment.CenterStart,
                ) {
                    if (value.isEmpty()) {
                        Text(label, style = style, color = SecondaryTextColor.copy(alpha = 0.36f))
                    }
                    innerTextField()
                }
            },
        )
        if (error != null) {
            Text(
                error,
                modifier = Modifier.padding(start = 20.dp, top = 4.dp),
                color = ErrorColor,
                fontSize = 12.sp,
            )
        }
    }
}
