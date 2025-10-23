import 'package:flutter/material.dart';
import 'package:side_navigation/side_navigation.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  _MainViewState createState() => _MainViewState();
}

class _MainViewState extends State<MyApp> {
  int selectedIndex = 0;

  final List<Widget> views = const [
    Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'CCS:',
            style: TextStyle(fontSize: 24),
          ),
          _NetworkImageWidget(
            imageUrl:
            'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
          ),
        ],
      ),
    ),
    Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'COA:',
            style: TextStyle(fontSize: 24),
          ),
          _NetworkImageWidget(
            imageUrl:
            'https://grc.edu.ph/wp-content/uploads/elementor/thumbs/images-1-outtqbqpk856bps1b2flel10mohe6mn3o2spk2u46o.jpg',
          ),
        ],
      ),
    ),
    Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'CBAE:',
            style: TextStyle(fontSize: 24),
          ),
          _NetworkImageWidget(
            imageUrl:
            'https://grc.edu.ph/wp-content/uploads/elementor/thumbs/images-1-outtqbqpk856bps1b2flel10mohe6mn3o2spk2u46o.jpg',
          ),
        ],
      ),
    ),
    Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'EDUC:',
            style: TextStyle(fontSize: 24),
          ),
          _NetworkImageWidget(
            imageUrl:
            'https://grc.edu.ph/wp-content/uploads/elementor/thumbs/images-1-outtqbqpk856bps1b2flel10mohe6mn3o2spk2u46o.jpg',
          ),
        ],
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GRC course sidebar info:',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: Scaffold(
        body: Row(
          children: [
            SideNavigationBar(
              header: SideNavigationBarHeader(
                image: const CircleAvatar(
                  radius: 24,
                  backgroundImage: NetworkImage(
                    'https://grc.edu.ph/wp-content/uploads/2020/08/logomoto-min-1-110x42.png',
                  ),
                  backgroundColor: Colors.transparent,
                ),
                title: const Text('Welcome To'),
                subtitle: const Text('Global Reciprocal Colleges.'),
              ),
              footer: const SideNavigationBarFooter(
                label: Text('Footer Label'),
              ),
              selectedIndex: selectedIndex,
              items: const [
                SideNavigationBarItem(
                  icon: Icons.military_tech,
                  label: 'CCS',
                ),
                SideNavigationBarItem(
                  icon: Icons.school,
                  label: 'COA',
                ),
                SideNavigationBarItem(
                  icon: Icons.person,
                  label: 'CBAE',
                ),
                SideNavigationBarItem(
                  icon: Icons.book,
                  label: 'EDUC',
                ),
              ],
              onTap: (index) {
                setState(() {
                  selectedIndex = index;
                });
              },
            ),
            Expanded(
              child: views[selectedIndex],
            ),
          ],
        ),
      ),
    );
  }
}

// Helper widget to show network images with loading & error handling
class _NetworkImageWidget extends StatelessWidget {
  final String imageUrl;

  const _NetworkImageWidget({Key? key, required this.imageUrl})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Image.network(
      imageUrl,
      height: 200,
      width: 200,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return const SizedBox(
          height: 200,
          width: 200,
          child: Center(child: CircularProgressIndicator()),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return const SizedBox(
          height: 200,
          width: 200,
          child: Center(
            child: Icon(Icons.broken_image, size: 50, color: Colors.grey),
          ),
        );
      },
    );
  }
}
