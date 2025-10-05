part of 'view.dart';

class _ManualContactEntry {
  final String name;
  final String phone;
  const _ManualContactEntry({required this.name, required this.phone});
}

class _GenerateQRCodeState {
  final CustomLoadScreenUiState<List<Contact>> contacts;
  final List<Contact> filtered;
  final List<Contact> selectedContacts;
  final String searchQuery;
  final bool loading;

  const _GenerateQRCodeState({
    required this.contacts,
    this.selectedContacts = const [],
    this.filtered = const [],
    this.searchQuery = '',
    this.loading = false,
  });

  _GenerateQRCodeState copyWith({
    CustomLoadScreenUiState<List<Contact>>? contacts,
    List<Contact>? selectedContacts,
    List<Contact>? filtered,
    String? searchQuery,
    bool? loading,
  }) {
    return _GenerateQRCodeState(
      contacts: contacts ?? this.contacts,
      filtered: filtered ?? this.filtered,
      selectedContacts: selectedContacts ?? this.selectedContacts,
      searchQuery: searchQuery ?? this.searchQuery,
      loading: loading ?? this.loading,
    );
  }
}
