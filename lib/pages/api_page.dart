import 'package:flutter/material.dart';
import '../services/api_service.dart';

class ApiPage extends StatefulWidget {
  const ApiPage({super.key});

  @override
  State<ApiPage> createState() => _ApiPageState();
}

class _ApiPageState extends State<ApiPage> {

  late Future<List<Mahasiswa>> _futureMahasiswa;

  @override
  void initState() {
    super.initState();
    _futureMahasiswa =
        ApiService.fetchMahasiswa();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _refresh();
  }

  void _refresh() {
    setState(() {
      _futureMahasiswa =
          ApiService.fetchMahasiswa();
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
          const Color(0xFFF0F4FF),

      appBar: AppBar(
        title:
            const Text('Daftar Mahasiswa'),

        centerTitle: true,

        actions: [

          IconButton(
            icon:
                const Icon(Icons.refresh),

            onPressed: _refresh,
          ),
        ],
      ),

      body: FutureBuilder<List<Mahasiswa>>(

        future: _futureMahasiswa,

        builder: (context, snapshot) {

          // LOADING
          if (snapshot.connectionState ==
              ConnectionState.waiting) {

            return const Center(
              child:
                  CircularProgressIndicator(),
            );
          }

          // ERROR
          if (snapshot.hasError) {

            return Center(
              child: Text(
                'Error: ${snapshot.error}',
              ),
            );
          }

          // DATA
          final list = snapshot.data ?? [];

          // KOSONG
          if (list.isEmpty) {

            return const Center(
              child:
                  Text('Data kosong'),
            );
          }

          return ListView.builder(

            padding:
                const EdgeInsets.all(16),

            itemCount: list.length,

            itemBuilder: (context, index) {

              final mhs = list[index];

              return Card(

                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(14),
                ),

                child: ListTile(

                  leading: CircleAvatar(
                    backgroundColor:
                        Colors.blue,

                    child: Text(
                      mhs.name
                          .substring(0, 1)
                          .toUpperCase(),

                      style: const TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),

                  title: Text(
                    mhs.name,
                  ),

                  subtitle: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                    children: [

                      Text(
                        '@${mhs.username}',
                      ),

                      Text(
                        mhs.email,
                      ),

                      Text(
                        mhs.phone,
                      ),
                    ],
                  ),

                  trailing: const Icon(
                    Icons.chevron_right,
                  ),

                  onTap: () {

                    showModalBottomSheet(
                      context: context,

                      builder: (_) {

                        return Padding(
                          padding:
                              const EdgeInsets
                                  .all(20),

                          child: Column(
                            mainAxisSize:
                                MainAxisSize.min,

                            children: [

                              Text(
                                mhs.name,

                                style:
                                    const TextStyle(
                                  fontSize: 20,
                                  fontWeight:
                                      FontWeight
                                          .bold,
                                ),
                              ),

                              const SizedBox(
                                height: 10,
                              ),

                              Text(
                                'Username: ${mhs.username}',
                              ),

                              Text(
                                'Email: ${mhs.email}',
                              ),

                              Text(
                                'Telepon: ${mhs.phone}',
                              ),

                              const SizedBox(
                                height: 20,
                              ),

                              ElevatedButton(
                                onPressed: () {
                                  Navigator.pop(
                                    context,
                                  );
                                },

                                child:
                                    const Text(
                                  'Tutup',
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}