import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vaave_assignment/bloc/user_bloc/user_bloc.dart';
import 'package:vaave_assignment/bloc/user_bloc/user_event.dart';
import 'package:vaave_assignment/bloc/user_bloc/user_state.dart';

import 'package:vaave_assignment/services/api_client.dart';

class UserDetailsScreen extends StatelessWidget {
  final int userId;

  const UserDetailsScreen({required this.userId, super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (context) =>
              UserDetailsBloc(ApiClient())..add(LoadUserDetailsEvent(userId)),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('User Details'),
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        ),
        body: BlocBuilder<UserDetailsBloc, UserDetailsState>(
          builder: (context, state) {
            if (state.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state.hasError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 60,
                      color: Colors.red,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Error: ${state.errorMessage ?? 'Unknown error'}',
                      style: const TextStyle(fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context.read<UserDetailsBloc>().add(
                          LoadUserDetailsEvent(userId),
                        );
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            if (state.user != null) {
              final user = state.user!;
              return SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Column(
                          children: [
                            CircleAvatar(
                              radius: 60,
                              backgroundColor:
                                  Theme.of(context).colorScheme.primary,
                              child: Text(
                                user.name.isNotEmpty
                                    ? user.name[0].toUpperCase()
                                    : 'U',
                                style: const TextStyle(
                                  fontSize: 48,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              user.name,
                              style: const TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '@${user.username}',
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),

                      _SectionTitle(title: 'Contact Information'),
                      const SizedBox(height: 12),
                      _InfoCard(
                        children: [
                          _InfoRow(
                            icon: Icons.email,
                            label: 'Email',
                            value: user.email,
                          ),
                          const Divider(height: 24),
                          _InfoRow(
                            icon: Icons.phone,
                            label: 'Phone',
                            value: user.phone,
                          ),
                          const Divider(height: 24),
                          _InfoRow(
                            icon: Icons.language,
                            label: 'Website',
                            value: user.website,
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      if (user.address != null) ...[
                        _SectionTitle(title: 'Address'),
                        const SizedBox(height: 12),
                        _InfoCard(
                          children: [
                            _InfoRow(
                              icon: Icons.home,
                              label: 'Street',
                              value: user.address!.street,
                            ),
                            const Divider(height: 24),
                            _InfoRow(
                              icon: Icons.apartment,
                              label: 'Suite',
                              value: user.address!.suite,
                            ),
                            const Divider(height: 24),
                            _InfoRow(
                              icon: Icons.location_city,
                              label: 'City',
                              value: user.address!.city,
                            ),
                            const Divider(height: 24),
                            _InfoRow(
                              icon: Icons.pin_drop,
                              label: 'Zipcode',
                              value: user.address!.zipcode,
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                      ],

                      if (user.company != null) ...[
                        _SectionTitle(title: 'Company Details'),
                        const SizedBox(height: 12),
                        _InfoCard(
                          children: [
                            _InfoRow(
                              icon: Icons.business,
                              label: 'Company Name',
                              value: user.company!.name,
                            ),
                            const Divider(height: 24),
                            _InfoRow(
                              icon: Icons.lightbulb_outline,
                              label: 'Catch Phrase',
                              value: user.company!.catchPhrase,
                            ),
                            const Divider(height: 24),
                            _InfoRow(
                              icon: Icons.work_outline,
                              label: 'Business',
                              value: user.company!.bs,
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              );
            }

            return const Center(child: Text('No user data available'));
          },
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final List<Widget> children;

  const _InfoCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: children,
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 22, color: Colors.grey[600]),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
