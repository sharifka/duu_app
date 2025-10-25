// ignore_for_file: unnecessary_null_comparison, prefer_const_constructors
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../providers/connectivity.dart';
import '../screens/no_internet.dart';

//  android:usesCleartextTraffic="true"
WebViewController controller =
    WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Update loading bar.
          },
          onPageStarted: (String url) {},
          onPageFinished: (String url) {},
          onWebResourceError: (WebResourceError error) {
            // This is where you handle the error and log it.
            print(
              'Error: ${error.errorCode}, Description: ${error.description}',
            );
          },
          // onNavigationRequest: (NavigationRequest request) {
          //   if (request.url.startsWith('https://www.youtube.com/')) {
          //     return NavigationDecision.prevent;
          //   }
          //   return NavigationDecision.navigate;
          // },
        ),
      )
      ..loadRequest(Uri.parse('https://duusystem.syddb.com/Duu_app/login.php'));
Widget customWebview() {
  return Consumer<ConnectivityPorvider>(
    builder: (context, val, _) {
      if (val.isOnline != null) {
        return val.isOnline
            ? WebViewWidget(controller: controller)
            // WebView(
            //     initialUrl: 'http://ishusystem.com/ishu_app/login.php',
            //     javascriptMode: JavascriptMode.unrestricted,
            //   )
            : NoInternet();
      }
      return Center(child: CircularProgressIndicator());
    },
  );
}
//https://play.google.com/store/apps/details?id=com.sydict.alarabiauniversity&pcampaignid=web_share
//"com.sydict.alarabiauniversity