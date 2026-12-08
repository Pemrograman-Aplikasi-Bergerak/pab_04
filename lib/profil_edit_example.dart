import 'package:material_ui/material_ui.dart';

import "profil_record.dart";
import 'app_drawer.dart';

class ProfilEditExample extends StatefulWidget {
  final ProfilRecord? initialValue;
  final ValueChanged<ProfilRecord> onChanged;

  const ProfilEditExample({
    super.key,
    this.initialValue,
    required this.onChanged,
  });

  @override
  State<ProfilEditExample> createState() => _ProfilEditExampleState();
}

class _ProfilEditExampleState extends State<ProfilEditExample> {
  late final TextEditingController _namaController;
  late final TextEditingController _nimController;
  late final TextEditingController _prodiController;

  @override
  void initState() {
    super.initState();
    // Access the parent's passed value using 'widget.'
    _namaController = TextEditingController(
      text: widget.initialValue?.nama ?? '',
    );
    _nimController = TextEditingController(
      text: widget.initialValue?.nim ?? '',
    );
    _prodiController = TextEditingController(
      text: widget.initialValue?.prodi ?? '',
    );
  }

  void _notifyParent() {
    widget.onChanged((
      nama: _namaController.text,
      nim: _nimController.text,
      prodi: _prodiController.text,
    ));
  }

  @override
  void dispose() {
    _namaController.dispose();
    _nimController.dispose();
    _prodiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profil')),
      drawer: AppDrawer(selectedIndex: 2),
      body: Align(
        alignment: Alignment.topCenter,
        child: SizedBox(
          width: 400,
          height: 300,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TextField(
                  controller: _namaController,
                  decoration: const InputDecoration(labelText: 'Nama'),
                ),
                SizedBox(height: 24),
                TextField(
                  controller: _nimController,
                  decoration: const InputDecoration(labelText: 'NIM'),
                ),
                SizedBox(height: 24),
                TextField(
                  controller: _prodiController,
                  decoration: const InputDecoration(labelText: 'Program studi'),
                ),
                Spacer(),
                ElevatedButton(
                  onPressed: _notifyParent,
                  child: const Text('Simpan'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
