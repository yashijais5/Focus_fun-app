// package com.adsservice.focusfun
// import android.content.pm.PackageManager
// import android.util.Base64
// import android.graphics.Bitmap
// import java.io.ByteArrayOutputStream
// import android.graphics.drawable.BitmapDrawable
// import android.app.AlarmManager
// import android.content.Context
// import android.content.Intent
// import android.net.VpnService
// import android.net.Uri
// import android.os.Build
// import android.os.Bundle
// import android.provider.Settings
// import androidx.annotation.NonNull
// import io.flutter.embedding.android.FlutterActivity
// import io.flutter.embedding.engine.FlutterEngine
// import io.flutter.plugin.common.MethodChannel
// import com.adsservice.focusfun.vpnControl.MyVpnService
// class MainActivity : FlutterActivity() {
//     private val CHANNEL = "com.adsservice.focusfun"
//     private val OVERLAY_PERMISSION_REQUEST_CODE = 1234
//     private var flutterChannel: MethodChannel? = null
//     private var permissionResult: MethodChannel.Result? = null

//     override fun onCreate(savedInstanceState: Bundle?) {
//         super.onCreate(savedInstanceState)
//     }

//     override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
//         super.configureFlutterEngine(flutterEngine)

//         flutterChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)

//         flutterChannel?.setMethodCallHandler { call, result ->
//             when (call.method) {
//                 "checkAndRequestPermissions" -> {
//                     permissionResult = result
//                     checkAndRequestPermissions()
//                 }
//                   "getInstalledApps" -> getInstalledApps(result)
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
                
//                   "startVPN" -> {
//                     val apps = call.argument<List<String>>("apps") ?: emptyList()
//                     startVpnService(apps)
//                     result.success("VPN started")
//                 }

//                 "stopVPN" -> {
//                     stopVpnService()
//                     result.success("VPN stopped")
//                 }
               
   

//                 else -> result.notImplemented()
//             }
//         }
//     }

//     private fun checkAndRequestPermissions() {
//         val overlayGranted = Settings.canDrawOverlays(this)
//         val alarmGranted = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
//             val alarmManager = getSystemService(Context.ALARM_SERVICE) as AlarmManager
//             alarmManager.canScheduleExactAlarms()
//         } else {
//             true
//         }

//         if (!overlayGranted) {
//             val intent = Intent(
//                 Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
//                 Uri.parse("package:$packageName")
//             )
//             startActivityForResult(intent, OVERLAY_PERMISSION_REQUEST_CODE)
//         }

//         if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S && !alarmGranted) {
//             val intent = Intent(Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM)
//             startActivity(intent)
//         }

//         // Return the combined permission status to Flutter
//         val granted = overlayGranted && alarmGranted
//         permissionResult?.success(granted)
//     }

//     override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
//         super.onActivityResult(requestCode, resultCode, data)

//         if (requestCode == OVERLAY_PERMISSION_REQUEST_CODE) {
//             val granted = Settings.canDrawOverlays(this)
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

//       private fun startVpnService(apps: List<String>) {
//         val intent = VpnService.prepare(this)
//         if (intent != null) {
//             startActivityForResult(intent, 1001)
//         } else {
//             onActivityResult(1001, RESULT_OK, null)
//         }

//         val vpnIntent = Intent(this, MyVpnService::class.java)
//         vpnIntent.putStringArrayListExtra("selectedApps", ArrayList(apps))
//         startService(vpnIntent)
//     }

//     private fun stopVpnService() {
//         val vpnIntent = Intent(this, MyVpnService::class.java)
//         stopService(vpnIntent)
//     }


    
// private fun getInstalledApps(result: MethodChannel.Result) {
//     val pm = context.packageManager
//     val apps = pm.getInstalledApplications(PackageManager.GET_META_DATA)

//     val appList = apps.mapNotNull { app ->
//         try {
//             val icon = pm.getApplicationIcon(app.packageName)
//             val label = pm.getApplicationLabel(app).toString()

//             val iconBitmap = (icon as? BitmapDrawable)?.bitmap
//             val outputStream = ByteArrayOutputStream()
//             iconBitmap?.compress(Bitmap.CompressFormat.PNG, 100, outputStream)
//             val iconBytes = outputStream.toByteArray()
//             val iconBase64 = Base64.encodeToString(iconBytes, Base64.NO_WRAP)

//             mapOf(
//                 "appLabel" to label,
//                 "packageName" to app.packageName,
//                 "icon" to iconBase64
//             )
//         } catch (e: Exception) {
//             null
//         }
//     }

//     result.success(appList)
// }
// }



