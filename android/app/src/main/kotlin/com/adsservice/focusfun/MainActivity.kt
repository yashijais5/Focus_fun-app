package com.adsservice.focusfun

import android.app.AlarmManager
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.provider.Settings
import androidx.annotation.NonNull
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.adsservice.focusfun"
    private val OVERLAY_PERMISSION_REQUEST_CODE = 1234
    private var flutterChannel: MethodChannel? = null
    private var permissionResult: MethodChannel.Result? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
    }

    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        flutterChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)

        flutterChannel?.setMethodCallHandler { call, result ->
            when (call.method) {
                "checkAndRequestPermissions" -> {
                    permissionResult = result
                    checkAndRequestPermissions()
                }

                "saveGameToLaunch" -> {
                    val routeName = call.argument<String>("routeName")
                    saveRouteName(routeName)
                    result.success(null)
                }

                "getSavedRoute" -> {
                    val prefs = getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
                    val route = prefs.getString("flutter.game_route", "/")
                    result.success(route)
                }

                "reopenApp" -> {
                    reopenApp()
                    result.success(null)
                }

                "minimizeApp" -> {
                    minimizeApp()
                    result.success(null)
                }

                "clearSavedRoute" -> {
                    clearSavedRoute()
                    result.success(null)
                }

                else -> result.notImplemented()
            }
        }
    }

    private fun checkAndRequestPermissions() {
        val overlayGranted = Settings.canDrawOverlays(this)
        val alarmGranted = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            val alarmManager = getSystemService(Context.ALARM_SERVICE) as AlarmManager
            alarmManager.canScheduleExactAlarms()
        } else {
            true
        }

        if (!overlayGranted) {
            val intent = Intent(
                Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                Uri.parse("package:$packageName")
            )
            startActivityForResult(intent, OVERLAY_PERMISSION_REQUEST_CODE)
        }

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S && !alarmGranted) {
            val intent = Intent(Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM)
            startActivity(intent)
        }

        // Return the combined permission status to Flutter
        val granted = overlayGranted && alarmGranted
        permissionResult?.success(granted)
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)

        if (requestCode == OVERLAY_PERMISSION_REQUEST_CODE) {
            val granted = Settings.canDrawOverlays(this)
            flutterChannel?.invokeMethod("overlayPermissionResult", granted)
        }
    }

    private fun saveRouteName(routeName: String?) {
        val sharedPref = getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
        sharedPref.edit().putString("flutter.game_route", routeName).apply()
    }

    private fun clearSavedRoute() {
        val sharedPref = getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
        sharedPref.edit().remove("flutter.game_route").apply()
    }

    private fun reopenApp() {
        val intent = Intent(applicationContext, MainActivity::class.java)
        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP)
        applicationContext.startActivity(intent)
    }

    private fun minimizeApp() {
        moveTaskToBack(true)
    }
}



// package com.adsservice.focusfun

// import android.app.AlarmManager
// import android.content.Context
// import android.content.Intent
// import android.net.Uri
// import android.os.Build
// import android.os.Bundle
// import android.provider.Settings
// import androidx.annotation.NonNull
// import io.flutter.embedding.android.FlutterActivity
// import io.flutter.embedding.engine.FlutterEngine
// import io.flutter.plugin.common.MethodChannel

// class MainActivity : FlutterActivity() {
//     private val CHANNEL = "com.adsservice.focusfun"
//     private val OVERLAY_PERMISSION_REQUEST_CODE = 1234
//     private var overlayPermissionResult: MethodChannel.Result? = null
//     private var flutterChannel: MethodChannel? = null

//     override fun onCreate(savedInstanceState: Bundle?) {
//         super.onCreate(savedInstanceState)

//         // Check overlay permission
//         if (!Settings.canDrawOverlays(this)) {
//             val intent = Intent(
//                 Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
//                 Uri.parse("package:$packageName")
//             )
//             startActivityForResult(intent, OVERLAY_PERMISSION_REQUEST_CODE)
//         }

