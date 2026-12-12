import 'package:flutter/material.dart';
import 'package:market/app/locator.dart';
import 'package:market/core/controllers/location_controller.dart';
import 'package:market/core/plus_code.dart';
import 'package:market/models/delivery_company.dart';
import 'package:url_launcher/url_launcher.dart';

class DeliveryCompaniesView extends StatefulWidget {
  const DeliveryCompaniesView({super.key});

  @override
  State<DeliveryCompaniesView> createState() => _DeliveryCompaniesViewState();
}

class _DeliveryCompaniesViewState extends State<DeliveryCompaniesView> {
  bool _loading = true;
  double? _lat;
  double? _lng;
  DeliveryCompany? _selected;

  @override
  void initState() {
    super.initState();
    _loadLocation();
  }

  /// Reads the device position once when the page opens. Choosing a company
  /// afterwards only computes distances locally, without new requests.
  Future<void> _loadLocation() async {
    final address = await sl<LocationController>().getCurrentCoordinates();
    if (!mounted) return;
    setState(() {
      _lat = address?.latitude;
      _lng = address?.longitude;
      _loading = false;
    });
  }

  double? _distanceKm(DeliveryCompany company) {
    final lat = _lat;
    final lng = _lng;
    if (lat == null || lng == null) return null;
    return sl<LocationController>().distanceBetween(
      lat,
      lng,
      company.latitude,
      company.longitude,
    );
  }

  bool _inRange(DeliveryCompany company) {
    final distance = _distanceKm(company);
    return distance != null && distance <= company.effectiveRange;
  }

  Future<void> _openMap(DeliveryCompany company) async {
    final uri = Uri.parse(
        'https://maps.google.com/?q=${company.latitude},${company.longitude}');
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final companies = DeliveryCompanies.current;
    final inRange = companies.where(_inRange).toList();
    final outOfRange = companies.where((c) => !_inRange(c)).toList();
    final selected = _selected;

    return Scaffold(
      appBar: AppBar(title: const Text('شركات التوصيل')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _lat == null || _lng == null
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text(
                      'تعذر تحديد موقعك، فعّل الموقع وحاول مرة أخرى',
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    if (inRange.isEmpty)
                      const Text('لا توجد شركات توصيل ضمن نطاقك')
                    else
                      DropdownButtonFormField<DeliveryCompany>(
                        initialValue: selected,
                        decoration: const InputDecoration(
                          labelText: 'اختر شركة التوصيل',
                          border: OutlineInputBorder(),
                        ),
                        items: inRange
                            .map(
                              (c) => DropdownMenuItem(
                                value: c,
                                child: Text(
                                  '${c.name} · ${_distanceKm(c)!.toStringAsFixed(1)} كم',
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (c) => setState(() => _selected = c),
                      ),
                    if (selected != null) ...[
                      const SizedBox(height: 16),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                selected.name,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'المسافة: ${_distanceKm(selected)!.toStringAsFixed(1)} كم',
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Plus Code: ${plusCode(selected.latitude, selected.longitude)}',
                              ),
                              const SizedBox(height: 8),
                              TextButton.icon(
                                onPressed: () => _openMap(selected),
                                icon: const Icon(Icons.map_outlined),
                                label: const Text('افتح في الخريطة'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                    if (outOfRange.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      const Text('خارج نطاق التوصيل'),
                      for (final c in outOfRange)
                        ListTile(
                          dense: true,
                          title: Text(c.name),
                          subtitle: const Text('خارج نطاق التوصيل'),
                        ),
                    ],
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: selected == null
                          ? null
                          : () {
                              DeliveryCompanies.selected = selected;
                              Navigator.of(context).pop(selected);
                            },
                      child: const Text('اختيار هذه الشركة'),
                    ),
                  ],
                ),
    );
  }
}
