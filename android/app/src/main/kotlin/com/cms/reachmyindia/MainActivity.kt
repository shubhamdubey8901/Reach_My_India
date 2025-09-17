package com.cms.reachmyindia

import android.annotation.TargetApi
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.os.Build
import android.os.Bundle
import android.telephony.SmsMessage
import android.util.Log
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.util.regex.Pattern
import androidx.appcompat.app.AppCompatDelegate
import androidx.core.os.LocaleListCompat
import java.util.Locale

class MainActivity: FlutterActivity() {
/*    private val CHANNEL = "otp"

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        val defaultLocale = LocaleListCompat.create(Locale.getDefault())
        AppCompatDelegate.setApplicationLocales(defaultLocale)


        // Register the SMS receiver
        val filter = IntentFilter("android.provider.Telephony.SMS_RECEIVED")
        registerReceiver(smsReceiver, filter)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        flutterEngine.dartExecutor.binaryMessenger?.let { messenger ->
            MethodChannel(messenger, CHANNEL).setMethodCallHandler { call, result ->
                if (call.method == "otp") {
                    val otp = call.argument<String>("otp")
                    handleOTP(otp)
                    result.success("OTP received: $otp")
                } else {
                    result.notImplemented()
                }
            }
        }
    }

    private fun handleOTP(otp: String?) {
        // Implement your OTP handling logic here
        if (otp != null) {
            // For example, you can display it in a TextView or send it to your server
            println("Received OTP: $otp")
        }
    }

    private val smsReceiver = object : BroadcastReceiver() {
        @TargetApi(Build.VERSION_CODES.DONUT)
        override fun onReceive(context: Context, intent: Intent) {
            val bundle = intent.extras
            try {
                if (bundle != null) {
                    val pdusObj = bundle.get("pdus") as Array<Any>
                    for (i in pdusObj.indices) {
                        val currentMessage = SmsMessage.createFromPdu(pdusObj[i] as ByteArray)
                        val phoneNumber = currentMessage.displayOriginatingAddress
                        val message = currentMessage.displayMessageBody

                        Log.i("SmsReceiver", "senderNum: $phoneNumber; message: $message")

                        // Extract OTP using regex
                        val otp = extractOTP(message)
                        if (otp != null) {
                            Log.i("SmsReceiver", "Extracted OTP: $otp")
                            flutterEngine?.dartExecutor?.binaryMessenger?.let { messenger ->
                                MethodChannel(messenger, CHANNEL).invokeMethod("otp", otp)
                            }
                        } else {
                            Log.i("SmsReceiver", "OTP not found in message")
                        }
                    }
                }
            } catch (e: Exception) {
                Log.e("SmsReceiver", "Exception: " + e.message)
            }
        }

        private fun extractOTP(message: String): String? {
            val pattern = Pattern.compile("\\b\\d{6}\\b") // Adjust the regex pattern as needed
            val matcher = pattern.matcher(message)
            return if (matcher.find()) {
                matcher.group(0)
            } else {
                null
            }
        }
    }

    override fun onDestroy() {
        super.onDestroy()
        // Unregister the SMS receiver
        unregisterReceiver(smsReceiver)
    }*/
}


