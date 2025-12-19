import 'dart:io';
import 'package:dalel_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is GetUserSuccessState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('User data loaded successfully')),
          );
        } else if (state is GetUserFailureState) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errorMessage)));
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: const Text('Profile'), centerTitle: true),
          body: state is GetUserLoadingState
              ? CircularProgressIndicator()
              : state is GetUserSuccessState
              ? Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Center(
                    child: ListView(
                      children: [
                        const SizedBox(height: 24),
                        Center(
                          child: context.read<AuthCubit>().profilePic == null
                              ? CircleAvatar(
                                  radius: 50,
                                  backgroundImage: NetworkImage(
                                    state.userModel.profilePic,
                                  ),
                                )
                              : CircleAvatar(
                                  radius: 50,
                                  backgroundImage: FileImage(
                                    File(
                                      context
                                          .read<AuthCubit>()
                                          .profilePic!
                                          .path,
                                    ),
                                  ),
                                ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          state.userModel.name,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          state.userModel.email,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        // If you want to show a phone number, add it to UserModel and API first
                        const SizedBox(height: 8),
                        Text(
                          state.userModel.address['street'] != null
                              ? state.userModel.address['street']
                              : state.userModel.address.toString(),
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton.icon(
                          onPressed: () {
                            ImagePicker()
                                .pickImage(source: ImageSource.gallery)
                                .then(
                                  (value) => context
                                      .read<AuthCubit>()
                                      .uploadProfilePic(value!),
                                );
                          },
                          icon: const Icon(
                            Icons.camera_alt_sharp,
                            color: Colors.white,
                          ),

                          label: const Text('Edit Profile'),
                        ),
                        // Add more profile details here
                      ],
                    ),
                  ),
                )
              : CircleAvatar(
                  backgroundImage: FileImage(
                    File(context.read<AuthCubit>().profilePic!.path),
                  ),
                ),
        );
      },
    );
  }
}
