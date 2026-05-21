import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import '../controllers/character_controller.dart';

import 'character_detail_view.dart';
import 'spells_view.dart';

class CharacterView extends StatelessWidget {
  CharacterView({super.key});

  final controller =
      Get.find<CharacterController>();

  final auth =
      Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Color(0xFFF7F2F7),

      appBar: AppBar(
        backgroundColor: Color(0xFFF7F2F7),

        elevation: 0,

        title: Text(
          "Characters",
          style: TextStyle(
            color: Colors.black,
          ),
        ),

        actions: [

          IconButton(
            onPressed: () {
              auth.logout();
            },

            icon: Icon(
              Icons.logout,
              color: Colors.black,
            ),
          ),
        ],
      ),

      body: Obx(

        () => Padding(

          padding: const EdgeInsets.symmetric(
            horizontal: 10,
          ),

          child: ListView.builder(

            itemCount:
                controller.characters.length,

            itemBuilder: (context, index) {

              final item =
                  controller.characters[index];

              return Card(

                elevation: 2,

                color: Colors.white,

                margin: EdgeInsets.symmetric(
                  vertical: 6,
                ),

                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(12),
                ),

                child: ListTile(

                  contentPadding:
                      EdgeInsets.all(10),

                  leading: ClipRRect(

                    borderRadius:
                        BorderRadius.circular(8),

                    child: Image.network(

                      item['image'] ?? "",

                      width: 50,
                      height: 50,

                      fit: BoxFit.cover,

                      errorBuilder:
                          (context, error, stackTrace) {

                        return Container(
                          width: 50,
                          height: 50,

                          color: Colors.grey[300],

                          child: Icon(Icons.person),
                        );
                      },
                    ),
                  ),

                  title: Text(

                    item['fullName'] ?? "-",

                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  subtitle: Text(
                    item['interpretedBy'] ?? "-",
                  ),

                  onTap: () {

                    Get.to(

                      () => CharacterDetailView(
                        data: item,
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ),

      bottomNavigationBar: Padding(

        padding: const EdgeInsets.all(15),

        child: SizedBox(

          height: 55,

          child: ElevatedButton(

            style: ElevatedButton.styleFrom(

              backgroundColor: Colors.white,

              elevation: 2,

              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(30),
              ),
            ),

            onPressed: () {

              Get.to(() => SpellsView());
            },

            child: Text(

              "Spells",

              style: TextStyle(
                color: Colors.deepPurple,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}