import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:signals/signals_flutter.dart';
import 'package:wedding/src/component/custom_load_screen.dart';
import 'package:wedding/src/src.dart';

part 'events.dart';
part 'viewmodel.dart';
part 'state.dart';

class GenerateQRCodeScreen extends StatelessWidget {
  const GenerateQRCodeScreen({super.key});

  static const path = '/generate-qr-code';
  static const name = 'generate-qr-code';

  @override
  Widget build(BuildContext context) {
    return VmScope<_GenerateQRCodeViewModel, _GenerateQRCodeEvent>(
      create: () => _GenerateQRCodeViewModel(locator<QRCodeApiService>()),
      selectEvents: (vm) => vm.events,
      onEvent: (context, event) async {
        switch (event) {
          case _ShowError(:final error):
            await showFormattedError(context, error: error);
          case _NavigateToQRCode(:final qrData):
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => QRDisplayScreen(qrData: qrData),
              ),
            );
        }
      },
      builder: (context, vm) {
        final state = vm.state.watch(context);
        bool hasSelected = state.selectedContacts.isNotEmpty;
        int count = state.selectedContacts.length;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Select Contact'),
            leading: state.selectedContacts.isNotEmpty
                ? CloseButton(onPressed: vm.clearAllSelected)
                : null,
          ),
          floatingActionButton: state.loading
              ? null
              : FloatingActionButton.extended(
                  icon: Icon(hasSelected ? Icons.upload : Icons.add),
                  label: Text(
                    hasSelected ? "Generate selected($count)" : "Enter Number",
                  ),
                  onPressed: hasSelected
                      ? vm.generateSelectedQRCodes
                      : () => _showManualNumberSheet(context, vm),
                ),
          body: Column(
            children: [
              if (state.loading) LinearProgressIndicator(),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  controller: vm.searchController,
                  onChanged: vm.onSearchChanged,
                  onTapOutside: (event) => FocusScope.of(context).unfocus(),
                  decoration: InputDecoration(
                    hintText: 'Search contacts...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                    suffixIcon: state.searchQuery.trim().isEmpty
                        ? null
                        : CloseButton(
                            onPressed: () {
                              vm.clearSearch();
                              FocusScope.of(context).unfocus();
                            },
                          ),
                  ),
                ),
              ),
              Expanded(
                child: CustomLoadScreen(
                  contentState: state.contacts,
                  onReload: vm.loadContacts,
                  content: (datas) {
                    return ListView.builder(
                      itemCount: state.filtered.length,
                      itemBuilder: (context, index) {
                        final contact = state.filtered[index];
                        final phoneNumber = contact.phones.isNotEmpty
                            ? contact.phones.first.number
                            : "No number";
                        final isSelected = state.selectedContacts.contains(
                          contact,
                        );

                        return CheckboxListTile(
                          value: isSelected,
                          onChanged: (_) => vm.toggleSelection(contact),
                          title: Text(contact.displayName),
                          subtitle: Text(phoneNumber),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showManualNumberSheet(
    BuildContext context,
    _GenerateQRCodeViewModel vm,
  ) async {
    final entry = await showModalBottomSheet<_ManualContactEntry?>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      isScrollControlled: true,
      builder: (ctx) {
        return _AddPhoneModal(vm: vm);
      },
    );
    if (!context.mounted || entry == null) return;
    vm.generateQRCodeFromNumber(entry: entry);
  }
}

class _AddPhoneModal extends StatefulWidget {
  final _GenerateQRCodeViewModel vm;
  const _AddPhoneModal({required this.vm});

  @override
  State<_AddPhoneModal> createState() => _AddPhoneModalState();
}

class _AddPhoneModalState extends State<_AddPhoneModal> {
  late final TextEditingController phoneController;
  late final TextEditingController nameController;

  @override
  void initState() {
    super.initState();
    phoneController = TextEditingController();
    nameController = TextEditingController();
  }

  @override
  void dispose() {
    phoneController.dispose();
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 16,
        right: 16,
        top: 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "Enter Phone Number",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: nameController,
            keyboardType: TextInputType.name,
            decoration: const InputDecoration(
              labelText: "Full name",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: phoneController,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
              labelText: "Phone Number",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.qr_code),
              label: const Text("Generate QR"),
              onPressed: () {
                final number = phoneController.text.trim();
                final name = nameController.text.trim();
                if (number.isNotEmpty && name.isNotEmpty) {
                  Navigator.of(
                    context,
                  ).pop(_ManualContactEntry(name: name, phone: number));
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Please enter a number")),
                  );
                }
              },
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
