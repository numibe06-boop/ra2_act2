import 'package:flutter/material.dart';

/// Camp reutilitzable per seleccionar una data de naixement.
///
/// Mostra la data amb format dd/mm/aaaa i obre un [showDatePicker]
/// en tocar-lo. No permet seleccionar dates futures.
class DateOfBirthField extends StatefulWidget {
  const DateOfBirthField({
    super.key,
    required this.onChanged,
    this.label = 'Data de naixement',
    this.initialDate,
    this.firstDate,
    this.lastDate,
  });

  /// Text de l'etiqueta del camp.
  final String label;

  /// Data amb què comença el camp (opcional).
  final DateTime? initialDate;

  /// Data mínima permesa. Per defecte, l'1 de gener de 1900.
  final DateTime? firstDate;

  /// Data màxima permesa. Mai pot ser posterior a avui.
  final DateTime? lastDate;

  /// Callback que rep la data triada per l'usuari.
  final ValueChanged<DateTime> onChanged;

  /// Converteix una data a text dd/mm/aaaa.
  static String format(DateTime d) {
    final dd = d.day.toString().padLeft(2, '0');
    final mm = d.month.toString().padLeft(2, '0');
    return '$dd/$mm/${d.year}';
  }

  @override
  State<DateOfBirthField> createState() => _DateOfBirthFieldState();
}

class _DateOfBirthFieldState extends State<DateOfBirthField> {
  DateTime? _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.initialDate;
  }

  /// Avui sense hora, per comparar només dates.
  DateTime get _today {
    final n = DateTime.now();
    return DateTime(n.year, n.month, n.day);
  }

  DateTime get _first => widget.firstDate ?? DateTime(1900);

  /// Límit superior: el que demani el pare, però mai després d'avui
  /// (evita dates futures).
  DateTime get _last {
    final l = widget.lastDate ?? _today;
    return l.isAfter(_today) ? _today : l;
  }

  Future<void> _pickDate() async {
    // initialDate ha d'estar dins [_first, _last] o el picker dona error.
    var initial = _selected ?? _last;
    if (initial.isAfter(_last)) initial = _last;
    if (initial.isBefore(_first)) initial = _first;

    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: _first,
      lastDate: _last,
      helpText: widget.label,
    );

    // picked és null si l'usuari cancel·la.
    if (picked != null) {
      setState(() => _selected = picked);
      widget.onChanged(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: _pickDate,
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: widget.label,
          border: const OutlineInputBorder(),
          suffixIcon: const Icon(Icons.calendar_today),
        ),
        child: Text(
          _selected == null ? 'dd/mm/aaaa' : DateOfBirthField.format(_selected!),
        ),
      ),
    );
  }
}
