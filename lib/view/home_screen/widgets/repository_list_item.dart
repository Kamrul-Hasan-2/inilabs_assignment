import 'package:flutter/material.dart';
import '../../../model/repository_model.dart';
import '../../../utils/functions.dart';

class RepositoryListItem extends StatelessWidget {
  final RepositoryModel repository;
  final VoidCallback onTap;

  const RepositoryListItem({
    super.key,
    required this.repository,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      repository.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (repository.private)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'Private',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
              if (repository.description != null) ...[
                const SizedBox(height: 8),
                Text(
                  repository.description!,
                  style: Theme.of(context).textTheme.bodyMedium,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
              const SizedBox(height: 12),
              Wrap(
                spacing: 16,
                runSpacing: 8,
                children: [
                  if (repository.language != null)
                    _LanguageIndicator(language: repository.language!),
                  _IconText(
                    icon: Icons.star_border,
                    text: formatNumber(repository.stargazersCount),
                  ),
                  _IconText(
                    icon: Icons.call_split,
                    text: formatNumber(repository.forksCount),
                  ),
                  Text(
                    'Updated ${formatDate(repository.updatedAt)}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey,
                        ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LanguageIndicator extends StatelessWidget {
  final String language;

  const _LanguageIndicator({required this.language});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: _getLanguageColor(language),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          language,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

class _IconText extends StatelessWidget {
  final IconData icon;
  final String text;

  const _IconText({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16),
        const SizedBox(width: 4),
        Text(
          text,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

Color _getLanguageColor(String language) {
  final colors = {
    'Dart': const Color(0xFF00B4AB),
    'JavaScript': const Color(0xFFF7DF1E),
    'TypeScript': const Color(0xFF3178C6),
    'Python': const Color(0xFF3776AB),
    'Java': const Color(0xFFB07219),
    'Kotlin': const Color(0xFFA97BFF),
    'Swift': const Color(0xFFFA7343),
    'Go': const Color(0xFF00ADD8),
    'Rust': const Color(0xFFDEA584),
    'C++': const Color(0xFFF34B7D),
    'C#': const Color(0xFF178600),
    'Ruby': const Color(0xFF701516),
    'PHP': const Color(0xFF4F5D95),
    'HTML': const Color(0xFFE34C26),
    'CSS': const Color(0xFF563D7C),
  };
  return colors[language] ?? Colors.grey;
}
