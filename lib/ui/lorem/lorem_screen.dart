import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'lorem_provider.dart';
import '../core/app_drawer.dart';
import '../../routing/app_router.dart';

class LoremScreen extends StatelessWidget {
  const LoremScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LoremProvider>();
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text('Lorem Ipsum'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      drawer: AppDrawer(),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: provider.isLoremLoading
              ? CircularProgressIndicator(color: Colors.white)
              : provider.isLoremError
                  ? Text(
                      'Something went wrong!',
                      style: TextStyle(color: Colors.red, fontSize: 18),
                    )
                  : Text(
                      provider.loremText.isEmpty
                          ? 'Press the button to fetch text'
                          : provider.loremText,
                      style: TextStyle(color: Colors.white, fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.red,
        onPressed: () => context.read<LoremProvider>().fetchLorem(),
        child: Icon(Icons.model_training, color: Colors.white),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        backgroundColor: Colors.black,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          if (index == 0) {
            context.read<AppRouterDelegate>().navigateTo('/');
          } else if (index == 2) {
            context.read<AppRouterDelegate>().navigateTo('/bacon');
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Calculator',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.text_fields),
            label: 'Lorem Ipsum',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.dining),
            label: 'Bacon Ipsum',
          ),
        ],
      ),
    );
  }
}