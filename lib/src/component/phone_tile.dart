import 'package:flutter/material.dart';
import 'package:wedding/src/src.dart';

class PhoneTile extends StatelessWidget {
  final QRCodeDataResponse data;
  final VoidCallback onPressed;
  const PhoneTile({super.key, required this.data, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(
          data.isUsed ? Icons.check_circle : Icons.qr_code,
          color: data.isUsed ? Colors.green : Colors.blue,
        ),
        title: Text(data.name),
        subtitle: Text(data.phoneNumber),
        trailing: IconButton(
          icon: const Icon(Icons.share),
          onPressed: onPressed,
        ),
        onTap: () => showQrDetails(context, qr: data, onPressed: onPressed),
      ),
    );
  }
}
