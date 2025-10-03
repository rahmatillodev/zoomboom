import 'dart:convert';

final class OpenAIConfig {
  static double inputTokenPrice = 0.00000015;
  static double outputTokenPrice = 0.0000006;
  static double searchTokenPrice = 0.0275;

  static const String openAiAPI = 'https://api.openai.com/v1/responses';
  static const String openAiAPIKey = 'YOUR_OPENAI_API_KEY_HERE';

  // Model and instructions for scene analysis
  static const String sceneAnalysisModel = 'gpt-4o-mini-2024-07-18';

  static const String sceneAnalysisInstructions =
      'You are a video scene analysis AI. You will receive a still image extracted from a video scene. Your job is to produce:\n- A rich, detailed visual description of the scene (objects, actions, people, background, colors, lighting, mood).\n- Any visible on-screen text exactly as it appears.\nReturn the result as JSON with keys: '
      "'scene_description'"
      ' and '
      "'visible_text'"
      '.\nDescribe only the given image. DO NOT hallucinate.';

  // JSON schema for structured output
  static const Map<String, dynamic> sceneAnalysisSchema = {
    'format': {
      'type': 'json_schema',
      'name': 'scene_analysis_json',
      'schema': {
        'type': 'object',
        'properties': {
          'scene_description': {
            'type': 'string',
            'description': 'Detailed natural-language description of the scene.'
          },
          'visible_text': {
            'type': 'string',
            'description': 'Exact text found in the image, if any. If none, return an empty string.'
          }
        },
        'required': ['scene_description', 'visible_text'],
        'additionalProperties': false
      }
    }
  };

  // ===== Final video analysis (scenes + transcript) =====
  static const String finalAnalysisModel = 'gpt-4o-mini-2024-07-18';

  static const String finalAnalysisInstructions =
      'You are a video scene analysis AI. You will receive a sequence of detailed scene descriptions extracted every 2 seconds from a video. Your job is to analyze the video holistically and produce:\n- A short, compelling caption for the video.\n- Relevant hashtags that maximize reach.\n- Analytics scores and predictions (virality, CTR, etc.) based on visual appeal, emotional tone, and potential to trend.\n- Improvement suggestions for discovery, engagement, sharing, retention, and conversion.\nOutput must strictly follow the JSON schema below. Never hallucinate numbers — base them on the provided descriptions and realistic estimations.';

  static const Map<String, dynamic> finalAnalysisSchema = {
    'format': {
      'type': 'json_schema',
      'name': 'video_performance_analysis',
      'schema': {
        'type': 'object',
        'properties': {
          'coption': {'type': 'string', 'description': 'Small, catchy caption for the video.'},
          'hastags': {
            'type': 'array',
            'items': {'type': 'string'},
            'description': 'List of hashtags for the video.'
          },
          'analytics': {
            'type': 'object',
            'properties': {
              'virality_potential': {
                'type': 'string',
                'description': 'Number from 0-100 estimating viral potential.'
              },
              'click_rate': {
                'type': 'string',
                'description': 'Percentage from 0-100 representing expected click rate.'
              },
              'trending_sound': {
                'type': 'string',
                'description': 'Score from 0-10 for sound trendiness.'
              },
              'shares': {'type': 'string', 'description': 'Predicted number of shares.'},
              'likes': {'type': 'string', 'description': 'Predicted number of likes.'},
              'views': {'type': 'string', 'description': 'Predicted number of views.'},
              'comments': {'type': 'string', 'description': 'Predicted number of comments.'},
              'comment_score': {
                'type': 'string',
                'description': 'Score from 0-10 for quality of expected comments.'
              },
              'emotional_appeal_score': {
                'type': 'string',
                'description': 'Score from 0-10 for emotional engagement.'
              },
              'shareability_score': {
                'type': 'string',
                'description': 'Score from 0-10 for share likelihood.'
              },
              'save_rate': {
                'type': 'string',
                'description': "Expected save range, e.g., '100,000 to 200,000'."
              },
              'subscriber_growth': {
                'type': 'string',
                'description': "Expected subscriber growth range, e.g., '100,000 to 200,000'."
              },
              'audience_retention': {
                'type': 'string',
                'description': "Expected audience retention percentage, e.g., '10% to 20%'."
              },
              'estimated_watch_time': {
                'type': 'string',
                'description': "Expected watch time range in minutes, e.g., '1 - 3'."
              },
              'avarage_view_duration': {
                'type': 'string',
                'description': "Expected average view duration in seconds, e.g., '3 - 6'."
              },
              'caption_quality': {
                'type': 'string',
                'description': 'Score from 0-10 for caption quality.'
              },
              'cohesion_score': {
                'type': 'string',
                'description': 'Score from 0-10 for overall cohesion of video.'
              },
              'emotional_strength': {
                'type': 'string',
                'description': 'Score from 0-10 for emotional strength.'
              }
            },
            'required': [
              'virality_potential',
              'click_rate',
              'trending_sound',
              'shares',
              'likes',
              'views',
              'comments',
              'comment_score',
              'emotional_appeal_score',
              'shareability_score',
              'save_rate',
              'subscriber_growth',
              'audience_retention',
              'estimated_watch_time',
              'avarage_view_duration',
              'caption_quality',
              'cohesion_score',
              'emotional_strength'
            ],
            'additionalProperties': false
          },
          'improvements': {
            'type': 'object',
            'properties': {
              'discovery': {'type': 'string', 'description': 'Suggestions to improve discovery.'},
              'engagement': {'type': 'string', 'description': 'Suggestions to improve engagement.'},
              'sharing_and_reach': {
                'type': 'string',
                'description': 'Suggestions to improve sharing and reach.'
              },
              'retention': {'type': 'string', 'description': 'Suggestions to improve retention.'},
              'conversion': {'type': 'string', 'description': 'Suggestions to improve conversion.'}
            },
            'required': ['discovery', 'engagement', 'sharing_and_reach', 'retention', 'conversion'],
            'additionalProperties': false
          }
        },
        'required': ['coption', 'hastags', 'analytics', 'improvements'],
        'additionalProperties': false
      }
    }
  };