// package com.adsservice.focusfun

// import android.content.pm.PackageManager
// import android.util.Base64
// import android.graphics.Bitmap
// import java.io.ByteArrayOutputStream
// import android.graphics.drawable.BitmapDrawable
// import android.app.AlarmManager
// import android.content.Context
// import android.content.Intent
// import android.net.VpnService
// import android.net.Uri
// import android.os.Build
// import android.os.Bundle
// import android.provider.Settings
// import androidx.annotation.NonNull
// import io.flutter.embedding.android.FlutterActivity
// import io.flutter.embedding.engine.FlutterEngine
// import io.flutter.plugin.common.MethodChannel
// import com.adsservice.focusfun.vpnControl.MyVpnService

// class MainActivity : FlutterActivity() {
//     private val CHANNEL = "com.adsservice.focusfun"
//     private val OVERLAY_PERMISSION_REQUEST_CODE = 1234
//     private var flutterChannel: MethodChannel? = null
//     private var permissionResult: MethodChannel.Result? = null
//     private var lastSelectedApps: List<String> = emptyList()

//     override fun onCreate(savedInstanceState: Bundle?) {
//         super.onCreate(savedInstanceState)
//     }

//     override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
//         super.configureFlutterEngine(flutterEngine)
//         flutterChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)

//         flutterChannel?.setMethodCallHandler { call, result ->
//             when (call.method) {
//                 "checkAndRequestPermissions" -> {
//                     permissionResult = result
//                     checkAndRequestPermissions()
//                 }

//                 "getInstalledApps" -> getInstalledApps(result)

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

//                 "startVPN" -> {
//                     val apps = call.argument<List<String>>("apps") ?: emptyList()
//                     lastSelectedApps = apps
//                     val intent = VpnService.prepare(this)
//                     if (intent != null) {
//                         startActivityForResult(intent, 1001)
//                     } else {
//                         startRealVpn(lastSelectedApps)
//                     }
//                     result.success("VPN starting")
//                 }

//                 "stopVPN" -> {
//                     stopVpnService()
//                     result.success("VPN stopped")
//                 }

//                 else -> result.notImplemented()
//             }
//         }
//     }

//     private fun checkAndRequestPermissions() {
//         val overlayGranted = Settings.canDrawOverlays(this)
//         val alarmGranted = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
//             val alarmManager = getSystemService(Context.ALARM_SERVICE) as AlarmManager
//             alarmManager.canScheduleExactAlarms()
//         } else {
//             true
//         }

//         if (!overlayGranted) {
//             val intent = Intent(
//                 Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
//                 Uri.parse("package:$packageName")
//             )
//             startActivityForResult(intent, OVERLAY_PERMISSION_REQUEST_CODE)
//         }

//         if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S && !alarmGranted) {
//             val intent = Intent(Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM)
//             startActivity(intent)
//         }

//         val granted = overlayGranted && alarmGranted
//         permissionResult?.success(granted)
//     }

//     override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
//         super.onActivityResult(requestCode, resultCode, data)

//         if (requestCode == OVERLAY_PERMISSION_REQUEST_CODE) {
//             val granted = Settings.canDrawOverlays(this)
//             flutterChannel?.invokeMethod("overlayPermissionResult", granted)
//         }

//         if (requestCode == 1001 && resultCode == RESULT_OK) {
//             startRealVpn(lastSelectedApps)
//         }
//     }

//     private fun startRealVpn(apps: List<String>) {
//         val vpnIntent = Intent(this, MyVpnService::class.java)
//         vpnIntent.putStringArrayListExtra("apps", ArrayList(apps)) // <-- Important
//         startService(vpnIntent)
//     }

//     private fun stopVpnService() {
//         val intent = Intent(applicationContext, MyVpnService::class.java)
//         applicationContext.stopService(intent)
//     }

//     private fun getInstalledApps(result: MethodChannel.Result) {
//         val pm = context.packageManager
//         val apps = pm.getInstalledApplications(PackageManager.GET_META_DATA)

//         val appList = apps.mapNotNull { app ->
//             try {
//                 val icon = pm.getApplicationIcon(app.packageName)
//                 val label = pm.getApplicationLabel(app).toString()

//                 val iconBitmap = (icon as? BitmapDrawable)?.bitmap
//                 val outputStream = ByteArrayOutputStream()
//                 iconBitmap?.compress(Bitmap.CompressFormat.PNG, 100, outputStream)
//                 val iconBytes = outputStream.toByteArray()
//                 val iconBase64 = Base64.encodeToString(iconBytes, Base64.NO_WRAP)

