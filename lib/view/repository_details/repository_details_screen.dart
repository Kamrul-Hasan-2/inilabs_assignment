import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../model/repository_model.dart';
import 'widgets/repository_header.dart';
import 'widgets/repository_stats_section.dart';
import 'widgets/repository_details_section.dart';
import 'widgets/repository_topics_section.dart';
import 'widgets/repository_url_section.dart';

class RepositoryDetailsScreen extends StatefulWidget {
  final RepositoryModel repository;

  const RepositoryDetailsScreen({
    super.key,
    required this.repository,
  });

  @override
  State<RepositoryDetailsScreen> createState() => _RepositoryDetailsScreenState();
}

class _RepositoryDetailsScreenState extends State<RepositoryDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Repository Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.open_in_browser),
            onPressed: () async {
              final repo = widget.repository;
              final uri = Uri.parse(repo.htmlUrl);
              if (await canLaunchUrl(uri)) {
                await launchUrl(uri, mode: LaunchMode.externalApplication);
              }
            },
            tooltip: 'Open in Browser',
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            RepositoryHeader(repository: widget.repository),
            
            // Stats Section
            RepositoryStatsSection(repository: widget.repository),
            
            // Details Section
            RepositoryDetailsSection(repository: widget.repository),
            
            // Topics Section
            RepositoryTopicsSection(repository: widget.repository),
            
            // URL Section
            RepositoryUrlSection(url: widget.repository.htmlUrl),
            
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
