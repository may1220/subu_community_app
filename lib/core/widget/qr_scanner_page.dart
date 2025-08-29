import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/vshop_appbar.dart';
import 'package:vshop/core/widget/theme_button.dart';

class QRScannerPage extends StatefulWidget {
  final bool? pushFromSearch;
  const QRScannerPage({this.pushFromSearch = false, super.key});

  @override
  State<QRScannerPage> createState() => _QRScannerPageState();
}

class _QRScannerPageState extends State<QRScannerPage> {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  Barcode? result;
  QRViewController? controller;

  @override
  void reassemble() {
    super.reassemble();
    if (Platform.isAndroid) {
      controller!.pauseCamera();
    } else if (Platform.isIOS) {
      controller!.resumeCamera();
    }
  }

  @override
  void dispose() {
    controller!.dispose();
    super.dispose();
  }

  void _onPermissionSet(BuildContext context, QRViewController ctrl, bool p) {
    debugPrint('${DateTime.now().toIso8601String()}_onPermissionSet $p');
    if (!p) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('no Permission')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    var scanArea = (MediaQuery.of(context).size.width < 400 ||
            MediaQuery.of(context).size.height < 400)
        ? 200.0
        : 350.0;
    return Scaffold(
      appBar: VShopAppBar(
        title: Text("Scan QR", style: context.headline6),
        centerTitle: true,
        type: AppbarType.dialog,
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            flex: 4,
            child: Stack(
              children: [
                QRView(
                  key: qrKey,
                  overlay: QrScannerOverlayShape(
                      borderColor: Colors.red,
                      borderRadius: 10,
                      borderLength: 30,
                      borderWidth: 10,
                      cutOutSize: scanArea),
                  onPermissionSet: (ctrl, p) =>
                      _onPermissionSet(context, ctrl, p),
                  onQRViewCreated: ((controller) {
                    setState(() {
                      this.controller = controller;
                      controller.resumeCamera();
                    });
                    controller.scannedDataStream.listen((scanData) {
                      setState(() {
                        result = scanData;
                      });
                      controller.pauseCamera();

                      Future.delayed(const Duration(seconds: 1)).then((value) {
                        if (widget.pushFromSearch!) {
                          Navigator.pop(context, result!.code!.trim());
                        } else {
                          context.pushReplacementNamed(
                              APP_PAGE.memberProfile.toName,
                              queryParameters: {'id': result!.code!.trim()});
                        }
                      });
                    });
                  }),
                ),
                Positioned.fill(
                    child: Center(
                  child: (result != null)
                      ? Text(
                          ' Please Wait.....',
                          style: context.headlineLarge!
                              .copyWith(color: Colors.white),
                        )
                      : const SizedBox(),
                ))
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Center(
                      child: Text(
                        'Scan Farmer QR',
                        style: context.headlineMedium,
                      ),
                    ),
                  ),
                  widget.pushFromSearch!
                      ? const SizedBox()
                      : VShopThemeButton(
                          buttonType: ButtonType.text,
                          onPressed: () {
                            context.pushReplacement(APP_PAGE.typeManual.toPath);
                          },
                          name: 'Type Manually')
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
