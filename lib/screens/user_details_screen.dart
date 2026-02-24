import 'package:flutter/material.dart';
import 'package:tasky_u/core/services/preferences_maneger.dart';
import 'package:tasky_u/core/widgets/custom_text_form_field.dart';

class UserDetailsScreen extends StatefulWidget {
  const UserDetailsScreen({
    super.key,
    required this.userName,
    required this.motivationQuote,
  });

  final String? userName;
  final String? motivationQuote;

  @override
  State<UserDetailsScreen> createState() => _UserDetailsScreenState();
}

class _UserDetailsScreenState extends State<UserDetailsScreen> {
  TextEditingController userNameController = TextEditingController();

  final TextEditingController motivationQuoteController =
      TextEditingController();

  final GlobalKey<FormState> _key = GlobalKey();

  @override
  void initState() {
    super.initState();
    userNameController.text = widget.userName ?? "";
    motivationQuoteController.text = widget.motivationQuote ?? "";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("User Details")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SafeArea(
          child: Form(
            key: _key,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextFormField(
                  fieldTittle: "User Name",
                  controller: userNameController,
                  hintText: "",
                  validator: (String? value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Please Enter User Name";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                CustomTextFormField(
                  fieldTittle: "Motivation Quote",
                  controller: motivationQuoteController,
                  hintText: "",
                  maxLines: 5,
                  validator: (String? value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Please Enter Motivation Quote";
                    }
                    return null;
                  },
                ),
                Spacer(),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    fixedSize: Size(MediaQuery.of(context).size.width, 40),
                  ),
                  onPressed: () async {
                    if (_key.currentState!.validate()) {
                      await PreferencesManeger().setString(
                        "username",
                        userNameController.value.text,
                      );
                      await PreferencesManeger().setString(
                        "motivationquote",
                        motivationQuoteController.value.text,
                      );
                      // ignore: use_build_context_synchronously
                      Navigator.of(context).pop(true);
                    }
                  },
                  child: const Text("Save Changes"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
