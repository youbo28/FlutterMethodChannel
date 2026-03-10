package com.example.native_code_app

import android.widget.Toast
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val channelName = "my_channel"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName)
                .setMethodCallHandler { call, result ->
                    if (call.method == "userName") {
                        val name = call.argument<String>("name") ?: "Guest"
                        Toast.makeText(this, name, Toast.LENGTH_LONG).show()
                        result.success(name) // Important: respond to Flutter
                    } else {
                        result.notImplemented()
                    }
                }
    }
}
