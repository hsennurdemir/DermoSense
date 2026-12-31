import 'package:flutter/material.dart';

String dateOnly(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
String dateLabel(String date) {
  final parts = date.split('-');
  return '${parts[2]}.${parts[1]}.${parts[0]}';
}

class UsageDates {
  final String? from, until;
  final bool ongoing;
  const UsageDates({this.from, this.until, this.ongoing = false});
  bool get enabled => from != null || until != null;
  factory UsageDates.fromJson(Map<String, dynamic> row) => UsageDates(
    from: row['usedFrom'] as String?,
    until: row['usedUntil'] as String?,
    ongoing: row['isOngoing'] == true,
  );
  Map<String, dynamic> toJson() => {
    'usedFrom': from,
    'usedUntil': ongoing ? null : until,
    'isOngoing': from != null && ongoing,
  };
  String get description => !enabled
      ? 'Kullanım tarihi belirtilmedi'
      : '${from == null ? 'Başlangıç belirtilmedi' : dateLabel(from!)} — ${ongoing
            ? 'Hâlâ kullanıyorum'
            : until == null
            ? 'Bitiş belirtilmedi'
            : dateLabel(until!)}';
}

class UsageDateFields extends StatelessWidget {
  final UsageDates value;
  final bool busy;
  final ValueChanged<UsageDates> onChanged;
  const UsageDateFields({
    super.key,
    required this.value,
    required this.onChanged,
    this.busy = false,
  });
  Future<void> choose(BuildContext context, bool start) async {
    final now = DateTime.now();
    final first = start
        ? DateTime(1900)
        : DateTime.tryParse(value.from ?? '') ?? DateTime(1900);
    var initial =
        DateTime.tryParse((start ? value.from : value.until) ?? '') ?? now;
    if (initial.isBefore(first)) initial = first;
    if (initial.isAfter(now)) initial = now;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: first,
      lastDate: now,
      helpText: start
          ? 'Kullanmaya başladığın tarih'
          : 'Kullanmayı bıraktığın tarih',
    );
    if (picked == null) return;
    final date = dateOnly(picked);
    if (start) {
      onChanged(
        UsageDates(
          from: date,
          until: value.until != null && value.until!.compareTo(date) >= 0
              ? value.until
              : null,
          ongoing: value.from == null ? true : value.ongoing,
        ),
      );
    } else {
      onChanged(UsageDates(from: value.from, until: date, ongoing: false));
    }
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SizedBox(height: 12),
      const Text(
        'Kullanım tarihleri (isteğe bağlı)',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      TextButton.icon(
        onPressed: busy ? null : () => choose(context, true),
        icon: const Icon(Icons.calendar_month_outlined),
        label: Text(
          value.from == null
              ? 'Başlangıç tarihi seç'
              : 'Başlangıç: ${dateLabel(value.from!)}',
        ),
      ),
      if (value.enabled) ...[
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Hâlâ kullanıyorum'),
          value: value.ongoing,
          onChanged: busy
              ? null
              : (v) => onChanged(
                  UsageDates(
                    from: value.from,
                    until: null,
                    ongoing: v ?? false,
                  ),
                ),
        ),
        if (!value.ongoing)
          TextButton.icon(
            onPressed: busy ? null : () => choose(context, false),
            icon: const Icon(Icons.event_outlined),
            label: Text(
              value.until == null
                  ? 'Bitiş tarihi seç'
                  : 'Bitiş: ${dateLabel(value.until!)}',
            ),
          ),
        TextButton(
          onPressed: busy ? null : () => onChanged(const UsageDates()),
          child: const Text('Tarihleri kaldır'),
        ),
      ],
    ],
  );
}
