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
        val games = prefs.getStringSet("game_loop", emptySet())!!.toList()
        var index = prefs.getInt("current_game_index", 0)
        val interval = prefs.getInt("interval_seconds", 30)


        if (index >= games.size) {
    // No more games — stop the loop here, don't reschedule
    return
        }
        if (games.isNotEmpty()) {
            val route = games[index]

            // Launch Flutter app with the route
            val launchIntent = Intent(context, MainActivity::class.java).apply {
                flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP
                putExtra("route", route)
            }
            context.startActivity(launchIntent)

            // Prepare for next game
            index += 1
            prefs.edit().putInt("current_game_index", index).apply()

            // Schedule the next reopen
           if (index < games.size) {
                val alarmIntent = PendingIntent.getBroadcast(
                    context,
                    0,
                    Intent(context, ReopenReceiver::class.java),
                    PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
                )
                val alarmManager = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
                val triggerAt = SystemClock.elapsedRealtime() + (interval * 1000L)
                alarmManager.setExactAndAllowWhileIdle(
                    AlarmManager.ELAPSED_REALTIME_WAKEUP,
                    triggerAt,
                    alarmIntent
                )
            }
        }
    }
}

