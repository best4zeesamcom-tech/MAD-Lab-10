import 'package:flutter/material.dart';

void main() {
  runApp(const WidgetShowcaseApp());
}

class WidgetShowcaseApp extends StatelessWidget {
  const WidgetShowcaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Widgets Showcase',
     theme: ThemeData(
  colorSchemeSeed: Colors.indigo,
  useMaterial3: true,
  cardTheme: const CardThemeData(
    elevation: 5,
    margin: EdgeInsets.all(8),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(16)),
    ),
  ),
),

      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: CustomScrollView(
        slivers: [
          const SliverAppBar(
            pinned: true,
            expandedHeight: 150,
            flexibleSpace: FlexibleSpaceBar(
              title: Text('Flutter Widgets Showcase'),
              background: FlutterLogo(),
            ),
          ),

          // ---- SLIVER LIST ----
          SliverList(
            delegate: SliverChildListDelegate([
              const SectionTitle(title: "📸 Image Widget Examples"),

              // --- Network Image ---
              const SectionTitle(title: "Network Image (with loading)"),
              Padding(
                padding: const EdgeInsets.all(12),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.network(
                    'https://images.unsplash.com/photo-1525182008055-f88b95ff7980?auto=format&fit=crop&w=800&q=60',
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        color: Colors.grey[200],
                        height: 200,
                        child: const Center(
                          child: CircularProgressIndicator(color: Colors.indigo),
                        ),
                      );
                    },
                  ),
                ),
              ),

              // --- Asset Image ---
              const SectionTitle(title: "Asset Image (local asset)"),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Container(
                  height: 180,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    image: const DecorationImage(
                      image: AssetImage('assets/flutter_logo.png'),
                      fit: BoxFit.contain,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      color: Colors.black54,
                      child: const Text(
                        'Asset Image Example',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                ),
              ),

              // --- Circle Avatar ---
              const SectionTitle(title: "CircleAvatar with Image"),
              const SizedBox(height: 10),
              const Center(
                child: CircleAvatar(
                  radius: 60,
                  backgroundImage: NetworkImage(
                      'https://images.unsplash.com/photo-1525182008055-f88b95ff7980?auto=format&fit=crop&w=800&q=60'),
                ),
              ),
              const SizedBox(height: 20),

              // --- Rounded Corners Image ---
              const SectionTitle(title: "Rounded Corners Image"),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(25),
                  child: Stack(
                    children: [
                      Image.network(
                        'https://images.unsplash.com/photo-1525182008055-f88b95ff7980?auto=format&fit=crop&w=800&q=60',
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      Container(
                        height: 180,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [Colors.black54, Colors.transparent],
                          ),
                        ),
                      ),
                      const Positioned(
                        left: 20,
                        bottom: 10,
                        child: Text(
                          'Beautiful Landscape',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // --- Dismissible List ---
              const SectionTitle(title: "ListView + Card + ListTile + Dismissible"),
              const SizedBox(height: 300, child: DemoDismissibleList()),

              // --- GridView.count ---
              const SectionTitle(title: "GridView.count Example"),
              _buildGrid(
                2,
                Colors.indigo,
                [
                  'https://images.unsplash.com/photo-1525182008055-f88b95ff7980?auto=format&fit=crop&w=800&q=60',
                  'https://images.unsplash.com/photo-1525182008055-f88b95ff7980?auto=format&fit=crop&w=800&q=60',
                  'https://images.unsplash.com/photo-1542273917363-3b1817f69a2d',
                  'https://images.unsplash.com/photo-1507525428034-b723cf961d3e',
                ],
              ),

              // --- GridView.extent ---
              const SectionTitle(title: "GridView.extent Example"),
              _buildGrid(
                2,
                Colors.purple,
                [
                  'https://images.unsplash.com/photo-1519681393784-d120267933ba',
                  'https://images.unsplash.com/photo-1488805990569-3c9e1d76d51c',
                  'https://images.unsplash.com/photo-1506744038136-46273834b3fb',
                  'https://images.unsplash.com/photo-1513151233558-d860c5398176',
                ],
              ),

              // --- GridView.builder ---
              const SectionTitle(title: "GridView.builder Example"),
              SizedBox(
                height: 220,
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3, crossAxisSpacing: 8, mainAxisSpacing: 8),
                  itemCount: 6,
                  padding: const EdgeInsets.all(8),
                  itemBuilder: (context, index) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.network(
                        'https://images.unsplash.com/photo-1525182008055-f88b95ff7980?auto=format&fit=crop&w=800&q=60',
                        fit: BoxFit.cover,
                      ),
                    );
                  },
                ),
              ),

              // --- Stack Example ---
              const SectionTitle(title: "Stack Example with Images"),
              const StackExample(),
            ]),
          ),

          // ---- SLIVER GRID ----
          SliverSafeArea(
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return Card(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        'https://images.unsplash.com/photo-1525182008055-f88b95ff7980?auto=format&fit=crop&w=800&q=60',
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
                childCount: 6,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGrid(int crossAxisCount, MaterialColor color, List<String> urls) {
    return SizedBox(
      height: 220,
      child: GridView.count(
        crossAxisCount: crossAxisCount,
        padding: const EdgeInsets.all(8),
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        children: urls
            .map(
              (url) => ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.network(url, fit: BoxFit.cover),
              ),
            )
            .toList(),
      ),
    );
  }
}

class DemoDismissibleList extends StatefulWidget {
  const DemoDismissibleList({super.key});

  @override
  State<DemoDismissibleList> createState() => _DemoDismissibleListState();
}

class _DemoDismissibleListState extends State<DemoDismissibleList> {
  List<Map<String, String>> items = [
    {'title': 'Mountain View', 'image': 'https://images.unsplash.com/photo-1488805990569-3c9e1d76d51c'},
    {'title': 'Beach Sunset', 'image': 'https://images.unsplash.com/photo-1525182008055-f88b95ff7980?auto=format&fit=crop&w=800&q=60'},
    {'title': 'Forest Path', 'image': 'https://images.unsplash.com/photo-1488805990569-3c9e1d76d51c'},
    {'title': 'City Lights', 'image': 'https://images.unsplash.com/photo-1488805990569-3c9e1d76d51c'},
    {'title': 'Lake House', 'image': 'https://images.unsplash.com/photo-1488805990569-3c9e1d76d51c'},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: items.length,
      padding: const EdgeInsets.all(8),
      itemBuilder: (context, index) {
        final item = items[index];
        return Dismissible(
          key: Key(item['title']!),
          direction: DismissDirection.endToStart,
          onDismissed: (_) {
            setState(() => items.removeAt(index));
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${item['title']} dismissed')),
            );
          },
          background: Container(
            color: Colors.red,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          child: Card(
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(item['image']!, fit: BoxFit.cover),
              ),
              title: Text(item['title']!),
              subtitle: const Text('Swipe to dismiss'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          ),
        );
      },
    );
  }
}

class StackExample extends StatelessWidget {
  const StackExample({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      child: Stack(
        alignment: Alignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.network(
              'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=800&q=60',
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),
          ),
          Container(
            height: 250,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [Colors.black54, Colors.transparent],
              ),
            ),
          ),
          const Positioned(
            bottom: 20,
            child: Text(
              "Stack Example",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
                shadows: [
                  Shadow(blurRadius: 10, color: Colors.black),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.indigo,
        ),
      ),
    );
  }
}