//         // Handle SCHEDULE_EXACT_ALARM permission for Android 12+
//         if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
//             val alarmManager = getSystemService(Context.ALARM_SERVICE) as AlarmManager
//             if (!alarmManager.canScheduleExactAlarms()) {
//                 val intent = Intent(Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM)
//                 startActivity(intent)
//             }
//         }
//     }

//     override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
//         super.configureFlutterEngine(flutterEngine)

//         flutterChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)

//         flutterChannel?.setMethodCallHandler { call, result ->
//             when (call.method) {
//                 "saveGameToLaunch" -> {
//                     val routeName = call.argument<String>("routeName")
//                     saveRouteName(routeName)
//                     result.success(null)
//                 }

//                 "getSavedRoute" -> {
//                     val prefs = getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
//                     val route = prefs.getString("flutter.game_route", "/")
//                     result.success(route)
//                 }

//                 "reopenApp" -> {
//                     reopenApp()
//                     result.success(null)
//                 }

//                 "minimizeApp" -> {
//                     minimizeApp()
//                     result.success(null)
//                 }

//                 "clearSavedRoute" -> {
//                     clearSavedRoute()
//                     result.success(null)
//                 }
                
               



//                 else -> result.notImplemented()
//             }
//         }
//     }

//     override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
//         super.onActivityResult(requestCode, resultCode, data)

//         if (requestCode == OVERLAY_PERMISSION_REQUEST_CODE) {
//             val granted = Settings.canDrawOverlays(this)
//             // Send result back to Flutter if needed
//             flutterChannel?.invokeMethod("overlayPermissionResult", granted)
//         }
//     }

    

  
//     private fun saveRouteName(routeName: String?) {
//         val sharedPref = getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
//         sharedPref.edit().putString("flutter.game_route", routeName).apply()
//     }

//     private fun clearSavedRoute() {
//         val sharedPref = getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
//         sharedPref.edit().remove("flutter.game_route").apply()
//     }

//     private fun reopenApp() {
//         val intent = Intent(applicationContext, MainActivity::class.java)
//         intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP)
//         applicationContext.startActivity(intent)
//     }

//     private fun minimizeApp() {
//         moveTaskToBack(true)
//     }
// }






// package com.adsservice.focusfun

// import android.app.AlarmManager
// import android.content.Context
// import android.content.Intent
// import android.net.Uri
// import android.os.Build
// import android.os.Bundle
// import android.provider.Settings
// import androidx.annotation.NonNull
// import io.flutter.embedding.android.FlutterActivity
// import io.flutter.embedding.engine.FlutterEngine
// import io.flutter.plugin.common.MethodChannel

// class MainActivity : FlutterActivity() {
//     private val CHANNEL = "com.adsservice.focusfun"

//     override fun onCreate(savedInstanceState: Bundle?) {
//         super.onCreate(savedInstanceState)

//         // Handle SYSTEM_ALERT_WINDOW permission
//         if (!Settings.canDrawOverlays(this)) {
//             val intent = Intent(
//                 Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
//                 Uri.parse("package:$packageName")
//             )
//             startActivity(intent)
//             return
//         }

//         // Handle SCHEDULE_EXACT_ALARM permission for Android 12+
//         if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
//             val alarmManager = getSystemService(Context.ALARM_SERVICE) as AlarmManager
//             if (!alarmManager.canScheduleExactAlarms()) {
//                 val intent = Intent(Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM)
//                 startActivity(intent)
//                 return
//             }
//         }

//         // After permissions, Flutter will continue as expected
//     }

//     override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
//         super.configureFlutterEngine(flutterEngine)

//         MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
//             when (call.method) {
//                 "saveGameToLaunch" -> {
//                     val routeName = call.argument<String>("routeName")
//                     saveRouteName(routeName)
//                     result.success(null)
//                 }

//                 "getSavedRoute" -> {
//                     val prefs = getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
//                     val route = prefs.getString("flutter.game_route", "/")
//                     result.success(route)
//                 }

//                 "reopenApp" -> {
//                     reopenApp()
//                     result.success(null)
//                 }

//                 "minimizeApp" -> {
//                     minimizeApp()
//                     result.success(null)
//                 }

//                 "clearSavedRoute" -> {
//                     clearSavedRoute()
//                     result.success(null)
//                 }

