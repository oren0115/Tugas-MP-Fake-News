import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/news_model.dart';

String _stripHtml(String? html) {
  if (html == null || html.isEmpty) return '-';

  return html
      .replaceAll(RegExp(r'</p>', caseSensitive: false), '\n\n')
      .replaceAll(RegExp(r'<br\s*/?>', caseSensitive: false), '\n')
      .replaceAll(RegExp(r'<[^>]*>'), '')
      .replaceAll(RegExp(r'\n{3,}'), '\n\n')
      .trim();
}

class NewsDetailPage extends StatelessWidget {
  const NewsDetailPage({super.key, required this.news});

  final News news;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Berita')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              news.headline ?? '',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text('Penulis: ${news.author ?? '-'}'),
            Text('Tanggal: ${news.date ?? '-'}'),
            Text('Section: ${news.section ?? '-'}'),
            const SizedBox(height: 16),
            Text('Ringkasan', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(news.abstract ?? '-'),
            const SizedBox(height: 16),
            Text('Isi Berita', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(_stripHtml(news.body)),
            if (news.articleUri != null) ...[
              const SizedBox(height: 16),
              TextButton(
                onPressed: () async {
                  if (await canLaunchUrl(Uri.parse(news.articleUri!))) {
                    await launchUrl(Uri.parse(news.articleUri!));
                  } else {
                    throw 'Could not launch ${news.articleUri}';
                  }
                },
                child: Text('Article URI: ${news.articleUri}'),
              ),
            ],
            if (news.pfdUri != null) ...[
              const SizedBox(height: 8),
              TextButton(
                onPressed: () async {
                  if (await canLaunchUrl(Uri.parse(news.pfdUri!))) {
                    await launchUrl(Uri.parse(news.pfdUri!));
                  } else {
                    throw 'Could not launch ${news.pfdUri}';
                  }
                },
                child: Text('PDF URI: ${news.pfdUri}'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
