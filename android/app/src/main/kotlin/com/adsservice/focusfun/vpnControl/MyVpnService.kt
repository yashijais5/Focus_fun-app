// // android/app/src/main/java/.../MyVpnService.kt

// package com.adsservice.focusfun.vpnControl

// import android.app.PendingIntent
// import android.content.Intent
// import android.net.VpnService
// import android.os.ParcelFileDescriptor
// import java.io.FileInputStream
// import java.io.FileOutputStream
// import java.net.InetSocketAddress
// import java.nio.ByteBuffer
// import java.util.concurrent.Executors

// class MyVpnService : VpnService() {

//     private var vpnInterface: ParcelFileDescriptor? = null
//     private val executor = Executors.newSingleThreadExecutor()

//     override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
//         val selectedApps = intent?.getStringArrayListExtra("selectedApps") ?: arrayListOf()
//         startVpn(selectedApps)
//         return START_STICKY
//     }

//    override fun onDestroy() {
//     super.onDestroy()
//     try {
//         vpnInterface?.close()
//         vpnInterface = null
//     } catch (e: Exception) {
//         e.printStackTrace()
//     }
//     executor.shutdownNow()
// }

//     private fun startVpn(selectedApps: List<String>) {
//         val builder = Builder()
//         builder.setSession("KidSafeVPN")
//             .addAddress("10.0.0.2", 24)
//             .addDnsServer("8.8.8.8")
//             .addRoute("0.0.0.0", 0) // route all traffic

//         // Allow your app traffic
//         builder.allowBypass()
//         builder.setBlocking(true)

//         vpnInterface = builder.establish()

//     executor.execute {
//     try {
//         vpnInterface?.fileDescriptor?.let { fd ->
//             val input = FileInputStream(fd)
//             val output = FileOutputStream(fd)
//             val packet = ByteBuffer.allocate(32767)

//             while (!Thread.currentThread().isInterrupted) {
//                 packet.clear()
//                 val length = input.read(packet.array())
//                 if (length > 0) {
//                     simulateDelayIfApp(packet, selectedApps)
//                     output.write(packet.array(), 0, length)
//                 }
//             }
//         }
//     } catch (e: Exception) {
//         e.printStackTrace()
//     }
// }


//         // executor.execute {
//         //     vpnInterface?.fileDescriptor?.let { fd ->
//         //         val input = FileInputStream(fd)
//         //         val output = FileOutputStream(fd)
//         //         val packet = ByteBuffer.allocate(32767)

//         //         while (!Thread.interrupted()) {
//         //             packet.clear()
//         //             val length = input.read(packet.array())
//         //             if (length > 0) {
//         //                 // Simulate throttling for known app traffic
//         //                 simulateDelayIfApp(packet, selectedApps)
//         //                 output.write(packet.array(), 0, length)
//         //             }
//         //         }
//         //     }
//         // }
//     }

//     private fun simulateDelayIfApp(packet: ByteBuffer, selectedApps: List<String>) {
       
//         try {
//             val packetBytes = packet.array()
//             val ipHeader = packetBytes.copyOfRange(0, 20)
//             val destPort = ((packetBytes[22].toInt() and 0xFF) shl 8) or (packetBytes[23].toInt() and 0xFF)

//             // Example: delay traffic to YouTube (port 443 or 80)
//             if (destPort == 443 || destPort == 80) {
//                 Thread.sleep(1500) // Throttle by sleeping
//             }
//         } catch (e: Exception) {
//             e.printStackTrace()
//         }
//     }
// }


// package com.adsservice.focusfun.vpnControl

// import android.content.Intent
// import android.net.VpnService
// import android.os.ParcelFileDescriptor
// import java.io.FileInputStream
// import java.io.FileOutputStream
// import java.nio.ByteBuffer
// import java.util.concurrent.Executors
// import java.util.concurrent.Future

// class MyVpnService : VpnService() {

//     private var vpnInterface: ParcelFileDescriptor? = null
//     private val executor = Executors.newSingleThreadExecutor()
//     private var vpnFuture: Future<*>? = null
//     private var isRunning = false

//     override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
//         val selectedApps = intent?.getStringArrayListExtra("selectedApps") ?: arrayListOf()
//         startVpn(selectedApps)
//         return START_STICKY
//     }