//                 else -> result.notImplemented()
//             }
//         }
//     }

//     private fun saveRouteName(routeName: String?) {
//         val sharedPref = getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
//         sharedPref.edit().putString("flutter.game_route", routeName).apply()
//     }

//     private fun clearSavedRoute() {
//         val sharedPref = getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
//         sharedPref.edit().remove("flutter.game_route").apply()
//     }

//     private fun reopenApp() {
//         val intent = Intent(applicationContext, MainActivity::class.java)
//         intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP)
//         applicationContext.startActivity(intent)
//     }

//     private fun minimizeApp() {
//         moveTaskToBack(true)
//     }
// }



// package com.adsservice.focusfun

// import androidx.annotation.NonNull
// import io.flutter.embedding.android.FlutterActivity
// import io.flutter.embedding.engine.FlutterEngine
// import io.flutter.plugin.common.MethodChannel
// import android.content.Context
// import android.content.Intent



// import android.app.AlarmManager

// import android.net.Uri
// import android.os.Build
// import android.os.Bundle
// import android.provider.Settings

// class MainActivity: FlutterActivity() {
//   // private val CHANNEL = "app_minimize"

//   // override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
//   //   super.configureFlutterEngine(flutterEngine)
//   //   MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
//   //     if (call.method == "minimizeApp") {
//   //       moveTaskToBack(true)
//   //       result.success(null)
//   //     } else {
//   //       result.notImplemented()
//   //     }
//   //   }
//   // }



//   private val CHANNEL = "com.adsservice.focusfun"




//     override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
//         super.configureFlutterEngine(flutterEngine)

//         MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler {
//             call, result ->
//             when (call.method) {
//                 "saveGameToLaunch" -> {
//                     val routeName = call.argument<String>("routeName")
//                     saveRouteName(routeName)
//                     result.success(null)
//                 }

//                 "getSavedRoute" -> {
//                     val prefs = getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
//                     val route = prefs.getString("flutter.game_route", "/")
//                     result.success(route)
//                 }

//                 "reopenApp" -> {
//                     reopenApp()
//                     result.success(null)
//                 }

//                  "minimizeApp" -> {
//                     minimizeApp()
//                     result.success(null)
//                 }
                
//                 "clearSavedRoute" -> {
//     clearSavedRoute()
//     result.success(null)
// }
//                 else -> result.notImplemented()
//             }
//         }
//     }

//     private fun saveRouteName(routeName: String?) {
//         val sharedPref = getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
//         sharedPref.edit().putString("flutter.game_route", routeName).apply()
//     }

//     private fun reopenApp() {
//         val intent = Intent(applicationContext, MainActivity::class.java)
//         intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP)
//         applicationContext.startActivity(intent)
//     }


//     private fun minimizeApp() {
//         moveTaskToBack(true)
//     }

//     private fun clearSavedRoute() {
//     val sharedPref = getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
//     sharedPref.edit().remove("flutter.game_route").apply()
// }




// }

// package com.example.task_1

// import android.content.Context
// import android.content.Intent
// import io.flutter.embedding.android.FlutterActivity
// import io.flutter.embedding.engine.FlutterEngine
// import io.flutter.plugin.common.MethodChannel

// class MainActivity : FlutterActivity() {

//     private val CHANNEL = "com.yourcompany.reopen"

//     override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
//         super.configureFlutterEngine(flutterEngine)

//         MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler {
//             call, result ->
//             when (call.method) {
//                 "saveGameToLaunch" -> {
//                     val routeName = call.argument<String>("routeName")
//                     saveRouteName(routeName)
//                     result.success(null)
//                 }

//                 "getSavedRoute" -> {
//                     val prefs = getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
//                     val route = prefs.getString("flutter.game_route", "/")
//                     result.success(route)
//                 }

//                 "reopenApp" -> {
//                     reopenApp()
//                     result.success(null)
//                 }

//                 else -> result.notImplemented()
//             }
//         }
//     }

//     private fun saveRouteName(routeName: String?) {
//         val sharedPref = getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
//         sharedPref.edit().putString("flutter.game_route", routeName).apply()
//     }

