import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../models/chat_response.dart';

part 'chatbot_api.g.dart';

@RestApi(baseUrl: ";http://localhost:8000")
abstract class ChatbotApi {
  factory ChatbotApi(Dio dio, {String baseUrl}) = _ChatbotApi;

  @POST("/chat")
  Future<ChatResponse> sendMessage(
      @Body() Map<String, dynamic> body,
      );
}
