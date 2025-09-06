import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Actividad Flutter',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Map<String, String>> languagesInfo = [
    {
      'name': 'Dart',
      'image':
          'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/dart/dart-original.png',
      'desc': 'Lenguaje optimizado para apps móviles y web.',
    },
    {
      'name': 'Python',
      'image':
          'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/python/python-original.png',
      'desc': 'Popular para ciencia de datos, IA y web.',
    },
    {
      'name': 'Java',
      'image':
          'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/java/java-original.png',
      'desc': 'Muy usado en aplicaciones empresariales y Android.',
    },
    {
      'name': 'C#',
      'image':
          'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/csharp/csharp-original.png',
      'desc': 'Lenguaje de Microsoft para desarrollo en .NET.',
    },
    {
      'name': 'JavaScript',
      'image':
          'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/javascript/javascript-original.png',
      'desc': 'El lenguaje de la web, esencial para frontend.',
    },
    {
      'name': 'C++',
      'image':
          'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/cplusplus/cplusplus-original.png',
      'desc': 'Potente para sistemas, videojuegos y alto rendimiento.',
    },
    {
      'name': 'Swift',
      'image':
          'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/swift/swift-original.png',
      'desc': 'Lenguaje de Apple para iOS y macOS.',
    },
    {
      'name': 'Kotlin',
      'image':
          'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/kotlin/kotlin-original.png',
      'desc': 'Recomendado por Google para apps Android.',
    },
    {
      'name': 'Go',
      'image':
          'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/go/go-original.png',
      'desc': 'Lenguaje de Google, eficiente y concurrente.',
    },
    {
      'name': 'Ruby',
      'image':
          'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/ruby/ruby-original.png',
      'desc': 'Famoso por su sintaxis simple y Rails.',
    },
    {
      'name': 'PHP',
      'image':
          'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/php/php-original.png',
      'desc': 'Muy usado para desarrollo web backend.',
    },
    {
      'name': 'TypeScript',
      'image':
          'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/typescript/typescript-original.png',
      'desc': 'Superset de JavaScript, tipado y moderno.',
    },
    {
      'name': 'Rust',
      'image':
          'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/rust/rust-plain.png',
      'desc': 'Seguro, rápido y moderno para sistemas.',
    },
    {
      'name': 'Scala',
      'image':
          'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/scala/scala-original.png',
      'desc': 'Funcional y orientado a objetos sobre la JVM.',
    },
    {
      'name': 'Perl',
      'image':
          'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/perl/perl-original.png',
      'desc': 'Potente para scripting y procesamiento de texto.',
    },
  ];

  void _showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  Widget _buildListView() {
    return ListView.builder(
      itemCount: languagesInfo.length,
      itemBuilder: (context, index) => Card(
        margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: ListTile(
          leading: CircleAvatar(
            backgroundImage: NetworkImage(languagesInfo[index]['image']!),
            backgroundColor: Colors.transparent,
          ),
          title: Text(languagesInfo[index]['name']!),
          subtitle: Text(languagesInfo[index]['desc']!),
        ),
      ),
    );
  }

  Widget _buildCardView() {
    return GridView.builder(
      padding: EdgeInsets.all(16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: MediaQuery.of(context).size.width > 600 ? 3 : 1,
        childAspectRatio: 2.2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: languagesInfo.length,
      itemBuilder: (context, index) {
        final lang = languagesInfo[index];
        return Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    lang['image']!,
                    height: 60,
                    width: 60,
                    fit: BoxFit.contain,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        lang['name']!,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        lang['desc']!,
                        style: TextStyle(fontSize: 15, color: Colors.grey[700]),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Actividad Flutter'),
        actions: [
          IconButton(
            icon: Icon(Icons.info),
            onPressed: () => _showMessage('Presionaste Info'),
          ),
          IconButton(
            icon: Icon(Icons.favorite),
            onPressed: () => _showMessage('Presionaste Favorito'),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Opciones',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: Icon(Icons.list),
              title: Text('Ver Lista'),
              onTap: () {
                setState(() => _selectedIndex = 0);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.view_module),
              title: Text('Ver CardView'),
              onTap: () {
                setState(() => _selectedIndex = 1);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: _selectedIndex == 0 ? _buildListView() : _buildCardView(),
    );
  }
}