//     private fun reopenApp() {
//         val intent = Intent(applicationContext, MainActivity::class.java)
//         intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP)
//         applicationContext.startActivity(intent)
//     }
// }





// package com.example.task_1

// import android.content.Context
// import android.content.Intent
// import io.flutter.embedding.android.FlutterActivity
// import io.flutter.embedding.engine.FlutterEngine
// import io.flutter.plugin.common.MethodChannel

// class MainActivity : FlutterActivity() {

//     private val CHANNEL = "com.yourcompany.reopen"

//     override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
//         super.configureFlutterEngine(flutterEngine)

//         MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler {
//             call, result ->
//             when (call.method) {
//                 "saveGameToLaunch" -> {
//                     val routeName = call.argument<String>("routeName")
//                     saveRouteName(routeName)
//                     result.success(null)
//                 }

//                    "getSavedRoute" -> {
//                     val prefs = getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
//                     val route = prefs.getString("flutter.game_route", "/")
//                     result.success(route)
//                 }
//                 "reopenApp" -> {
//                     reopenApp()
//                     result.success(null)
//                 }
//                 else -> result.notImplemented()
//             }
//         }
//     }

//     private fun saveRouteName(routeName: String?) {
//         val sharedPref = getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
//         sharedPref.edit().putString("flutter.game_route", routeName).apply()
//         // Flutter uses keys like "flutter.KEY_NAME" and values must be in quotes for strings
//     }

//     private fun reopenApp() {
//         val intent = Intent(applicationContext, MainActivity::class.java)
//         intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP)
//         applicationContext.startActivity(intent)
//     }
// }










// package com.example.task_1

// import android.app.AlarmManager
// import android.app.PendingIntent
// import android.content.Intent
// import android.os.Build
// import android.provider.Settings
// import android.net.Uri
// import android.content.Context
// import io.flutter.embedding.android.FlutterActivity
// import io.flutter.embedding.engine.FlutterEngine
// import io.flutter.plugin.common.MethodChannel


// class MainActivity : FlutterActivity() {


//   private val CHANNEL = "com.yourcompany.reopen"  // Should match the Dart side

//     override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
//         super.configureFlutterEngine(flutterEngine)

//         MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler {
//             call, result ->
//             when (call.method) {
//                 "saveGameToLaunch" -> {
//                     val routeName = call.argument<String>("routeName")
//                     saveRouteName(routeName)
//                     result.success(null)
//                 }
//                 "reopenApp" -> {
//                     reopenApp()
//                     result.success(null)
//                 }
//                 else -> result.notImplemented()
//             }
//         }
//     }

//     private fun saveRouteName(routeName: String?) {
//         val sharedPref = getSharedPreferences("reopen_prefs", Context.MODE_PRIVATE)
//         sharedPref.edit().putString("game_route", routeName).apply()
//     }

//     private fun reopenApp() {
//         val intent = Intent(applicationContext, MainActivity::class.java)
//         intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP)
//         applicationContext.startActivity(intent)
//     }

// }

// class MainActivity : FlutterActivity() {
//     private val CHANNEL = "app.channel.restart"

//     override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
//         super.configureFlutterEngine(flutterEngine)

//         MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
//             when (call.method) {
//                 "scheduleRestart" -> {
//                     scheduleAppRestart()
//                     result.success(null)
//                 }
//                 "minimizeApp" -> {
//                     minimizeApp()
//                     result.success(null)
//                 }
//                 else -> result.notImplemented()
//             }
//         }
//     }



//     private fun minimizeApp() {
        
//         moveTaskToBack(true)
//     }





//      private fun scheduleAppRestart() {
//         if (!requestExactAlarmPermission()) return

//         val alarmManager = getSystemService(ALARM_SERVICE) as AlarmManager
//         val intent = Intent(this, MainActivity::class.java)
//         intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP)

//         val pendingIntent = PendingIntent.getActivity(
//             this,
//             0,
//             intent,
//             PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
//         )

        
//         alarmManager.setExactAndAllowWhileIdle(
//             AlarmManager.RTC_WAKEUP,
//             System.currentTimeMillis() + 1000,
//             pendingIntent
//         )
//     }

