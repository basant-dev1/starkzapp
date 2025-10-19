import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../model/user_details_model.dart';
import '../viewmodel/user_viewmodel.dart';

class ProfileDetailsScreen extends StatelessWidget {
  final Details detail;
  const ProfileDetailsScreen({super.key, required this.detail});

  @override
  Widget build(BuildContext context) {
    final userVM = Provider.of<UserViewModel>(context);

    return Scaffold(
      body: Stack(
        children: [
          Hero(
            tag: detail.picture,
            child: SizedBox.expand(
              child: Image.network(
                detail.picture,
                fit: BoxFit.cover,
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  IconButton(onPressed: (){},
                      icon: const Icon(Icons.more_vert,color: Colors.white,))
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          "${detail.name}, ${detail.dob}",
                          style: const TextStyle(
                              fontSize: 22, fontWeight: FontWeight.bold),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      IconButton(
                        onPressed: () => userVM.toggleFavoriteByDetail(detail),
                        icon: Icon(
                          detail.favorite
                              ? Icons.favorite
                              : Icons.favorite_outline,
                          color: Colors.red,
                          size: 30,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text("Location",style: TextStyle(fontSize: 17,fontWeight: FontWeight.bold),),
                  Text(
                    detail.location,
                    style: const TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
