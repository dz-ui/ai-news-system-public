import '../core/http/api_client.dart';
import '../models/insight_answer.dart';

class InsightsRepository {
  InsightsRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<InsightAnswer> ask(String question) async {
    final response = await _apiClient.postJson(
      '/ask',
      payload: {'question': question},
    );
    return InsightAnswer.fromJson(response);
  }
}
