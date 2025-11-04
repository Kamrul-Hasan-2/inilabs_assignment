import 'package:flutter/material.dart';
import '../../../model/repository_model.dart';
import '../../../utils/functions.dart';

class RepositoryGridItem extends StatelessWidget {
  final RepositoryModel repository;
  final VoidCallback onTap;

  const RepositoryGridItem({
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
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                repository.name,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              if (repository.description != null)
                Expanded(
                  child: Text(
                    repository.description!,
                    style: Theme.of(context).textTheme.bodySmall,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                )
              else
                const Spacer(),
              const SizedBox(height: 8),
              if (repository.language != null)
                _LanguageIndicator(language: repository.language!),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.star_border, size: 14),
                  const SizedBox(width: 2),
                  Text(
                    formatNumber(repository.stargazersCount),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.call_split, size: 14),
                  const SizedBox(width: 2),
                  Text(
                    formatNumber(repository.forksCount),
                    style: Theme.of(context).textTheme.bodySmall,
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
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: _getLanguageColor(language),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            language,
            style: Theme.of(context).textTheme.bodySmall,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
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
