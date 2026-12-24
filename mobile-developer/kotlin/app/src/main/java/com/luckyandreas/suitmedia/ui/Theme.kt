package com.luckyandreas.suitmedia.ui

import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Typography
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.font.Font
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.sp
import com.luckyandreas.suitmedia.R

val PrimaryColor = Color(0xFF2B637B)
val TextColor = Color(0xFF04021D)
val SecondaryTextColor = Color(0xFF686777)
val BorderColor = Color(0xFFE2E3E4)
val ErrorColor = Color(0xFFBA1A1A)

private val poppins = FontFamily(
    Font(R.font.poppins_regular),
    Font(R.font.poppins_medium, FontWeight.Medium),
    Font(R.font.poppins_semibold, FontWeight.SemiBold),
)

private val typography = Typography().run {
    copy(
        titleLarge = titleLarge.copy(fontFamily = poppins),
        bodyLarge = bodyLarge.copy(fontFamily = poppins, letterSpacing = 0.sp),
        bodyMedium = bodyMedium.copy(fontFamily = poppins, letterSpacing = 0.sp),
        labelLarge = labelLarge.copy(fontFamily = poppins),
    )
}

@Composable
fun SuitmediaTheme(content: @Composable () -> Unit) {
    MaterialTheme(
        colorScheme = lightColorScheme(
            primary = PrimaryColor,
            background = Color.White,
            surface = Color.White,
            surfaceContainerHigh = Color.White,
            onBackground = TextColor,
            onSurface = TextColor,
        ),
        typography = typography,
        content = content,
    )
}
