########## WebRTC (JNI + reflection) ##########
-keep class org.webrtc.** { *; }
-dontwarn org.webrtc.**

########## Flutter WebRTC plugin ##########
-keep class com.cloudwebrtc.webrtc.** { *; }

########## Firebase (reflection-heavy) ##########
-keep class com.google.firebase.** { *; }
-keep class com.google.android.gms.** { *; }
-dontwarn com.google.firebase.**
-dontwarn com.google.android.gms.**

########## Screen share plugin ##########
-keep class **.screen_share_plugin.** { *; }
-keep class **.screenshare.** { *; }

########## Your custom Screen Share service/receiver ##########
-keep class com.example.flutter_application_11.ScreenShareService { *; }
-keep class com.example.flutter_application_11.ScreenShareReceiver { *; }

########## Flutter / Dart auto-generated classes ##########
-keep class io.flutter.plugins.** { *; }
-dontwarn io.flutter.embedding.**

########## General JNI (safety for reflection / native libs) ##########
-keepclassmembers class * {
    native <methods>;
}
-keepclassmembers class ** {
    @android.webkit.JavascriptInterface <methods>;
}