import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/constants.dart';
import '../../../../shared/widgets/widgets.dart';

class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  final List<ChatMessage> _messages = [];
  bool _isTyping = false;

  @override
  void initState() {
    super.initState();
    _addBotMessage('Hello! 👋 I\'m your Health Assistant. How can I help you today? You can ask me about:\n\n• Nutrition & Diet\n• Exercise & Fitness\n• Sleep & Recovery\n• Mental Wellness\n• General Health Tips');
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _addBotMessage(String text) {
    setState(() {
      _messages.add(ChatMessage(text: text, isUser: false, time: DateTime.now()));
    });
    _scrollToBottom();
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _sendMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(ChatMessage(text: text, isUser: true, time: DateTime.now()));
      _isTyping = true;
    });
    _messageController.clear();
    _scrollToBottom();

    // Simulate AI response
    await Future.delayed(const Duration(seconds: 2));

    String response = _generateResponse(text);
    
    setState(() {
      _isTyping = false;
    });
    _addBotMessage(response);
  }

  String _generateResponse(String query) {
    final lowerQuery = query.toLowerCase();
    
    if (lowerQuery.contains('water') || lowerQuery.contains('hydration')) {
      return '💧 Great question about hydration!\n\nThe general recommendation is to drink 8 glasses (about 2 liters) of water daily. However, your needs may vary based on:\n\n• Your body weight\n• Physical activity level\n• Climate\n• Overall health\n\nTip: Try to drink a glass of water first thing in the morning and before each meal!';
    } else if (lowerQuery.contains('weight') || lowerQuery.contains('lose') || lowerQuery.contains('diet')) {
      return '⚖️ For healthy weight management:\n\n1. Create a calorie deficit (burn more than you consume)\n2. Eat protein-rich foods\n3. Include fiber in your diet\n4. Stay hydrated\n5. Get enough sleep\n6. Exercise regularly\n\nRemember: Sustainable weight loss is about 0.5-1 kg per week. Crash diets are not recommended!';
    } else if (lowerQuery.contains('sleep') || lowerQuery.contains('rest')) {
      return '😴 Sleep is crucial for health!\n\nRecommendations:\n• Adults need 7-9 hours of sleep\n• Maintain a consistent sleep schedule\n• Avoid screens 1 hour before bed\n• Keep your room cool and dark\n• Limit caffeine after 2 PM\n\nGood sleep improves memory, mood, and immune function!';
    } else if (lowerQuery.contains('exercise') || lowerQuery.contains('workout') || lowerQuery.contains('fitness')) {
      return '🏃 Exercise recommendations:\n\n• 150 minutes of moderate aerobic activity per week\n• Or 75 minutes of vigorous activity\n• Strength training 2+ days per week\n• Include flexibility exercises\n\nStart slow and gradually increase intensity. Consistency is key!';
    } else if (lowerQuery.contains('stress') || lowerQuery.contains('anxiety') || lowerQuery.contains('mental')) {
      return '🧘 Mental wellness tips:\n\n• Practice deep breathing exercises\n• Try meditation for 10 minutes daily\n• Take regular breaks during work\n• Connect with friends and family\n• Limit social media usage\n• Get regular physical activity\n\nRemember: It\'s okay to seek professional help when needed!';
    } else if (lowerQuery.contains('heart') || lowerQuery.contains('blood pressure')) {
      return '❤️ Heart health tips:\n\n• Maintain a healthy weight\n• Exercise regularly\n• Eat a balanced diet low in sodium\n• Limit alcohol consumption\n• Don\'t smoke\n• Manage stress\n• Monitor your blood pressure regularly\n\nNormal BP: Less than 120/80 mmHg';
    } else {
      return '🤔 That\'s an interesting question! While I can provide general health information, for specific medical advice, please consult with a healthcare professional.\n\nIs there anything else I can help you with? You can ask about:\n• Nutrition\n• Exercise\n• Sleep\n• Stress management\n• General wellness tips';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SafeArea(
      child: Column(
        children: [
          const CustomAppBar(title: AppStrings.healthAssistant, showBackButton: false),
          
          // Chat Messages
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(AppSizes.paddingL),
              itemCount: _messages.length + (_isTyping ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == _messages.length && _isTyping) {
                  return _buildTypingIndicator(isDark);
                }
                return _buildMessageBubble(_messages[index], isDark);
              },
            ),
          ),

          // Quick Actions
          SizedBox(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingL),
              children: [
                _buildQuickAction('💧 Hydration tips', isDark),
                _buildQuickAction('🏃 Exercise advice', isDark),
                _buildQuickAction('😴 Sleep better', isDark),
                _buildQuickAction('🧘 Reduce stress', isDark),
              ],
            ),
          ).animate().fadeIn(duration: 500.ms),

          const SizedBox(height: 12),

          // Input Field
          Container(
            padding: const EdgeInsets.all(AppSizes.paddingL),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppSizes.radiusXXL),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkCard.withOpacity(0.8) : AppColors.lightSurface.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(AppSizes.radiusXXL),
                    border: Border.all(color: isDark ? AppColors.darkDivider : AppColors.lightDivider),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _messageController,
                          decoration: InputDecoration(
                            hintText: AppStrings.typeMessage,
                            hintStyle: TextStyle(fontFamily: 'Poppins', color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary),
                            border: InputBorder.none,
                          ),
                          style: TextStyle(fontFamily: 'Poppins', color: isDark ? AppColors.darkText : AppColors.lightText),
                          onSubmitted: (_) => _sendMessage(),
                        ),
                      ),
                      GestureDetector(
                        onTap: _sendMessage,
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: const BoxDecoration(gradient: AppColors.primaryGradient, shape: BoxShape.circle),
                          child: const Icon(Icons.send_rounded, color: Colors.white, size: 20),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(ChatMessage message, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: message.isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!message.isUser) ...[
            Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(gradient: AppColors.primaryGradient, shape: BoxShape.circle),
              child: const Icon(Icons.smart_toy_rounded, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(AppSizes.paddingL),
              decoration: BoxDecoration(
                gradient: message.isUser ? AppColors.primaryGradient : null,
                color: message.isUser ? null : (isDark ? AppColors.darkCard : AppColors.lightSurface),
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(AppSizes.radiusXL),
                  topRight: const Radius.circular(AppSizes.radiusXL),
                  bottomLeft: Radius.circular(message.isUser ? AppSizes.radiusXL : 4),
                  bottomRight: Radius.circular(message.isUser ? 4 : AppSizes.radiusXL),
                ),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))],
              ),
              child: Text(
                message.text,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: AppSizes.fontM,
                  color: message.isUser ? Colors.white : (isDark ? AppColors.darkText : AppColors.lightText),
                  height: 1.5,
                ),
              ),
            ),
          ),
          if (message.isUser) const SizedBox(width: 8),
        ],
      ),
    ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.1, end: 0);
  }

  Widget _buildTypingIndicator(bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(gradient: AppColors.primaryGradient, shape: BoxShape.circle),
            child: const Icon(Icons.smart_toy_rounded, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.all(AppSizes.paddingL),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : AppColors.lightSurface,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(AppSizes.radiusXL),
                topRight: Radius.circular(AppSizes.radiusXL),
                bottomLeft: Radius.circular(4),
                bottomRight: Radius.circular(AppSizes.radiusXL),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(3, (index) {
                return Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  decoration: BoxDecoration(color: AppColors.primaryGradientStart.withOpacity(0.5), shape: BoxShape.circle),
                ).animate(onPlay: (c) => c.repeat()).fadeIn(delay: Duration(milliseconds: index * 200)).fadeOut(delay: Duration(milliseconds: 600 + index * 200));
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAction(String text, bool isDark) {
    return GestureDetector(
      onTap: () {
        _messageController.text = text.substring(3);
        _sendMessage();
      },
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : AppColors.lightSurface,
          borderRadius: BorderRadius.circular(AppSizes.radiusCircular),
          border: Border.all(color: AppColors.primaryGradientStart.withOpacity(0.3)),
        ),
        child: Text(text, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontS, color: isDark ? AppColors.darkText : AppColors.lightText)),
      ),
    );
  }
}

class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime time;

  ChatMessage({required this.text, required this.isUser, required this.time});
}