//     override fun onDestroy() {
//         super.onDestroy()
//         isRunning = false

//         try {
//             vpnFuture?.cancel(true) // Cancel the running task
//             vpnInterface?.close()
//             vpnInterface = null
//         } catch (e: Exception) {
//             e.printStackTrace()
//         }

//         executor.shutdownNow()
//     }

//     private fun startVpn(selectedApps: List<String>) {
//         if (vpnInterface != null) return // prevent duplicate VPN start

//         val builder = Builder()
//         builder.setSession("KidSafeVPN")
//             .addAddress("10.0.0.2", 24)
//             .addDnsServer("8.8.8.8")
//             .addRoute("0.0.0.0", 0) // route all traffic
//             .allowBypass()
//             .setBlocking(true)

//         vpnInterface = builder.establish()
//         isRunning = true

//         vpnFuture = executor.submit {
//             try {
//                 vpnInterface?.fileDescriptor?.let { fd ->
//                     val input = FileInputStream(fd)
//                     val output = FileOutputStream(fd)
//                     val packet = ByteBuffer.allocate(32767)

//                     while (isRunning && !Thread.currentThread().isInterrupted) {
//                         packet.clear()
//                         val length = input.read(packet.array())
//                         if (length > 0) {
//                             simulateDelayIfApp(packet, selectedApps)
//                             output.write(packet.array(), 0, length)
//                         }
//                     }
//                 }
//             } catch (e: Exception) {
//                 // Usually thrown when VPN is stopped or thread is interrupted
//                 e.printStackTrace()
//             }
//         }
//     }

//     private fun simulateDelayIfApp(packet: ByteBuffer, selectedApps: List<String>) {
//         try {
//             val packetBytes = packet.array()
//             val destPort = ((packetBytes[22].toInt() and 0xFF) shl 8) or (packetBytes[23].toInt() and 0xFF)

//             // Delay traffic to common web ports
//             if (destPort == 443 || destPort == 80) {
//                 Thread.sleep(1500)
//             }
//         } catch (e: Exception) {
//             e.printStackTrace()
//         }
//     }
// }


// package com.adsservice.focusfun.vpnControl

// import android.app.PendingIntent
// import android.content.Intent
// import android.net.VpnService
// import android.os.ParcelFileDescriptor
// import android.util.Log
// import java.io.FileInputStream
// import java.io.FileOutputStream
// import java.nio.ByteBuffer
// import java.util.concurrent.Executors
// import java.util.concurrent.Future

// class MyVpnService : VpnService() {

//     private var vpnInterface: ParcelFileDescriptor? = null
//     private val executor = Executors.newSingleThreadExecutor()
//     private var vpnFuture: Future<*>? = null
//     private var isRunning = false

//     override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
//         val selectedApps = intent?.getStringArrayListExtra("selectedApps") ?: arrayListOf()
//         Log.d("MyVpnService", "Selected apps: $selectedApps")
//         startVpn(selectedApps)
//         return START_STICKY
//     }

//     override fun onDestroy() {
//         super.onDestroy()
//         isRunning = false
//         try {
//             vpnFuture?.cancel(true)
//             vpnInterface?.close()
//             vpnInterface = null
//         } catch (e: Exception) {
//             e.printStackTrace()
//         }
//         executor.shutdownNow()
//     }

//     private fun startVpn(selectedApps: List<String>) {
//         if (vpnInterface != null) return  // prevent duplicate

//         val builder = Builder()
//         builder.setSession("KidSafeVPN")
//             .addAddress("10.0.0.2", 24)
//             .addDnsServer("8.8.8.8")
//             .addRoute("0.0.0.0", 0) // Route all traffic through VPN
//             .allowBypass()
//             .setBlocking(true)

//         // Block all apps by default, then allow only selected
//         if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.LOLLIPOP) {
//             builder.allowBypass()
//             builder.setBlocking(true)

//             try {
//                 val pm = packageManager
//                 val installed = pm.getInstalledApplications(0)

//                 for (app in installed) {
//                     if (!selectedApps.contains(app.packageName)) {
//                         builder.addDisallowedApplication(app.packageName)
//                     }
//                 }
//             } catch (e: Exception) {
//                 e.printStackTrace()
//             }
//         }

//         vpnInterface = builder.establish()
//         isRunning = true