//     private fun requestExactAlarmPermission(): Boolean {
//         if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
//             val alarmManager = getSystemService(Context.ALARM_SERVICE) as AlarmManager
//             if (!alarmManager.canScheduleExactAlarms()) {
//                 val intent = Intent(Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM)
//                 intent.data = Uri.parse("package:$packageName")
//                 intent.flags = Intent.FLAG_ACTIVITY_NEW_TASK
//                 startActivity(intent)
//                 return false
//             }
//         }
//         return true
//     }
// }
//     private fun scheduleAppRestart(route: String?) {
//     if (!requestExactAlarmPermission()) return

//     val alarmManager = getSystemService(ALARM_SERVICE) as AlarmManager
//     val intent = Intent(this, MainActivity::class.java)
//     intent.putExtra("route", route)
//     intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP)

//     val pendingIntent = PendingIntent.getActivity(
//         this, 0, intent, PendingIntent.FLAG_IMMUTABLE
//     )

//     alarmManager.setExact(
//         AlarmManager.RTC_WAKEUP,
//         System.currentTimeMillis() + 1000,
//         pendingIntent
//     )
// }

//     private fun requestExactAlarmPermission(): Boolean {
//         if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
//             val alarmManager = getSystemService(Context.ALARM_SERVICE) as AlarmManager
//             if (!alarmManager.canScheduleExactAlarms()) {
//                 val intent = Intent(Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM)
//                 intent.data = Uri.parse("package:$packageName")
//                 intent.flags = Intent.FLAG_ACTIVITY_NEW_TASK
//                 startActivity(intent)
//                 return false
//             }
//         }
//         return true
//     }
//     override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
//     super.configureFlutterEngine(flutterEngine)

//     val route = intent?.getStringExtra("route") ?: "/home"
//     flutterEngine.navigationChannel.setInitialRoute(route)

//     MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
//         when (call.method) {
//             "scheduleRestart" -> {
//                 val route = call.argument<String>("route")
//                 scheduleAppRestart(route)
//                 result.success(null)
//             }
//             "minimizeApp" -> {
//                 minimizeApp()
//                 result.success(null)
//             }
//             else -> result.notImplemented()
//         }
//     }
// }
//     private val CHANNEL = "app.channel.restart"

//     override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
//     val route = intent?.getStringExtra("initial_route") ?: "/"
//     flutterEngine.navigationChannel.setInitialRoute(route)
//     super.configureFlutterEngine(flutterEngine)

//     MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
//         when (call.method) {
//             "scheduleRestart" -> {
//                 val route = call.argument<String>("routeName") ?: "/"
//                 scheduleAppRestart(route)
//                 result.success(null)
//             }
//             "minimizeApp" -> {
//                 minimizeApp()
//                 result.success(null)
//             }
//             else -> result.notImplemented()
//         }
//     }
// }
//     private fun minimizeApp() {
//         moveTaskToBack(true)
//     }

//     private fun scheduleAppRestart(route: String) {
//     if (!requestExactAlarmPermission()) return

//     val alarmManager = getSystemService(ALARM_SERVICE) as AlarmManager
//     val intent = Intent(this, MainActivity::class.java).apply {
//         putExtra("initial_route", route)
//         addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP)
//     }

//     val pendingIntent = PendingIntent.getActivity(
//         this,
//         0,
//         intent,
//         PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
//     )

//     alarmManager.setExactAndAllowWhileIdle(
//         AlarmManager.RTC_WAKEUP,
//         System.currentTimeMillis() + 1000,
//         pendingIntent
//     )
// }

//     private fun requestExactAlarmPermission(): Boolean {
//         if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
//             val alarmManager = getSystemService(Context.ALARM_SERVICE) as AlarmManager
//             if (!alarmManager.canScheduleExactAlarms()) {
//                 val intent = Intent(Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM).apply {
//                     data = Uri.parse("package:$packageName")
//                     flags = Intent.FLAG_ACTIVITY_NEW_TASK
//                 }
//                 startActivity(intent)
//                 return false
//             }
//         }
//         return true
//     }
