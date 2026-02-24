import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:tasky_u/core/services/preferences_maneger.dart';
import 'package:tasky_u/core/theme/theme_controller.dart';
import 'package:tasky_u/screens/user_details_screen.dart';
import 'package:tasky_u/screens/welcome_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String? motivationQuote;
  String? username;
  String? userProfileImagePath;
  File? profileImage;

  @override
  void initState() {
    super.initState();

    _getusername();
    _getmotivationquote();
  }

  void _getusername() async {
    setState(() {
      username = PreferencesManeger().getString("username") ?? "";
      userProfileImagePath = PreferencesManeger().getString("profileImagePath");
    });
  }

  void _getmotivationquote() async {
    setState(() {
      motivationQuote =
          PreferencesManeger().getString("motivationquote") ??
          "One task at a time. One step closer.";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Profile")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    CircleAvatar(
                      backgroundImage: userProfileImagePath != null
                          ? FileImage(File(userProfileImagePath!))
                          : AssetImage("assets/images/Thumbnail.png")
                                as ImageProvider,
                      radius: 50,
                      backgroundColor: Colors.transparent,
                    ),
                    GestureDetector(
                      onTap: () async {
                        showImageSourceDialog(context, (XFile image) {
                          {
                            saveImageToPreferences(image);
                            setState(() {
                              userProfileImagePath = image.path;
                            });
                          }
                        });
                      },
                      child: Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: Theme.of(
                            context,
                          ).colorScheme.secondaryContainer,
                        ),
                        child: Icon(
                          Icons.camera_alt_outlined,
                          color: Theme.of(context).iconTheme.color,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              username ?? "",
              style: Theme.of(
                context,
              ).textTheme.displaySmall!.copyWith(fontSize: 20),
            ),
            const SizedBox(height: 4),
            Text(
              motivationQuote ?? "One task at a time. One step closer.",
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "Profile Info",
                  style: Theme.of(
                    context,
                  ).textTheme.titleMedium!.copyWith(fontSize: 20),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ListTile(
              leading: SvgPicture.asset(
                "assets/images/profile (2).svg",
                colorFilter: ColorFilter.mode(
                  Theme.of(context).iconTheme.color!,
                  BlendMode.srcIn,
                ),
              ),
              title: Text(
                "User Details",
                style: Theme.of(context).textTheme.titleMedium,
              ),
              trailing: Icon(
                Icons.arrow_forward,
                color: Theme.of(context).iconTheme.color!,
              ),
              onTap: () async {
                final bool? result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => UserDetailsScreen(
                      userName: username,
                      motivationQuote: motivationQuote,
                    ),
                  ),
                );
                if (result != null && result) {
                  _getusername();
                  _getmotivationquote();
                }
              },
            ),
            const Divider(color: Color(0xff6E6E6E)),
            ListTile(
              leading: SvgPicture.asset(
                "assets/images/mode.svg",
                colorFilter: ColorFilter.mode(
                  Theme.of(context).iconTheme.color!,
                  BlendMode.srcIn,
                ),
              ),
              title: Text(
                "Dark Mode",
                style: Theme.of(context).textTheme.titleMedium,
              ),
              trailing: ValueListenableBuilder(
                valueListenable: ThemeController.themeNotifier,
                builder: (context, value, child) {
                  return Switch(
                    value: value == ThemeMode.dark,
                    onChanged: (bool value) {
                      ThemeController.toggleTheme();
                    },
                  );
                },
              ),
            ),
            const Divider(color: Color(0xff6E6E6E)),
            ListTile(
              leading: SvgPicture.asset(
                "assets/images/log_out.svg",
                colorFilter: ColorFilter.mode(
                  Theme.of(context).iconTheme.color!,
                  BlendMode.srcIn,
                ),
              ),
              title: Text(
                "Log Out",
                style: Theme.of(context).textTheme.titleMedium,
              ),
              trailing: Icon(
                Icons.arrow_forward,
                color: Theme.of(context).iconTheme.color!,
              ),
              onTap: () async {
                PreferencesManeger().remove("username");
                PreferencesManeger().remove("motivationquote");
                PreferencesManeger().remove("tasks");
                Navigator.pushAndRemoveUntil(
                  // ignore: use_build_context_synchronously
                  context,
                  MaterialPageRoute(builder: (context) => WelcomeScreen()),
                  (Route<dynamic> route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void saveImageToPreferences(XFile image) async {
    final directory = await getApplicationDocumentsDirectory();
    final imagePath = await File(
      image.path,
    ).copy('${directory.path}/${image.name}');
    PreferencesManeger().setString("profileImagePath", imagePath.path);
  }
}

void showImageSourceDialog(
  BuildContext context,
  Function(XFile) selectionFile,
) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return SimpleDialog(
        title: Text("Select Image Source"),
        children: [
          SimpleDialogOption(
            onPressed: () async {
              // ignore: use_build_context_synchronously
              Navigator.pop(context);
              XFile? image = await ImagePicker().pickImage(
                source: ImageSource.camera,
              );
              if (image != null) {
                selectionFile(image);
              }
            },
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(Icons.camera_alt),
                SizedBox(width: 8),
                Text("Camera"),
              ],
            ),
          ),
          SimpleDialogOption(
            onPressed: () async {
              // ignore: use_build_context_synchronously
              Navigator.pop(context);
              XFile? image = await ImagePicker().pickImage(
                source: ImageSource.gallery,
              );
              if (image != null) {
                selectionFile(image);
              }
            },
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(Icons.photo_library),
                SizedBox(width: 8),
                Text("Gallery"),
              ],
            ),
          ),
        ],
      );
    },
  );
}
