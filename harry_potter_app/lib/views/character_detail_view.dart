import 'package:flutter/material.dart';

class CharacterDetailView extends StatelessWidget {

  final dynamic data;

  const CharacterDetailView({
    super.key,
    required this.data,
  });

  Widget infoTile(
    String title,
    String value,
  ) {

    return Card(

      child: ListTile(
        title: Text(title),

        subtitle: Text(
          value.isEmpty ? "-" : value,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text(
          data['fullName'] ?? "-",
        ),
      ),

      body: SingleChildScrollView(

        padding: EdgeInsets.all(20),

        child: Column(

          children: [

            ClipRRect(

              borderRadius:
                  BorderRadius.circular(10),

              child: Image.network(

                data['image'] ?? "",

                height: 350,

                fit: BoxFit.cover,

                errorBuilder:
                    (context, error, stackTrace) {

                  return Icon(
                    Icons.person,
                    size: 100,
                  );
                },
              ),
            ),

            SizedBox(height: 20),

            Text(
              data['fullName'] ?? "-",

              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 20),

            infoTile(
              "Nickname",
              data['nickname']?.toString() ?? "-",
            ),

            infoTile(
              "House",
              data['hogwartsHouse']?.toString() ?? "-",
            ),

            infoTile(
              "Actor",
              data['interpretedBy']?.toString() ?? "-",
            ),

            infoTile(
              "Birthdate",
              data['birthdate']?.toString() ?? "-",
            ),

            infoTile(
              "Children",
              data['children']?.toString() ?? "-",
            ),

            infoTile(
              "Nationality",
              data['nationality']?.toString() ?? "-",
            ),
          ],
        ),
      ),
    );
  }
}