  /// Build final analysis request combining scenes and transcript.
  /// Scenes should be a list of maps with keys like: index, t_sec, scene_description, visible_text.
  static Map<String, dynamic> buildFinalVideoAnalysisRequest({
    required List<Map<String, dynamic>> scenes,
    required String transcript,
    required String videoTitle,
    required List<String> providedHashtags,
    required String socialApp,
    required String audience,
    required String goal,
    String? customInstructions,
  }) {
    final scenesJson = jsonEncode(scenes);
    final providedHashtagsJson = jsonEncode(providedHashtags);
    return {
      'model': finalAnalysisModel,
      'instructions': customInstructions ?? finalAnalysisInstructions,
      'input': [
        {
          'role': 'user',
          'content': [
            {
              'type': 'input_text',
              'text': 'Analyze the following video scene descriptions and return the required JSON.'
            },
            {'type': 'input_text', 'text': 'SCENES_JSON:\n$scenesJson'},
            {'type': 'input_text', 'text': 'TRANSCRIPT:\n$transcript'},
            {'type': 'input_text', 'text': 'VIDEO_TITLE:\n$videoTitle'},
            {'type': 'input_text', 'text': 'HASHTAGS_PROVIDED:\n$providedHashtagsJson'},
            {'type': 'input_text', 'text': 'PLATFORM:\n$socialApp'},
            {'type': 'input_text', 'text': 'AUDIENCE:\n$audience'},
            {'type': 'input_text', 'text': 'GOAL:\n$goal'}
          ]
        }
      ],
      'text': finalAnalysisSchema,
    };
  }

  /// Build a single-image scene analysis request body.
  /// The [imageDataUri] should be a data URI such as:
  ///   data:image/jpeg;base64,<BASE64_DATA>
  static Map<String, dynamic> buildSceneAnalysisRequest({
    required String imageDataUri,
    String? customInstructions,
  }) {
    return {
      'model': sceneAnalysisModel,
      'instructions': customInstructions ?? sceneAnalysisInstructions,
      'input': [
        {
          'role': 'user',
          'content': [
            {
              'type': 'input_text',
              'text': 'Analyze this image and return JSON with scene_description and visible_text.'
            },
            {
              'type': 'input_image',
              'image_url': imageDataUri,
            }
          ]
        }
      ],
      'text': sceneAnalysisSchema,
    };
  }

  /// Build multiple request bodies, one for each [imageDataUris] entry.
  /// Useful for sending images individually to the API.
  static List<Map<String, dynamic>> buildSceneAnalysisRequests({
    required List<String> imageDataUris,
    String? customInstructions,
  }) {
    return imageDataUris
        .map((uri) => buildSceneAnalysisRequest(
              imageDataUri: uri,
              customInstructions: customInstructions,
            ))
        .toList(growable: false);
  }
}