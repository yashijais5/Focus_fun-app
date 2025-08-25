package com.adsservice.focusfun

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.os.SystemClock



class ReopenReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent?) {
        val prefs = context.getSharedPreferences("game_prefs", Context.MODE_PRIVATE)
        val games = prefs.getString("game_list", "")!!.split(",").filter { it.isNotEmpty() }
        val durations = prefs.getString("durations", "")!!.split(",").map { it.toInt() }
        val pauseSeconds = prefs.getInt("pause_seconds", 5)
        var index = prefs.getInt("current_game_index", 0)

        if (index >= games.size) {
            prefs.edit().clear().apply()
            return // all games finished
        }

        val route = games[index]
        val gameDuration = durations.getOrNull(index) ?: 30

        // Launch MainActivity with route + duration
        val launchIntent = Intent(context, MainActivity::class.java).apply {
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP
            putExtra("route", route)
            putExtra("duration", gameDuration)
        }
        context.startActivity(launchIntent)

        // Prepare next
        index++
        prefs.edit().putInt("current_game_index", index).apply()

        if (index < games.size) {
            val alarmManager = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
            val alarmIntent = PendingIntent.getBroadcast(
                context,
                0,
                Intent(context, ReopenReceiver::class.java),
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
            val triggerAt = SystemClock.elapsedRealtime() + (gameDuration + pauseSeconds) * 1000L
            alarmManager.setExactAndAllowWhileIdle(
                AlarmManager.ELAPSED_REALTIME_WAKEUP,
                triggerAt,
                alarmIntent
            )
        }
    }
}





