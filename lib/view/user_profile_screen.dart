import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodel/user_viewmodel.dart';
import 'profile_details_screen.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userVM = Provider.of<UserViewModel>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text("User Profiles"),
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: () => userVM.fetchUsers(),
        child: Builder(builder: (_) {
          if (userVM.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (userVM.error != null) {
            return Center(child: Text(userVM.error!));
          }
          return GridView.builder(
            padding: const EdgeInsets.all(8),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: userVM.users.length,
            itemBuilder: (context, index) {
              final user = userVM.users[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProfileDetailsScreen(detail: user),
                    ),
                  );
                },
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Stack(
                    children: [
                      Hero(
                        tag: user.picture,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            user.picture,
                            width: double.infinity,
                            height: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 10,
                        left: 10,
                        right: 10,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user.name,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 22),
                            ),
                            Text(user.dob, style: const TextStyle(color: Colors.white)),
                            Text(user.location, style: const TextStyle(color: Colors.white)),
                          ],
                        ),
                      ),
                      Positioned(
                        bottom: 25,
                        right: 2,
                        child: IconButton(
                          icon: Icon(
                            user.favorite ? Icons.favorite : Icons.favorite_outline,
                            color: Colors.red,
                          ),
                          onPressed: () => userVM.toggleFavorite(index),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }
}