//                 mapOf(
//                     "appLabel" to label,
//                     "packageName" to app.packageName,
//                     "icon" to iconBase64
//                 )
//             } catch (e: Exception) {
//                 null
//             }
//         }

//         result.success(appList)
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




package com.adsservice.focusfun

import android.app.Activity
import android.app.AlarmManager
import android.media.projection.MediaProjectionManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.graphics.Bitmap
import android.graphics.drawable.BitmapDrawable
import android.content.BroadcastReceiver
import android.net.VpnService
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.SystemClock
import android.provider.Settings
import android.util.Base64
import androidx.annotation.NonNull
import com.adsservice.focusfun.vpnControl.MyVpnService
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.ByteArrayOutputStream
import org.json.JSONArray
import org.json.JSONObject
import android.os.Handler
import android.os.Looper
class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.adsservice.focusfun"
    private val OVERLAY_PERMISSION_REQUEST_CODE = 1234
    private val VPN_PREPARE_REQUEST_CODE = 1001
    private val REQUEST_CODE_SCREEN_CAPTURE = 1001
    private val REQUEST_CODE = 1001
    
private var resultPending: MethodChannel.Result? = null
private var savedRoute: String? = null
    private var flutterChannel: MethodChannel? = null
    private var permissionResult: MethodChannel.Result? = null
    private var lastSelectedApps: List<String> = emptyList()
    private var currentGameIndex = 0
   
    private var gameList: JSONArray? = null
    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        flutterChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)

        flutterChannel?.setMethodCallHandler { call, result ->
            when (call.method) {
                "checkAndRequestPermissions" -> {
                    permissionResult = result
                    checkAndRequestPermissions()
                }

                "getInstalledApps" -> getInstalledApps(result)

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

                "clearSavedRoute" -> {
                    clearSavedRoute()
                    result.success(null)
                }
                 "getLaunchIntentExtras" -> {
            val extras = getLaunchIntentExtras()
            result.success(extras)
        }
                "reopenApp" -> {
                    reopenApp()
                    result.success(null)
                }
               
                "minimizeApp" -> {
                    minimizeApp()
                    result.success(null)
                }
                "saveGameSequence" -> {
                    val gameList = call.argument<List<Map<String, Any>>>("games") ?: listOf()
                    val jsonArray = JSONArray()
                    for (g in gameList) {
                        val obj = JSONObject()
                        obj.put("route", g["route"])
                        obj.put("durationMillis", (g["durationMillis"] as Number).toLong())
                        jsonArray.put(obj)
                    }
                    getSharedPreferences("game_prefs", Context.MODE_PRIVATE).edit()
                        .putString("game_sequence", jsonArray.toString())
                        .putInt("current_index", 0)
                        .apply()
                    result.success(null)
                }

                "getCurrentGame" -> {
                    val prefs = getSharedPreferences("game_prefs", Context.MODE_PRIVATE)
                    val gamesJson = prefs.getString("game_sequence", "[]") ?: "[]"
                    val currentIndex = prefs.getInt("current_index", 0)
                    val arr = JSONArray(gamesJson)
                    if (currentIndex < arr.length()) {
                        val g = arr.getJSONObject(currentIndex)
                        val map = mapOf("route" to g.getString("route"), "duration" to g.getLong("durationMillis"))
                        result.success(map)
                    } else {
                        result.success(null)
                    }
                }
                "scheduleGameLoop" -> {
    val games = call.argument<List<String>>("games") ?: emptyList()
    val durations = call.argument<List<Int>>("durations") ?: emptyList()
    val pauseSeconds = call.argument<Int>("pauseSeconds") ?: 5

    scheduleGameLoop(games, durations, pauseSeconds)
    result.success("Game loop scheduled with ${games.size} games")
}

                 "startScreenCapture" -> {
            startScreenCapture(result)
        }
          
                "incrementGameIndex" -> {
                    val prefs = getSharedPreferences("game_prefs", Context.MODE_PRIVATE)
                    val idx = prefs.getInt("current_index", 0)
                    prefs.edit().putInt("current_index", idx + 1).apply()
                    result.success(null)
                }

                "scheduleAppReopen" -> {
                    val delayMillis = when (val v = call.argument<Any>("delayMillis")) {
                        is Int -> v.toLong()
                        is Long -> v
                        is Double -> v.toLong()
                        else -> 0L
                    }
                    scheduleAppReopen(this, delayMillis)
                    result.success(null)
                }
                "startVPN" -> {
            val selectedApps = call.argument<List<String>>("selectedApps") ?: listOf()
            startRealVpn(selectedApps)
            result.success("VPN started with ${selectedApps.size} apps")
        }
                "stopVPN" -> {
                    stopVpnService()
                    result.success("VPN stopped")
                }

                else -> result.notImplemented()
            }
        }
    }
             private fun getLaunchIntentExtras(): Map<String, Any> {
        val launchIntent = intent
        val extras = launchIntent?.extras
        val map = mutableMapOf<String, Any>()

        if (extras != null) {
            for (key in extras.keySet()) {
                val value = extras.get(key)
                if (value != null) {
                    map[key] = value.toString()  // convert all values to string for simplicity
                }
            }
        }
        return map
    }
  
    private fun scheduleAlarmsForGames(games: List<String>, intervalSeconds: Int) {
        val prefs = getSharedPreferences("game_prefs", Context.MODE_PRIVATE)
        prefs.edit()
            .putStringSet("game_loop", games.toSet())
            .putInt("interval_seconds", intervalSeconds)
            .putInt("current_game_index", 0)
            .apply()

        val alarmManager = getSystemService(Context.ALARM_SERVICE) as AlarmManager
        val alarmIntent = PendingIntent.getBroadcast(
            this,
            0,
            Intent(this, ReopenReceiver::class.java),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )

        alarmManager.cancel(alarmIntent)
        val triggerAt = SystemClock.elapsedRealtime() + 1000L // First run in 1 sec
        alarmManager.setExactAndAllowWhileIdle(
            AlarmManager.ELAPSED_REALTIME_WAKEUP,
            triggerAt,
            alarmIntent
        )
    }
