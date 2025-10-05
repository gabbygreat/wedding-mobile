import 'dart:async';

import 'package:flutter/material.dart';
import 'package:signals/signals_flutter.dart';
import 'package:wedding/src/component/sig_pagination/sig_pagination.dart';
import 'package:wedding/src/src.dart';

part 'state.dart';
part 'events.dart';
part 'viewmodel.dart';

class GeneratedCodesScreen extends StatelessWidget {
  const GeneratedCodesScreen({super.key});

  static const path = '/generated-codes';
  static const name = 'generated-codes';

  @override
  Widget build(BuildContext context) {
    return VmScope<_GeneratedCodesViewModel, _GeneratedCodesEvent>(
      create: () => _GeneratedCodesViewModel(locator<QRCodeApiService>()),
      selectEvents: (vm) => vm.events,
      onEvent: (context, event) async {
        if (!context.mounted) return;
        switch (event) {
          case _ShowError(:final error):
            await showFormattedError(context, error: error);
        }
      },
      builder: (context, vm) {
        return Scaffold(
          appBar: AppBar(title: const Text('Generated QR Codes')),
          body: PaginationScreen(
            pagination: vm.pagination,
            future: () {
              return vm.apiService.getGeneratedQRCodes(
                pagination: vm.pagination,
              );
            },
            pageBuilder: (data) {
              return ListView.builder(
                itemCount: data.length,
                itemBuilder: (context, index) {
                  final qrCode = data[index];

                  return PhoneTile(
                    data: qrCode,
                    onPressed: () => vm.shareOnWhatsApp(context, data: qrCode),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}
