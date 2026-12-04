package com.sykaung.chemistry.sy_kaung_chemistry

import android.content.Context
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    companion object {
        private const val CHANNEL = "sykaung/native"
        private const val PREFS_NAME = "sykaung_chem_prefs"
        private const val KEY_STATE = "chem_state_json"
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "saveState" -> {
                        val json = call.argument<String>("json") ?: "{}"
                        getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
                            .edit()
                            .putString(KEY_STATE, json)
                            .apply()
                        result.success(true)
                    }
                    "loadState" -> {
                        val prefs = getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
                        result.success(prefs.getString(KEY_STATE, null))
                    }
                    "exitApp" -> {
                        result.success(true)
                        finishAndRemoveTask()
                    }
                    else -> result.notImplemented()
                }
            }
    }
}
