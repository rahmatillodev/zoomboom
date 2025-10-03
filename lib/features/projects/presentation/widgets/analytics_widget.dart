import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zoom_boom/core/theme/fonts.dart';
import 'package:zoom_boom/features/projects/data/DTOs/response/content_analytics_dto.dart';
import 'package:zoom_boom/features/projects/presentation/widgets/information_container_widget.dart';
import 'package:zoom_boom/features/projects/presentation/widgets/metric_widget.dart';

class AnalyticsWidget extends StatelessWidget {
  final List<ContentAnalyticsDto> analytics;

  const AnalyticsWidget({required this.analytics, super.key});

  String snakeToTitle(String text) {
    return text
        .split('_')
        .map((word) => word.isNotEmpty ? word[0].toUpperCase() + word.substring(1) : word)
        .join(' ');
  }

  @override
  Widget build(BuildContext context) {
    final analyticsMeta = {
      // Discovery
      'virality_potential': {
        'title': 'Virality Potential',
        'description': 'How likely your video is to spread quickly and reach a large audience.',
        'valueType': 'isPercent',
      },

      'click_rate': {
        'title': 'Predicted Click-Through Rate',
        'description': 'How many people will click on your video after seeing the thumbnail.',
        'valueType': 'isPercent',
      },

      'trending_sound': {
        'title': 'Trending-Sound Alignment',
        'description':
            'How well your video’s audio matches with popular or trending sounds right now.',
        'valueType': 'isTen',
      },
      // engagement
      'comment_score': {
        'title': 'Comment-Elicitation Score',
        'description': 'How likely the video is to make people want to comment.',
        'valueType': 'isTen',
      },

      'emotional_appeal_score': {
        'title': 'Emotional Appeal Score',
        'description':
            'How strongly your video makes viewers feel something (funny, sad, inspiring, sad, etc.).',
        'valueType': 'isTen',
      },
      // Shares
      'shareability_score': {
        'title': 'Shareability Score',
        'description': 'How likely viewers are to share your video with others.',
        'valueType': 'isTen',
      },
      'save_rate': {
        'title': 'Predicted Save/Bookmark Rate',
        'description': 'How many viewers are likely to save or bookmark your video to watch later.',
        'valueType': 'isTime',
      },
      'subscriber_growth': {
        'title': 'Predicted Subscriber Growth',
        'description': 'How many new followers or subscribers you might gain from this video.',
        'valueType': 'isTime',
      },

      // retention
      'audience_retention': {
        'title': 'Predicted Audience Retention',
        'description':
            'How long viewers are likely to keep watching your video before dropping off.',
        'valueType': 'isTime',
      },

      'estimated_watch_time': {
        'title': 'Estimated Watch Time',
        'description': 'How much total time viewers are expected to spend watching your video.',
        'valueType': 'isTime',
      },

      'average_view_duration': {
        'title': 'Average View Duration',
        'description': 'The average amount of time a viewer is expected to watch your video.',
        'valueType': 'isTime',
      },

      'caption_quality': {
        'title': 'Caption & Subtitle Quality',
        'description': 'How clear readable and helpful your video text or subtitles are.',
        'valueType': 'isTen',
      },

      'cohesion_score': {
        'title': 'Narrative Cohesion Score',
        'description': 'How clearly and smoothly your story flows from beginning to end.',
        'valueType': 'isTen',
      },

      // Retention
      'emotional_strength': {
        'title': 'Emotional Arc Strength',
        'description':
            'How strongly your video’s story or pacing keeps viewers emotionally engaged.',
        'valueType': 'isTen',
      },

      // Engagement (simple numbers)
      'views': {
        'title': 'Views',
        'description': 'Total views of your video.',
        'valueType': 'int',
      },
      'likes': {
        'title': 'Likes',
        'description': 'Total likes your video received.',
        'valueType': 'int',
      },
      'comments': {
        'title': 'Comments',
        'description': 'Total number of comments.',
        'valueType': 'int',
      },
      'shares': {
        'title': 'Shares',
        'description': 'Total number of shares.',
        'valueType': 'int',
      },
    };
    List<Map<String, String>> addDescriptions(List<ContentAnalyticsDto> metrics) {
      return metrics.map((e) {
        final keyLower = e.key.toLowerCase();
        final meta = analyticsMeta[keyLower] ?? {};
        return {
          'key': snakeToTitle(keyLower),
          'value': e.value,
          'title': meta['title'] ?? '',
          'valueType': meta['valueType'] ?? 'isTime',
          'description':
              meta['description'] ?? 'It seems good because the AI is also involved in this.',
        };
      }).toList();
    }

    final engagementMetrics = analytics
        .where((element) =>
            element.key.toLowerCase() == 'shares' ||
            element.key.toLowerCase() == 'likes' ||
            element.key.toLowerCase() == 'views' ||
            element.key.toLowerCase() == 'comments')
        .toList();

    final discoveryMetrics = addDescriptions(analytics
        .where((e) =>
            e.key.toLowerCase() == 'virality_potential' ||
            e.key.toLowerCase() == 'click_rate' ||
            e.key.toLowerCase() == 'trending_sound')
        .toList());

    final engagementsMetrics = addDescriptions(analytics
        .where((e) => ['comment_score', 'emotional_appeal_score'].contains(e.key.toLowerCase()))
        .toList());

    final sharesMetrics = addDescriptions(analytics
        .where((e) =>
            ['shareability_score', 'save_rate', 'subscriber_growth'].contains(e.key.toLowerCase()))
        .toList());

    final retentionMetrics = addDescriptions(analytics
        .where((e) => ['audience_retention', 'estimated_watch_time', 'average_view_duration']
            .contains(e.key.toLowerCase()))
        .toList());

    final conversionMetrics = addDescriptions(analytics
        .where((e) => ['caption_quality', 'cohesion_score', 'emotional_strength']
            .contains(e.key.toLowerCase()))
        .toList());

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (discoveryMetrics.isNotEmpty) ...[
          24.verticalSpace,
          Text(
            'Discovery',
            style: AppFonts.medium20(font: AppFontFamily.poppins),
          ),
          8.verticalSpace,
          ...discoveryMetrics.map(
            (item) => InformationContainerWidget(
              title: item['title'] ?? '',
              description: item['description'] ?? '',
              value: item['value'] ?? '',
              valueType: item['valueType'] ?? '',
            ),
          ),
        ],
        if (engagementMetrics.isNotEmpty) ...[
          24.verticalSpace,
          MetricWidget(metrics: engagementMetrics),
        ],
        if (engagementsMetrics.isNotEmpty) ...[
          24.verticalSpace,
          ...engagementsMetrics.map(
            (item) => InformationContainerWidget(
              title: item['title'] ?? '',
              description: item['description'] ?? '',
              value: item['value'] ?? '',
              valueType: item['valueType'] ?? '',
            ),
          ),
        ],
        if (sharesMetrics.isNotEmpty) ...[
          24.verticalSpace,
          Text(
            'Sharing & Reach',
            style: AppFonts.medium20(font: AppFontFamily.poppins),
          ),
          8.verticalSpace,
          ...sharesMetrics.map(
            (item) => InformationContainerWidget(
              title: item['title'] ?? '',
              description: item['description'] ?? '',
              value: item['value'] ?? '',
              valueType: item['valueType'] ?? '',
            ),
          ),
        ],
        if (retentionMetrics.isNotEmpty) ...[
          24.verticalSpace,
          Text(
            'Retention',
            style: AppFonts.medium20(font: AppFontFamily.poppins),
          ),
          8.verticalSpace,
          ...retentionMetrics.map(
            (item) => InformationContainerWidget(
              title: item['title'] ?? '',
              description: item['description'] ?? '',
              value: item['value'] ?? '',
              valueType: item['valueType'] ?? '',
            ),
          ),
        ],
        if (conversionMetrics.isNotEmpty) ...[
          24.verticalSpace,
          Text(
            'Conversion',
            style: AppFonts.medium20(font: AppFontFamily.poppins),
          ),
          8.verticalSpace,
          ...conversionMetrics.map(
            (item) => InformationContainerWidget(
              title: item['title'] ?? '',
              description: item['description'] ?? '',
              value: item['value'] ?? '',
              valueType: item['valueType'] ?? '',
            ),
          ),
        ],
      ],
    );
  }
}