//         vpnFuture = executor.submit {
//             try {
//                 vpnInterface?.fileDescriptor?.let { fd ->
//                     val input = FileInputStream(fd)
//                     val output = FileOutputStream(fd)
//                     val packet = ByteBuffer.allocate(32767)

//                     while (isRunning && !Thread.currentThread().isInterrupted) {
//                         packet.clear()
//                         val length = input.read(packet.array())
//                         if (length > 0) {
//                             simulateDelay(packet, selectedApps)
//                             output.write(packet.array(), 0, length)
//                         }
//                     }
//                 }
//             } catch (e: Exception) {
//                 e.printStackTrace()
//             }
//         }
//     }

//     // Optional: delay packets to simulate slow-down for selected apps
//     private fun simulateDelay(packet: ByteBuffer, selectedApps: List<String>) {
//         try {
//             val packetBytes = packet.array()
//             val destPort = ((packetBytes[22].toInt() and 0xFF) shl 8) or (packetBytes[23].toInt() and 0xFF)

//             if (destPort == 443 || destPort == 80) {
//                 Thread.sleep(1500) // Simulate slowdown (optional)
//             }
//         } catch (e: Exception) {
//             e.printStackTrace()
//         }
//     }
// }


// package com.adsservice.focusfun.vpnControl

// import android.app.PendingIntent
// import android.content.Context
// import android.content.Intent
// import android.net.VpnService
// import android.os.ParcelFileDescriptor
// import android.util.Log
// import java.io.FileInputStream
// import java.io.FileOutputStream
// import java.nio.ByteBuffer
// import java.util.concurrent.Executors
// import java.util.concurrent.Future

// class MyVpnService : VpnService() {

//     private var vpnInterface: ParcelFileDescriptor? = null
//     private val executor = Executors.newSingleThreadExecutor()
//     private var vpnFuture: Future<*>? = null
//     private var isRunning = false

//     override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
//         val selectedApps = intent?.getStringArrayListExtra("apps") ?: arrayListOf()
//         Log.d("MyVpnService", "Selected apps: $selectedApps")
//         startVpn(selectedApps)

//         // Save VPN running status
//         getSharedPreferences("vpn_state", Context.MODE_PRIVATE)
//             .edit()
//             .putBoolean("vpn_running", true)
//             .apply()

//         return START_STICKY
//     }

//     override fun onDestroy() {
//         super.onDestroy()
//         isRunning = false

//         try {
//             vpnFuture?.cancel(true)
//             vpnInterface?.close()
//             vpnInterface = null
//         } catch (e: Exception) {
//             e.printStackTrace()
//         }

//         executor.shutdownNow()

//         // Save VPN stopped status
//         getSharedPreferences("vpn_state", Context.MODE_PRIVATE)
//             .edit()
//             .putBoolean("vpn_running", false)
//             .apply()
//     }

//     private fun startVpn(selectedApps: List<String>) {
//         if (vpnInterface != null) return  // prevent duplicate VPN creation

//         val builder = Builder()
//         builder.setSession("KidSafeVPN")
//             .addAddress("10.0.0.2", 24)
//             .addDnsServer("8.8.8.8")
//             .addRoute("0.0.0.0", 0) // route all traffic
//             .allowBypass()
//             .setBlocking(true)

//         // Block all apps by default, allow only selected apps
//         if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.LOLLIPOP) {
//             try {
//                 val pm = packageManager
//                 val installedApps = pm.getInstalledApplications(0)
//                 for (app in installedApps) {
//                     if (!selectedApps.contains(app.packageName)) {
//                         builder.addDisallowedApplication(app.packageName)
//                     }
//                 }
//             } catch (e: Exception) {
//                 e.printStackTrace()
//             }
//         }

//         vpnInterface = builder.establish()
//         isRunning = true

//         vpnFuture = executor.submit {
//             try {
//                 vpnInterface?.fileDescriptor?.let { fd ->
//                     val input = FileInputStream(fd)
//                     val output = FileOutputStream(fd)
//                     val packet = ByteBuffer.allocate(32767)