private fun startScreenCapture(result: MethodChannel.Result) {
    val mediaProjectionManager = getSystemService(MEDIA_PROJECTION_SERVICE) as MediaProjectionManager
    val permissionIntent = mediaProjectionManager.createScreenCaptureIntent()
    resultPending = result
    startActivityForResult(permissionIntent, REQUEST_CODE_SCREEN_CAPTURE)
}

 
override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        if (requestCode == REQUEST_CODE_SCREEN_CAPTURE) {
            if (resultCode == Activity.RESULT_OK && data != null) {
                // Permission granted
                resultPending?.success(true)
            } else {
                resultPending?.error("PERMISSION_DENIED", "Screen capture permission denied", null)
            }
            resultPending = null
        } else {
            super.onActivityResult(requestCode, resultCode, data)
        }
    }

    //  private fun scheduleGameLoop(games: List<String>?, intervalSeconds: Int) {
    //     val context = this
    //     val alarmManager = getSystemService(Context.ALARM_SERVICE) as AlarmManager

    //     // We send the list of games as an extra to the receiver
    //     val intent = Intent(context, ReopenReceiver::class.java).apply {
    //         putStringArrayListExtra("games", ArrayList(games ?: emptyList()))
    //         putExtra("intervalSeconds", intervalSeconds)
    //     }

    //     val pendingIntent = PendingIntent.getBroadcast(
    //         context,
    //         0,
    //         intent,
    //         PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
    //     )

    //     val triggerTime = System.currentTimeMillis() + (intervalSeconds * 1000L)
    //     alarmManager.setExactAndAllowWhileIdle(
    //         AlarmManager.RTC_WAKEUP,
    //         triggerTime,
    //         pendingIntent
    //     )
    // }
  
//    private fun scheduleGameLoop(games: List<String>?, durations: List<Int>?, pauseSeconds: Int) {
//     val context = this
//     val prefs = context.getSharedPreferences("game_prefs", Context.MODE_PRIVATE)

//     // Save games, their durations, and pause duration
//     prefs.edit()
//         .putStringSet("game_loop", games?.toSet() ?: emptySet())
//         .putString("durations", durations?.joinToString(",") ?: "") // store durations as comma-separated
//         .putInt("pause_seconds", pauseSeconds)
//         .putInt("current_game_index", 0) // start first game
//         .apply()

//     // Schedule first game immediately
//     val firstIntent = Intent(context, ReopenReceiver::class.java)
//     val pendingIntent = PendingIntent.getBroadcast(
//         context,
//         0,
//         firstIntent,
//         PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
//     )

//     val alarmManager = getSystemService(Context.ALARM_SERVICE) as AlarmManager
//     val triggerTime = SystemClock.elapsedRealtime() + 1000L // 1 second delay
//     alarmManager.setExactAndAllowWhileIdle(
//         AlarmManager.ELAPSED_REALTIME_WAKEUP,
//         triggerTime,
//         pendingIntent
//     )
// }

