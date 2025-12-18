import 'package:dalel_app/features/auth/presentation/cubit/auth_cubit.dart'
    as my_auth;
import 'package:dalel_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_auth_ui/supabase_auth_ui.dart' hide AuthState;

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
                          child: CircleAvatar(
                            radius: 50,
                            backgroundImage: NetworkImage(
                              state.userModel.profilePic,
                            ), // Replace with user image if available
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          state.userModel.name, // Replace with actual user name
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          state
                              .userModel
                              .email, // Replace with actual user email
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          state.userModel.number ??
                              '', // Replace with actual user number
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          state.userModel.address, // Replace with actual user address
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton.icon(
                          onPressed: () {
                            // TODO: Implement edit profile
                          },
                          icon: const Icon(Icons.edit),
                          label: const Text('Edit Profile'),
                        ),
                        // Add more profile details here
                      ],
                    ),
                  ),
                )
              : Container(),
        );
      },
    );
  }
}
