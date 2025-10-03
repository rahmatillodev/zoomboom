import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/features/profile/data/DTOs/legal_document_model.dart';

void showLegalDocument(BuildContext context, {required String jsonPath}) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    enableDrag: false,
    useSafeArea: true,
    backgroundColor: AppColors.white,
    builder: (context) => LegalDocumentBottomSheet(
      jsonPath: jsonPath,
    ),
  );
}

class LegalDocumentBottomSheet extends StatelessWidget {
  final String jsonPath;

  const LegalDocumentBottomSheet({
    required this.jsonPath,
    super.key,
  });

  Future<LegalDocumentModel> _loadDocument() async {
    final jsonString = await rootBundle.loadString(jsonPath);
    final jsonMap = json.decode(jsonString) as Map<String, dynamic>;
    return LegalDocumentModel.fromJson(jsonMap);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<LegalDocumentModel>(
      future: _loadDocument(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(
            child: Text('Error loading document: ${snapshot.error}'),
          );
        }

        final document = snapshot.data!;

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    document.title,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              Text(
                'Last Updated: ${document.lastUpdated}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.grey,
                    ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.builder(
                  itemCount: document.sections.length,
                  itemBuilder: (context, index) {
                    final section = document.sections[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            section.heading,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            section.content,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
