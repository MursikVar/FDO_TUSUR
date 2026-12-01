import 'dart:developer';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_widgets/project_appbar.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';

class WebViewScreen extends StatelessWidget {
  final String title;
  final String url;
  final bool isQR;

  const WebViewScreen({
    super.key,
    required this.title,
    required this.url,
    required this.isQR,
  });

  @override
  Widget build(BuildContext context) {
    log(url.toString(), name: " TOTOTOTOT");
    return Scaffold(
      appBar: ProjectAppbar(
        title: title,
        isLeading: true,
      ),
      body: InAppWebView(
        onLoadStart: (controller, url) async {},
        onLoadStop: (controller, url) async {},
        // 1. initialOptions заменен на initialSettings
        initialSettings: InAppWebViewSettings(
          javaScriptCanOpenWindowsAutomatically: true,
          javaScriptEnabled: true,
          useHybridComposition: true,
        ),
        // 2. URLRequest теперь требует WebUri, а не Uri
        initialUrlRequest: URLRequest(url: WebUri(url)),
        
        // 3. androidOnPermissionRequest заменен на onPermissionRequest
        onPermissionRequest: (controller, request) async {
          return PermissionResponse(
            resources: request.resources,
            action: PermissionResponseAction.GRANT, // 4. PermissionRequestResponseAction -> PermissionResponseAction
          );
        },
        
        // 5. onDownloadStart заменен на onDownloadStartRequest
        onDownloadStartRequest: (controller, downloadStartRequest) async {
          late PermissionStatus status;
          
          if (Platform.isAndroid) {
            final androidInfo = await DeviceInfoPlugin().androidInfo;
            // Заменяем EticonDownloader.is29SDKorHight
            if (androidInfo.version.sdkInt < 29) {
              status = await Permission.storage.request();
            } else {
              status = PermissionStatus.granted;
            }
          } else {
            status = PermissionStatus.granted;
          }

          final String root = await _localPath();
          log(status.toString(), name: "PERMISSION");
          
          if (status.isGranted || status.isLimited) {
            log(downloadStartRequest.url.toString(), name: "URL");
            
            bool load = false;
            String fileName;
            if (isQR) {
              fileName = "tusur_qr_${DateTime.now().millisecondsSinceEpoch}.png";
            } else {
              fileName = "tusur_kvitancia_${DateTime.now().millisecondsSinceEpoch}.pdf";
            }
            
            load = await defaultDownloadFileToRoot(
              root: root,
              url: downloadStartRequest.url.toString(),
              fileName: fileName,
            );

            if (load) {
              Get.rawSnackbar(
                onTap: (a) async {
                  OpenFile.open('$root/$fileName');
                },
                mainButton: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: ProjectText(
                    text: 'ОТКРЫТЬ',
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
                messageText:  ProjectText(
                  text: "Файл сохранен",
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: ProjectColors.background,
                ),
                borderRadius: 15,
                barBlur: 7,
                duration: Duration(seconds: 8),
                backgroundColor: Colors.grey.withValues(alpha: 0.8), // Заменили withOpacity
                snackPosition: SnackPosition.TOP,
                margin: EdgeInsets.all(10),
              );
            }
          }
        },
      ),
    );
  }

  Future<bool> defaultDownloadFileToRoot({
    required String url,
    required String root,
    required String fileName,
  }) async {
    try {
      // 6. Заменяем EticonDownloader на нативный Dio
      await Dio().download(url, '$root/$fileName');
      return true;
    } catch (e) {
      log(e.toString(), name: "DOWNLOAD_ERROR");
      Get.rawSnackbar(
        messageText: ProjectText(
          text: "Ошибка загрузки",
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: ProjectColors.background,
        ),
        borderRadius: 15,
        barBlur: 7,
        duration: Duration(seconds: 3),
        backgroundColor: Colors.grey.withValues(alpha: 0.8), // Заменили withOpacity
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(10),
      );
      return false;
    }
  }

  static Future<String> _localPath() async {
    if (Platform.isAndroid) {
      // Убрали лишний const перед const platformMethodChannel
      const platformMethodChannel = MethodChannel('com.down/down');
      String channelPath = await platformMethodChannel.invokeMethod('getPathDonwload');
      return channelPath;
    } else {
      final path = await getApplicationDocumentsDirectory();
      return path.path;
    }
  }
}