import 'package:flutter/material.dart';
import '../services/api_service.dart';

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {

  final _formKey = GlobalKey<FormState>();

  final _namaController =
      TextEditingController();

  final _nimController =
      TextEditingController();

  final _emailController =
      TextEditingController();

  final _teleponController =
      TextEditingController();

  String _selectedJurusan =
      'Teknik Informatika';

  String _selectedAngkatan = '2022';

  final List<String> _jurusanList = [

    'Teknik Informatika',
    'Sistem Informasi',
    'Teknik Elektro',
    'Teknik Sipil',
    'Manajemen',
    'Akuntansi',
  ];

  final List<String> _angkatanList = [
    '2021',
    '2022',
    '2023',
    '2024'
  ];

  @override
  void dispose() {

    _namaController.dispose();
    _nimController.dispose();
    _emailController.dispose();
    _teleponController.dispose();

    super.dispose();
  }

  void _resetForm() {

    _formKey.currentState!.reset();

    _namaController.clear();
    _nimController.clear();
    _emailController.clear();
    _teleponController.clear();

    setState(() {

      _selectedJurusan =
          'Teknik Informatika';

      _selectedAngkatan = '2022';
    });
  }

  Future<void> _submitForm() async {

    if (_formKey.currentState!.validate()) {

      try {

        await ApiService.tambahMahasiswa(

          nama: _namaController.text,

          username:
              _nimController.text,

          email:
              _emailController.text,

          telepon:
              _teleponController.text,
        );

        showDialog(

          context: context,

          builder: (_) => AlertDialog(

            shape:
                RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.circular(
                16,
              ),
            ),

            title: const Row(

              children: [

                Icon(
                  Icons.check_circle,
                  color: Colors.green,
                ),

                SizedBox(width: 8),

                Text('Berhasil'),
              ],
            ),

            content: const Text(
              'Data berhasil disimpan ke API',
            ),

            actions: [

              TextButton(

                onPressed: () {

                  Navigator.pop(context);

                  _resetForm();
                },

                child: const Text('OK'),
              ),
            ],
          ),
        );

      } catch (e) {

        ScaffoldMessenger.of(context)
            .showSnackBar(

          SnackBar(
            content: Text(
              'Error: $e',
            ),
          ),
        );
      }
    }
  }

  Widget _sectionTitle(String title) {

    return Row(

      children: [

        Container(

          width: 4,
          height: 18,

          decoration: BoxDecoration(
            color:
                const Color(0xFF1565C0),

            borderRadius:
                BorderRadius.circular(2),
          ),
        ),

        const SizedBox(width: 8),

        Text(

          title,

          style: const TextStyle(
            fontSize: 15,
            fontWeight:
                FontWeight.bold,
            color:
                Color(0xFF1565C0),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xFFF0F4FF),

      appBar: AppBar(

        title: const Text(
          'Form Pendaftaran Mahasiswa',
        ),

        centerTitle: true,
      ),

      body: SingleChildScrollView(

        padding:
            const EdgeInsets.all(20),

        child: Form(

          key: _formKey,

          child: Column(

            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              Container(

                padding:
                    const EdgeInsets.all(14),

                decoration: BoxDecoration(

                  color:
                      const Color(0xFFE3F2FD),

                  borderRadius:
                      BorderRadius.circular(
                    12,
                  ),

                  border: Border.all(
                    color:
                        const Color(0xFF90CAF9),
                  ),
                ),

                child: const Row(

                  children: [

                    Icon(
                      Icons.info_outline,
                      color:
                          Color(0xFF1565C0),
                    ),

                    SizedBox(width: 10),

                    Expanded(

                      child: Text(

                        'Isi semua data dengan benar.',

                        style: TextStyle(
                          fontSize: 13,
                          color:
                              Color(0xFF0D47A1),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              _sectionTitle('Data Diri'),

              const SizedBox(height: 12),

              TextFormField(

                controller:
                    _namaController,

                decoration:
                    const InputDecoration(

                  labelText:
                      'Nama Lengkap',

                  prefixIcon:
                      Icon(Icons.person),
                ),

                validator: (val) {

                  if (val == null ||
                      val.isEmpty) {

                    return
                        'Nama tidak boleh kosong';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 14),

              TextFormField(

                controller:
                    _nimController,

                decoration:
                    const InputDecoration(

                  labelText: 'NIM',

                  prefixIcon:
                      Icon(Icons.badge),
                ),

                validator: (val) {

                  if (val == null ||
                      val.isEmpty) {

                    return
                        'NIM tidak boleh kosong';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 14),

              TextFormField(

                controller:
                    _emailController,

                decoration:
                    const InputDecoration(

                  labelText: 'Email',

                  prefixIcon:
                      Icon(Icons.email),
                ),

                validator: (val) {

                  if (val == null ||
                      val.isEmpty) {

                    return
                        'Email tidak boleh kosong';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 14),

              TextFormField(

                controller:
                    _teleponController,

                decoration:
                    const InputDecoration(

                  labelText:
                      'No Telepon',

                  prefixIcon:
                      Icon(Icons.phone),
                ),

                validator: (val) {

                  if (val == null ||
                      val.isEmpty) {

                    return
                        'No telepon tidak boleh kosong';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 14),

              DropdownButtonFormField<String>(

                value:
                    _selectedJurusan,

                decoration:
                    const InputDecoration(

                  labelText:
                      'Jurusan',

                  prefixIcon:
                      Icon(Icons.school),
                ),

                items: _jurusanList
                    .map(

                      (j) =>
                          DropdownMenuItem(

                        value: j,
                        child: Text(j),
                      ),
                    )
                    .toList(),

                onChanged: (val) {

                  setState(() {

                    _selectedJurusan =
                        val!;
                  });
                },
              ),

              const SizedBox(height: 14),

              DropdownButtonFormField<String>(

                value:
                    _selectedAngkatan,

                decoration:
                    const InputDecoration(

                  labelText:
                      'Angkatan',

                  prefixIcon:
                      Icon(
                    Icons.calendar_today,
                  ),
                ),

                items: _angkatanList
                    .map(

                      (a) =>
                          DropdownMenuItem(

                        value: a,
                        child: Text(a),
                      ),
                    )
                    .toList(),

                onChanged: (val) {

                  setState(() {

                    _selectedAngkatan =
                        val!;
                  });
                },
              ),

              const SizedBox(height: 30),

              Row(

                children: [

                  Expanded(

                    child:
                        OutlinedButton.icon(

                      onPressed:
                          _resetForm,

                      icon:
                          const Icon(
                        Icons.refresh,
                      ),

                      label:
                          const Text(
                        'Reset',
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(

                    flex: 2,

                    child:
                        ElevatedButton.icon(

                      onPressed:
                          _submitForm,

                      icon:
                          const Icon(
                        Icons.save,
                      ),

                      label:
                          const Text(
                        'Simpan Data',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}