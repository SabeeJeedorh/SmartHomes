import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'main.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final ImagePicker _picker = ImagePicker();

  String? _profileImage;
  RangeValues _temperatureRange = const RangeValues(20, 28);

  final List<Map<String, dynamic>> fields = [
    {"label": "Smart TV", "icon": Icons.tv},
    {"label": "Router", "icon": Icons.wifi_sharp},
    {"label": "Thermostat", "icon": Icons.thermostat},
    {"label": "Configure New Device", "icon": Icons.add_circle_outline},
  ];

  @override
  void initState() {
    super.initState();
    _loadProfileImage();
  }

  Future<void> _loadProfileImage() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      _profileImage = prefs.getString('profile_image');
    });
  }

  Future<void> _changeProfilePicture() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);

    if (image == null) return;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('profile_image', image.path);

    setState(() {
      _profileImage = image.path;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,

        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Home",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            Text(
              "3 devices available",
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
          ],
        ),

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),

            child: GestureDetector(
              onTap: _changeProfilePicture,

              child: CircleAvatar(
                radius: 20,
                backgroundColor: Colors.grey.shade300,

                backgroundImage: _profileImage != null
                    ? FileImage(File(_profileImage!))
                    : null,

                child: _profileImage == null
                    ? const Icon(Icons.person, color: Colors.blue)
                    : null,
              ),
            ),
          ),
        ],
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const SizedBox(height: 30),

              SizedBox(
                height: 350,

                child: GridView.builder(
                  itemCount: fields.length,
 shrinkWrap: true,
  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,

                    crossAxisSpacing: 12,

                    mainAxisSpacing: 12,

                    childAspectRatio: 1.2,
                  ),

                  itemBuilder: (context, index) {
                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(15),

                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,

                            blurRadius: 8,

                            offset: Offset(0, 4),
                          ),
                        ],
                      ),

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          Icon(
                            fields[index]["icon"],

                            size: 60,

                            color: Colors.blue,
                          ),

                          const SizedBox(height: 15),

                          Text(
                            fields[index]["label"],

                            textAlign: TextAlign.center,

                            style: const TextStyle(
                              fontSize: 16,

                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 35),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  const Text(
                    "Temperature",

                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  Text(
                    "${_temperatureRange.start.round()}°C - ${_temperatureRange.end.round()}°C",

                    style: const TextStyle(
                      fontSize: 26,

                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5),

              Text(
                "Slide to change the temperature",

                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              ),

              RangeSlider(
                values: _temperatureRange,

                min: 10,

                max: 40,

                divisions: 30,

                activeColor: Colors.blue,

                inactiveColor: Colors.blue.shade100,

                labels: RangeLabels(
                  "${_temperatureRange.start.round()}°C",

                  "${_temperatureRange.end.round()}°C",
                ),

                onChanged: (values) {
                  setState(() {
                    _temperatureRange = values;
                  });
                },
              ),
            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,

        onPressed: () {
          Navigator.pushReplacement(
            context,

            MaterialPageRoute(builder: (context) => const SmartHomeApp()),
          );
        },

        child: const Icon(Icons.home, color: Colors.white),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
    );
  }
}