private fun scheduleGameLoop(games: List<String>, durations: List<Int>, pauseSeconds: Int) {
    val prefs = getSharedPreferences("game_prefs", Context.MODE_PRIVATE)
    prefs.edit()
        .putString("game_list", games.joinToString(","))
        .putString("durations", durations.joinToString(","))
        .putInt("pause_seconds", pauseSeconds)
        .putInt("current_game_index", 0)
        .apply()

    // Schedule first trigger after pauseSeconds
    val alarmManager = getSystemService(Context.ALARM_SERVICE) as AlarmManager
    val alarmIntent = PendingIntent.getBroadcast(
        this,
        0,
        Intent(this, ReopenReceiver::class.java),
        PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
    )
    val triggerAt = SystemClock.elapsedRealtime() + pauseSeconds * 1000L
    alarmManager.setExactAndAllowWhileIdle(
        AlarmManager.ELAPSED_REALTIME_WAKEUP,
        triggerAt,
        alarmIntent
    )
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

        val granted = overlayGranted && alarmGranted
        permissionResult?.success(granted)
    }

   
//    override fun onCreate(savedInstanceState: Bundle?) {
//     super.onCreate(savedInstanceState)

//     val route = intent.getStringExtra("route")
//     val duration = intent.getIntExtra("duration", -1)

//     if (!route.isNullOrEmpty()) {
//         openGameRoute(route)

//         if (duration > 0) {
//             Handler(Looper.getMainLooper()).postDelayed({
//                 moveTaskToBack(true) // minimize after game duration
//             }, duration * 1000L)
//         }
//         return
//     }

//    // Only if no route passed
// }

// private fun openGameRoute(route: String) {
//     val targetIntent = Intent(this, MainActivity::class.java).apply {
//         putExtra("flutter_route", route) // Flutter can read this
//         flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TASK
//     }
//     startActivity(targetIntent)
// }

  

    private fun startRealVpn(apps: List<String>) {
        val vpnIntent = Intent(this, MyVpnService::class.java)
        vpnIntent.putStringArrayListExtra("selectedApps", ArrayList(apps)) // ✅ use "selectedApps"
        startService(vpnIntent)
    }

    private fun stopVpnService() {
        val intent = Intent(applicationContext, MyVpnService::class.java)
        applicationContext.stopService(intent)
    }

    private fun getInstalledApps(result: MethodChannel.Result) {
        val pm = packageManager
        val apps = pm.getInstalledApplications(PackageManager.GET_META_DATA)

        val appList = apps.mapNotNull { app ->
            try {
                val icon = pm.getApplicationIcon(app.packageName)
                val label = pm.getApplicationLabel(app).toString()

                val iconBitmap = (icon as? BitmapDrawable)?.bitmap
                val outputStream = ByteArrayOutputStream()
                iconBitmap?.compress(Bitmap.CompressFormat.PNG, 100, outputStream)
                val iconBytes = outputStream.toByteArray()
                val iconBase64 = Base64.encodeToString(iconBytes, Base64.NO_WRAP)

                mapOf(
                    "appLabel" to label,
                    "packageName" to app.packageName,
                    "icon" to iconBase64
                )
            } catch (e: Exception) {
                null
            }
        }

        result.success(appList)
    }
    
    override fun onResume() {
        super.onResume()
        // When app regains foreground from ReopenReceiver, check queued game and notify Flutter
        try {
            val prefs = getSharedPreferences("game_prefs", Context.MODE_PRIVATE)
            val gamesJson = prefs.getString("game_sequence", "[]") ?: "[]"
            val currentIndex = prefs.getInt("current_index", 0)
            val arr = JSONArray(gamesJson)
            if (currentIndex < arr.length()) {
                val g = arr.getJSONObject(currentIndex)
                // call Flutter to launch the specific route and duration
                flutterChannel?.invokeMethod("launchGameRoute", mapOf(
                    "route" to g.getString("route"),
                    "duration" to g.getLong("durationMillis")
                ))
            } else {
                // sequence finished -> clear prefs (optional)
                prefs.edit().remove("game_sequence").remove("current_index").apply()
            }
        } catch (e: Exception) {
            // ignore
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

     private fun scheduleAppReopen(context: Context, delayMillis: Long) {
        val intent = Intent(context, ReopenReceiver::class.java)
        val pendingIntent = PendingIntent.getBroadcast(
            context,
            0,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )

        val alarmManager = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        val triggerAtMillis = SystemClock.elapsedRealtime() + delayMillis

        alarmManager.setExactAndAllowWhileIdle(
            AlarmManager.ELAPSED_REALTIME_WAKEUP,
            triggerAtMillis,
            pendingIntent
        )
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
