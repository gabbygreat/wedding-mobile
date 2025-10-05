part of 'view.dart';

class _GenerateQRCodeViewModel implements Disposable {
  _GenerateQRCodeViewModel(this._apiService, {_GenerateQRCodeState? initial})
    : state = signal<_GenerateQRCodeState>(
        initial ?? const _GenerateQRCodeState(contacts: InitialLoadState()),
      ) {
    loadContacts();
    searchController = TextEditingController();
  }

  final QRCodeApiService _apiService;

  late final TextEditingController searchController;

  final _events = StreamController<_GenerateQRCodeEvent>();
  Stream<_GenerateQRCodeEvent> get events => _events.stream;

  final Signal<_GenerateQRCodeState> state;

  _GenerateQRCodeState get _state => state.value;

  /// Load contacts
  Future<void> loadContacts() async {
    final permission = await Permission.contacts.request();
    if (!permission.isGranted) {
      state.value = _state.copyWith(
        contacts: ErrorLoadState(
          CustomException("Contact permission required"),
        ),
      );
      return;
    }

    try {
      state.value = _state.copyWith(contacts: LoadingLoadState());

      final contactList = await FlutterContacts.getContacts(
        withProperties: true,
      );

      final contacts = contactList.where((c) => c.phones.isNotEmpty).toList();

      state.value = _state.copyWith(
        contacts: SuccessLoadState(contacts),
        filtered: contacts,
      );
    } catch (e) {
      state.value = _state.copyWith(contacts: ErrorLoadState(e));
    }
  }

  /// Search
  void onSearchChanged(String query) {
    if (_state.contacts is! SuccessLoadState<List<Contact>>) {
      return;
    }
    final currentContacts = (_state.contacts is SuccessLoadState<List<Contact>>)
        ? (_state.contacts as SuccessLoadState<List<Contact>>).data
        : <Contact>[];

    final filtered = currentContacts.where((contact) {
      final name = contact.displayName.toLowerCase();
      final phone = contact.phones.isNotEmpty
          ? contact.phones.first.number.toLowerCase()
          : '';
      return name.contains(query.toLowerCase()) ||
          phone.contains(query.toLowerCase());
    }).toList();

    state.value = _state.copyWith(searchQuery: query, filtered: filtered);
  }

  /// Toggle multi-select
  void toggleSelection(Contact contact) {
    final updated = List<Contact>.from(_state.selectedContacts);
    if (updated.contains(contact)) {
      updated.remove(contact);
    } else {
      updated.add(contact);
    }
    state.value = _state.copyWith(selectedContacts: updated);
  }

  void clearAllSelected() {
    state.value = _state.copyWith(selectedContacts: []);
  }

  /// Generate for selected contacts
  Future<void> generateSelectedQRCodes() async {
    if (_state.selectedContacts.isEmpty) return;

    state.value = _state.copyWith(loading: true);
    try {
      final contact = _state.selectedContacts;
      final body = contact
          .map(
            (e) => QRCodeRequest(
              phone: e.phones.first.number,
              name: e.displayName,
            ),
          )
          .toList();

      final qrData = await _apiService.generateQRCode(
        body: QRCodeListRequest(qrCodeStrings: body),
      );

      _events.add(_NavigateToQRCode(qrData: qrData));

      // clear selection after success
      state.value = _state.copyWith(selectedContacts: []);
    } catch (e) {
      _events.add(_ShowError(e));
    } finally {
      state.value = _state.copyWith(loading: false);
    }
  }

  /// Add manual number
  void addManualNumber(String number) {
    final fakeContact = Contact()
      ..displayName = "Manual Entry"
      ..phones = [Phone(number)];
    toggleSelection(fakeContact);
  }

  void generateQRCodeFromNumber({required _ManualContactEntry entry}) async {
    try {
      state.value = _state.copyWith(loading: true);
      final qrData = await _apiService.generateQRCode(
        body: QRCodeListRequest(
          qrCodeStrings: [QRCodeRequest(phone: entry.phone, name: entry.name)],
        ),
      );
      _events.add(_NavigateToQRCode(qrData: qrData));
    } catch (e) {
      _events.add(_ShowError(e));
    } finally {
      state.value = _state.copyWith(loading: false);
    }
  }

  void clearSearch() {
    state.value = _state.copyWith(
      searchQuery: '',
      filtered: (_state.contacts as SuccessLoadState<List<Contact>>).data,
    );
    searchController.clear();
  }

  @override
  void dispose() {
    _events.close();
    searchController.dispose();
  }
}
