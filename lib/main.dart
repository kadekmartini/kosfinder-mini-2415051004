import 'package:flutter/material.dart';

void main() {
  runApp(const KosFinderApp());
}

class KosFinderApp extends StatelessWidget {
  const KosFinderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KosFinder Mini',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const KosListPage(),
    );
  }
}

class Kos {
  const Kos({
    required this.name,
    required this.price,
    required this.location,
  });

  final String name;
  final int price;
  final String location;
}

class KosListPage extends StatefulWidget {
  const KosListPage({super.key});

  static const List<Kos> kosList = [
    Kos(name: 'Kos Melati', price: 800000, location: 'Denpasar'),
    Kos(name: 'Kos Anggrek', price: 950000, location: 'Singaraja'),
    Kos(name: 'Kos Kenanga', price: 700000, location: 'Gianyar'),
    Kos(name: 'Kos Mawar', price: 1200000, location: 'Badung'),
    Kos(name: 'Kos Cempaka', price: 850000, location: 'Tabanan'),
    Kos(name: 'Kos Dahlia', price: 1000000, location: 'Klungkung'),
  ];

  @override
  State<KosListPage> createState() => _KosListPageState();
}

class _KosListPageState extends State<KosListPage> {
  String _searchQuery = '';
  final Set<String> _favoriteKos = {};

  String _formatRupiah(int price) {
    final formattedPrice = price.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (match) => '${match[1]}.',
    );
    return 'Rp$formattedPrice / bulan';
  }

  @override
  Widget build(BuildContext context) {
    final query = _searchQuery.trim().toLowerCase();
    final filteredKos = KosListPage.kosList.where((kos) {
      return kos.name.toLowerCase().contains(query);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('KosFinder Mini'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(
                hintText: 'Cari nama kos',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
            const SizedBox(height: 16),
            Expanded(
              child: filteredKos.isEmpty
                  ? const Center(
                      child: Text('Kos tidak ditemukan'),
                    )
                  : ListView.builder(
                      itemCount: filteredKos.length,
                      itemBuilder: (context, index) {
                        final kos = filteredKos[index];
                        final isFavorite = _favoriteKos.contains(kos.name);

                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            title: Text(kos.name),
                            subtitle: Text(
                              '${_formatRupiah(kos.price)}\nLokasi: ${kos.location}',
                            ),
                            isThreeLine: true,
                            trailing: IconButton(
                              icon: Icon(
                                isFavorite
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                              ),
                              color: isFavorite ? Colors.red : null,
                              onPressed: () {
                                setState(() {
                                  if (isFavorite) {
                                    _favoriteKos.remove(kos.name);
                                  } else {
                                    _favoriteKos.add(kos.name);
                                  }
                                });
                              },
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
