import 'package:flutter/material.dart';
import '../../../model/repository_model.dart';

class RepositoryTopicsSection extends StatelessWidget {
  final RepositoryModel repository;

  const RepositoryTopicsSection({
    super.key,
    required this.repository,
  });

  @override
  Widget build(BuildContext context) {
    if (repository.topics.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [
        const Divider(),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Topics',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: repository.topics.map((topic) {
                  return Chip(
                    label: Text(topic),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
