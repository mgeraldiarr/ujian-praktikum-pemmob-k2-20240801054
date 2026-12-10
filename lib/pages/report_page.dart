import 'package:flutter/material.dart';

import '../app_controller.dart';
import '../constants.dart';
import '../l10n/app_localizations.dart';
import '../services/location_service.dart';
import '../widgets/common.dart';

/// Halaman 3: Form buat laporan barang + ambil koordinat LBS.
class ReportPage extends StatefulWidget {
  const ReportPage({super.key, required this.onSubmitted, this.location});

  final VoidCallback onSubmitted;
  final LocationService? location;

  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _descCtrl =
      TextEditingController(text: 'NIM ${AppConstants.studentNim} - ');
  late final LocationService _location = widget.location ?? LocationService();

  LocationResult? _coords;
  bool _locating = false;
  bool _submitting = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _getLocation() async {
    final l10n = AppLocalizations.of(context);
    setState(() => _locating = true);
    final result = await _location.getCurrentLocation();
    if (!mounted) return;
    setState(() {
      _coords = result;
      _locating = false;
    });
    if (result.isFallback) showSnack(context, l10n.locationFallback);
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    if (!_formKey.currentState!.validate()) return;
    if (_coords == null) {
      showSnack(context, l10n.locationRequired, error: true);
      return;
    }
    setState(() => _submitting = true);
    try {
      await AppScope.of(context).addItem(
        itemName: _nameCtrl.text.trim(),
        description: _descCtrl.text.trim(),
        latitude: _coords!.latitude,
        longitude: _coords!.longitude,
      );
      if (!mounted) return;
      showSnack(context, l10n.reportSuccess);
      _formKey.currentState!.reset();
      _nameCtrl.clear();
      _descCtrl.text = 'NIM ${AppConstants.studentNim} - ';
      setState(() => _coords = null);
      widget.onSubmitted();
    } catch (e) {
      if (mounted) showSnack(context, l10n.reportFailed(e.toString()), error: true);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  String? _required(String? v) {
    final text = v?.trim() ?? '';
    if (text.isEmpty) return AppLocalizations.of(context).fieldRequired;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: NimAppBar(title: l10n.reportItem),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              key: const Key('itemNameField'),
              controller: _nameCtrl,
              decoration: InputDecoration(
                labelText: l10n.itemName,
                hintText: l10n.enterItemName,
                prefixIcon: const Icon(Icons.inventory_2_outlined),
              ),
              textInputAction: TextInputAction.next,
              validator: _required,
            ),
            const SizedBox(height: 16),
            TextFormField(
              key: const Key('descriptionField'),
              controller: _descCtrl,
              decoration: InputDecoration(
                labelText: l10n.description,
                hintText: l10n.enterDescription,
                prefixIcon: const Icon(Icons.notes),
                alignLabelWithHint: true,
              ),
              minLines: 3,
              maxLines: 5,
              validator: (v) {
                final err = _required(v);
                if (err != null) return err;
                // Hanya berisi prefix NIM, belum ada ciri-ciri barang.
                final rest = v!
                    .replaceAll('NIM ${AppConstants.studentNim}', '')
                    .replaceAll('-', '')
                    .trim();
                return rest.isEmpty ? l10n.fieldRequired : null;
              },
            ),
            const SizedBox(height: 16),
            Card(
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.location,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text(_coords == null
                        ? l10n.locationNotSet
                        : '${l10n.latitude}: ${_coords!.latitude.toStringAsFixed(6)}\n'
                            '${l10n.longitude}: ${_coords!.longitude.toStringAsFixed(6)}'),
                    if (_coords?.isFallback ?? false)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(l10n.locationFallback,
                            style: const TextStyle(
                                fontSize: 12, color: Colors.orange)),
                      ),
                    const SizedBox(height: 8),
                    OutlinedButton.icon(
                      key: const Key('getLocationButton'),
                      onPressed: _locating ? null : _getLocation,
                      icon: _locating
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2))
                          : const Icon(Icons.my_location),
                      label: Text(l10n.getLocation),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              key: const Key('submitButton'),
              style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16)),
              onPressed: _submitting ? null : _submit,
              icon: _submitting
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white))
                  : const Icon(Icons.send),
              label: Text(l10n.submit),
            ),
          ],
        ),
      ),
    );
  }
}
