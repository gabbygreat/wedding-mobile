import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:wedding/src/src.dart';

part 'events.dart';
part 'viewmodel.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const path = '/home';
  static const name = 'home';

  @override
  Widget build(BuildContext context) {
    return VmScope<_ScopeViewModel, _ScopeEvent>(
      create: () => _ScopeViewModel(),
      selectEvents: (vm) => vm.events,
      onEvent: (context, event) async {
        switch (event) {
          case _NavigateToGenerateQRCode _:
            await context.pushNamed(GenerateQRCodeScreen.name);
          case _NavigateToViewGeneratedCode _:
            await context.pushNamed(GeneratedCodesScreen.name);
          case _NavigateToScanQRCode _:
            await context.pushNamed(ScanQRCodeScreen.name);
        }
      },
      builder: (context, vm) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('QR Code Generator'),
            centerTitle: true,
          ),
          body: ListView(
            padding: const EdgeInsets.all(24.0),
            children: [
              const Icon(Icons.qr_code, size: 120, color: Colors.blue),
              const SizedBox(height: 32),
              const Text(
                'Generate QR Codes for Contacts',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              const Text(
                'Select contacts to generate unique QR codes that can only be scanned once.',
                style: TextStyle(fontSize: 16, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: vm.goToGenerateCode,
                  icon: const Icon(Icons.contacts),
                  label: const Text('Generate QR Code'),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: vm.goToViewGeneratedCodes,
                  icon: const Icon(Icons.list),
                  label: const Text('View Generated Codes'),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: vm.goToScanQRCode,
                  icon: const Icon(Icons.qr_code_scanner),
                  label: const Text('Scan QR Code'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