//                     while (isRunning && !Thread.currentThread().isInterrupted) {
//                         packet.clear()
//                         val length = input.read(packet.array())
//                         if (length > 0) {
//                             simulateDelay(packet, selectedApps)
//                             output.write(packet.array(), 0, length)
//                         }
//                     }
//                 }
//             } catch (e: Exception) {
//                 e.printStackTrace()
//             }
//         }
//     }

//     // Optional slowdown simulation (not per-app yet)
//     private fun simulateDelay(packet: ByteBuffer, selectedApps: List<String>) {
//         try {
//             val packetBytes = packet.array()
//             val destPort = ((packetBytes[22].toInt() and 0xFF) shl 8) or (packetBytes[23].toInt() and 0xFF)

//             if (destPort == 443 || destPort == 80) {
//                 Thread.sleep(1500)
//             }
//         } catch (e: Exception) {
//             e.printStackTrace()
//         }
//     }
// }


package com.adsservice.focusfun.vpnControl

import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.net.VpnService
import android.os.ParcelFileDescriptor
import android.util.Log
import java.io.FileInputStream
import java.io.FileOutputStream
import java.nio.ByteBuffer
import java.util.concurrent.Executors
import java.util.concurrent.Future

class MyVpnService : VpnService() {

    private var vpnInterface: ParcelFileDescriptor? = null
    private val executor = Executors.newSingleThreadExecutor()
    private var vpnFuture: Future<*>? = null
    private var isRunning = false

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        val selectedApps = intent?.getStringArrayListExtra("selectedApps") ?: arrayListOf()
        Log.d("MyVpnService", "Selected apps: $selectedApps")

        // If nothing selected, stop the tunnel (ensures NOT global)
        if (selectedApps.isEmpty()) {
            stopTunnel()
            saveVpnState(false)
            stopSelf()
            return START_NOT_STICKY
        }

        // Rebuild tunnel with the latest selection
        restartVpn(selectedApps)
        saveVpnState(true)
        return START_STICKY
    }

    override fun onDestroy() {
        super.onDestroy()
        stopTunnel()
        saveVpnState(false)
    }

    private fun restartVpn(selectedApps: List<String>) {
        stopTunnel()
        startVpn(selectedApps)
    }

    private fun stopTunnel() {
        isRunning = false
        try {
            vpnFuture?.cancel(true)
            vpnFuture = null
        } catch (_: Exception) { }
        try {
            vpnInterface?.close()
        } catch (_: Exception) { }
        vpnInterface = null
    }

    private fun startVpn(selectedApps: List<String>) {
        // Build a tunnel that ONLY routes traffic from selected apps.
        val builder = Builder()
            .setSession("KidSafeVPN")
            .addAddress("10.0.0.2", 24)    // dummy TUN address
            .addDnsServer("8.8.8.8")
            .addRoute("0.0.0.0", 0)        // default route through VPN
            .setBlocking(true)

        // ✅ DO NOT make it global. Explicitly allow ONLY the selected packages.
        // This is the key to ensure non-selected apps do NOT go through the VPN.
        if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.LOLLIPOP) {
            for (pkg in selectedApps) {
                try {
                    builder.addAllowedApplication(pkg)
                } catch (e: PackageManager.NameNotFoundException) {
                    Log.w("MyVpnService", "Package not found for allow: $pkg")
                }
            }
        }

        vpnInterface = builder.establish() ?: run {
            Log.e("MyVpnService", "Failed to establish VPN interface")
            return
        }

        isRunning = true

        // Simple I/O loop (keeps the tunnel alive; you can add shaping here if desired)
        vpnFuture = executor.submit {
            try {
                vpnInterface?.fileDescriptor?.let { fd ->
                    val input = FileInputStream(fd)
                    val output = FileOutputStream(fd)
                    val packet = ByteBuffer.allocate(32767)

                    while (isRunning && !Thread.currentThread().isInterrupted) {
                        packet.clear()
                        val length = input.read(packet.array())
                        if (length > 0) {
                            // Optional shaping/throttling can be done here if needed
                            output.write(packet.array(), 0, length)
                        }
                    }
                }
            } catch (e: Exception) {
                Log.w("MyVpnService", "Tunnel loop ended: ${e.message}")
            }
        }
    }

    private fun saveVpnState(running: Boolean) {
        getSharedPreferences("vpn_state", Context.MODE_PRIVATE)
            .edit()
            .putBoolean("vpn_running", running)
            .apply()
    }
}
