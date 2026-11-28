import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_app/features/Setting/presentation/controller/setting_cubit.dart';

class EditProfileScreen extends StatefulWidget {
  final SettingCubit cubit;

  const EditProfileScreen({Key? key, required this.cubit}) : super(key: key);

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final TextEditingController name;
  late final TextEditingController email;
  late final TextEditingController phone;
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    final p = widget.cubit.getProfile;
    name = TextEditingController(text: p.name);
    email = TextEditingController(text: p.email);
    phone = TextEditingController(text: p.phone);
  }

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    phone.dispose();
    super.dispose();
  }

  String? _required(String? v) =>
      (v == null || v.trim().isEmpty) ? 'This field is required' : null;

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: widget.cubit,
      child: BlocConsumer<SettingCubit, SettingState>(
        listener: (context, state) {
          if (state is UpdateProfileSuccessState) {
            ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Profile updated')));
            Navigator.of(context).pop();
          } else if (state is UpdateProfileErrorState) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.error)));
          }
        },
        builder: (context, state) {
          final loading = state is UpdateProfileLoadingState;
          return Scaffold(
            appBar: AppBar(
              title: const Text('Edit profile'),
              leading: IconButton(
                icon: const Icon(Icons.arrow_back_ios),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            body: Padding(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: formKey,
                child: ListView(
                  children: [
                    TextFormField(
                      controller: name,
                      decoration: const InputDecoration(labelText: 'Name'),
                      validator: _required,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: email,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(labelText: 'Email'),
                      validator: _required,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: phone,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(labelText: 'Phone'),
                      validator: _required,
                    ),
                    const SizedBox(height: 28),
                    ElevatedButton(
                      onPressed: loading
                          ? null
                          : () {
                              if (formKey.currentState!.validate()) {
                                widget.cubit.updateProfile(
                                  name: name.text.trim(),
                                  email: email.text.trim(),
                                  phone: phone.text.trim(),
                                );
                              }
                            },
                      child: loading
                          ? const SizedBox(
                              height: 18,
                              width: 18,
                              child: CircularProgressIndicator(strokeWidth: 2))
                          : const Text('Save'),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
