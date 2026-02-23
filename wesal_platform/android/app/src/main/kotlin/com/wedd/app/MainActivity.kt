package com.wedd.app

import android.os.Bundle
import androidx.core.view.WindowCompat
import io.flutter.embedding.android.FlutterActivity

class MainActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        
        // Enable Edge-to-Edge display for Android 15+ compatibility
        // Starting with Android 15 (API 35), Edge-to-Edge is enabled by default,
        // but we explicitly enable it here for compatibility with older systems
        // and to ensure proper handling of system bars and window insets
        WindowCompat.setDecorFitsSystemWindows(window, false)
    }
}


















