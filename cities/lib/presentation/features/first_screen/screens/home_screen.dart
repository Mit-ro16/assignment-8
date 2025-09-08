import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:auto_route/auto_route.dart';

import 'package:cities/core/navigation/routes/app_router.gr.dart'; // import generated routes

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController countryController = TextEditingController();
  final TextEditingController postCodeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Cities",
          style: GoogleFonts.poppins(
            color: const Color.fromARGB(255, 61, 132, 183),
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            const SizedBox(height: 30),
            Text(
              "Welcome!!",
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            Image.network(
              "https://www.shutterstock.com/image-photo/business-bay-dubai-night-600nw-2476138621.jpg",
            ),
            const SizedBox(height: 50),
            TextField(
              controller: countryController,
              decoration: InputDecoration(
                hintText: "Enter country code (ex: us)",
                hintStyle: GoogleFonts.poppins(),
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: postCodeController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Enter postal code",
                hintStyle: GoogleFonts.poppins(),
                border: const OutlineInputBorder(),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  final country = countryController.text.trim();
                  final postalCode = postCodeController.text.trim();

                  if (country.isNotEmpty && postalCode.isNotEmpty) {
                    context.pushRoute(
                      DetailsRoute(country: country, postalCode: postalCode),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Please enter both values")),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 61, 132, 183),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  "Find City",
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
