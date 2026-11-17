package com.tusur.fdo
import androidx.annotation.NonNull
import android.os.Environment;
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity() {
    private val CHANNEL = "com.down/down"

    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler {
            call, result ->
            if (call.method.equals("getPathDonwload")) {
                result.success(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS).getAbsolutePath())
            }
            if (call.method.equals("getPathDocument")){
                result.success(Environment.getExternalStoragePublicDirectory
                (Environment.DIRECTORY_DOCUMENTS).getAbsolutePath())
            }
            if (call.method.equals("DIRECTORY_PICTURES")){
                result.success(Environment.getExternalStoragePublicDirectory
                (Environment.DIRECTORY_DOCUMENTS).getAbsolutePath())
            }
        }


    }


}