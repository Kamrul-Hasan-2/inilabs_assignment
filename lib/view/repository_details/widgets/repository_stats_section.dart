import 'package:flutter/material.dart';
import '../../../model/repository_model.dart';
import '../../../utils/functions.dart';

class RepositoryStatsSection extends StatelessWidget {
  final RepositoryModel repository;

  const RepositoryStatsSection({
    super.key,
    required this.repository,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _StatColumn(
            icon: Icons.star,
            label: 'Stars',
            value: formatNumber(repository.stargazersCount),
            color: Colors.amber,
          ),
          _StatColumn(
            icon: Icons.call_split,
            label: 'Forks',
            value: formatNumber(repository.forksCount),
            color: Colors.blue,
          ),
          _StatColumn(
            icon: Icons.remove_red_eye_outlined,
            label: 'Watchers',
            value: formatNumber(repository.watchersCount),
            color: Colors.green,
          ),
          _StatColumn(
            icon: Icons.bug_report_outlined,
            label: 'Issues',
            value: formatNumber(repository.openIssuesCount),
            color: Colors.red,
          ),
        ],
      ),
    );
  }
}

class _StatColumn extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatColumn({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: 28),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey,
              ),
        ),
      ],
    );
  }
}
