package com.example.focus_fun_app

import androidx.annotation.NonNull
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import android.content.Context
import android.content.Intent

class MainActivity: FlutterActivity() {
  private val CHANNEL = "app_minimize"

  override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
    super.configureFlutterEngine(flutterEngine)
    MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
      if (call.method == "minimizeApp") {
        moveTaskToBack(true)
        result.success(null)
      } else {
        result.notImplemented()
      }
    }
  }
}