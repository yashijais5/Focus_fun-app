package com.adsservice.focusfun  // Your package name here

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent

class AlarmReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context?, intent: Intent?) {
        if (context == null || intent == null) return

        val games = intent.getStringArrayListExtra("games") ?: arrayListOf()
        val intervalSeconds = intent.getIntExtra("intervalSeconds", 60)
        val currentIndex = intent.getIntExtra("currentIndex", 0)

        if (games.isEmpty()) return

        // Launch FlutterActivity with the current game route and duration
        val launchIntent = context.packageManager.getLaunchIntentForPackage(context.packageName)?.apply {
            addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            putExtra("launch_game_route", games[currentIndex])
            putExtra("launch_game_duration", intervalSeconds)
        }
        context.startActivity(launchIntent)

        // Schedule next alarm for next game in list
        val nextIndex = (currentIndex + 1) % games.size

        val nextIntent = Intent(context, AlarmReceiver::class.java).apply {
            putStringArrayListExtra("games", games)
            putExtra("intervalSeconds", intervalSeconds)
            putExtra("currentIndex", nextIndex)
        }
        val pendingIntent = PendingIntent.getBroadcast(context, 0, nextIntent, PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_MUTABLE)

        val alarmManager = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        val triggerAtMillis = System.currentTimeMillis() + intervalSeconds.toLong() * 1000L
        alarmManager.setExactAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, triggerAtMillis, pendingIntent)
    }
}
