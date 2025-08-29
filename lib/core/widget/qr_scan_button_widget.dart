import 'package:flutter/material.dart';

class QRScannButton extends StatelessWidget {
  final Function() onPressed;
  const QRScannButton({
    Key? key,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.red,
      borderRadius: BorderRadius.circular(15),
      onTap: onPressed,
      child: const SizedBox(
        height: 50,
        width: 50,
        child: Card(child: Icon(Icons.qr_code)),
      ),
    );
  }
}
