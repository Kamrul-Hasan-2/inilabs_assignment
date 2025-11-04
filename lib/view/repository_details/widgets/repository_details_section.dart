import 'package:flutter/material.dart';
import '../../../model/repository_model.dart';
import '../../../utils/functions.dart';
import 'detail_row.dart';

class RepositoryDetailsSection extends StatelessWidget {
  final RepositoryModel repository;

  const RepositoryDetailsSection({
    super.key,
    required this.repository,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Details',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          
          if (repository.language != null)
            DetailRow(
              icon: Icons.code,
              label: 'Language',
              value: repository.language!,
            ),
          
          DetailRow(
            icon: Icons.storage,
            label: 'Size',
            value: repository.formattedSize,
          ),
          
          if (repository.license != null)
            DetailRow(
              icon: Icons.gavel,
              label: 'License',
              value: repository.license!,
            ),
          
          if (repository.defaultBranch != null)
            DetailRow(
              icon: Icons.account_tree,
              label: 'Default Branch',
              value: repository.defaultBranch!,
            ),
          
          DetailRow(
            icon: Icons.calendar_today,
            label: 'Created',
            value: formatDate(repository.createdAt),
          ),
          
          DetailRow(
            icon: Icons.update,
            label: 'Last Updated',
            value: formatDate(repository.updatedAt),
          ),
          
          if (repository.pushedAt != null)
            DetailRow(
              icon: Icons.push_pin,
              label: 'Last Push',
              value: formatDate(repository.pushedAt),
            ),
          
          DetailRow(
            icon: repository.private ? Icons.lock : Icons.lock_open,
            label: 'Visibility',
            value: repository.private ? 'Private' : 'Public',
          ),
          
          if (repository.fork)
            const DetailRow(
              icon: Icons.call_split,
              label: 'Type',
              value: 'Forked Repository',
            ),
          
          if (repository.archived)
            const DetailRow(
              icon: Icons.archive,
              label: 'Status',
              value: 'Archived',
            ),
        ],
      ),
    );
  }
}
