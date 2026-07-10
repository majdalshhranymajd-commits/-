import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../config/theme/app_colors.dart';

class AIAssistantScreen extends StatefulWidget {
  final String? subjectId;
  final String? lessonId;

  const AIAssistantScreen({
    Key? key,
    this.subjectId,
    this.lessonId,
  }) : super(key: key);

  @override
  State<AIAssistantScreen> createState() => _AIAssistantScreenState();
}

class _AIAssistantScreenState extends State<AIAssistantScreen> {
  late TextEditingController _messageController;
  final List<Map<String, String>> _messages = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _messageController = TextEditingController();
    _initializeChat();
  }

  void _initializeChat() {
    setState(() {
      _messages.add({
        'role': 'assistant',
        'content': 'مرحباً! أنا مساعدك التعليمي الذكي 🤖\n\nكيف يمكنني مساعدتك اليوم؟ يمكنك:\n• سؤالي عن أي درس\n• طلب شرح مفصل\n• حل المسائل والتمارين\n• الحصول على ملخصات\n• الحصول على تمارين تدريبية'
      });
    });
  }

  void _sendMessage() async {
    if (_messageController.text.isEmpty) return;

    final userMessage = _messageController.text;
    _messageController.clear();

    setState(() {
      _messages.add({
        'role': 'user',
        'content': userMessage,
      });
      _isLoading = true;
    });

    // Simulate AI response (Replace with actual API call)
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _messages.add({
        'role': 'assistant',
        'content':
            'هذه إجابة توضيحية. في التطبيق الفعلي، ستحصل على إجابة من الذكاء الاصطناعي بناءً على سؤالك:\n\n$userMessage\n\nالإجابة مفصلة وسهلة الفهم مع أمثلة عملية.',
      });
      _isLoading = false;
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'المساعد التعليمي الذكي',
          style: GoogleFonts.cairo(
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Messages List
          Expanded(
            child: _messages.isEmpty
                ? Center(
                    child: Text(
                      'لا توجد رسائل بعد',
                      style: GoogleFonts.cairo(),
                    ),
                  )
                : ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                    itemCount: _messages.length,
                    itemBuilder: (context, index) {
                      final message = _messages[index];
                      final isUser = message['role'] == 'user';

                      return Padding(
                        padding: EdgeInsets.only(bottom: 16.h),
                        child: Align(
                          alignment:
                              isUser ? Alignment.centerRight : Alignment.centerLeft,
                          child: Container(
                            padding: EdgeInsets.all(12.r),
                            constraints: BoxConstraints(maxWidth: 280.w),
                            decoration: BoxDecoration(
                              color: isUser
                                  ? AppColors.primary
                                  : AppColors.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(12.r),
                                topRight: Radius.circular(12.r),
                                bottomLeft: Radius.circular(isUser ? 12.r : 0),
                                bottomRight: Radius.circular(isUser ? 0 : 12.r),
                              ),
                            ),
                            child: Text(
                              message['content']!,
                              style: GoogleFonts.cairo(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w400,
                                color: isUser ? Colors.white : AppColors.lightText,
                                height: 1.5,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),

          // Loading indicator
          if (_isLoading)
            Padding(
              padding: EdgeInsets.all(12.r),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 20.w,
                    height: 20.w,
                    child: const CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Text(
                    'جاري الكتابة...',
                    style: GoogleFonts.cairo(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w400,
                      color: AppColors.lightTextSecondary,
                    ),
                  ),
                ],
              ),
            ),

          // Input Field
          Container(
            padding: EdgeInsets.all(12.r),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                top: BorderSide(color: AppColors.borderColor),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: InputDecoration(
                      hintText: 'اسأل سؤالك هنا...',
                      hintStyle: GoogleFonts.cairo(fontSize: 13.sp),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24.r),
                        borderSide: const BorderSide(color: AppColors.borderColor),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24.r),
                        borderSide: const BorderSide(color: AppColors.borderColor),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24.r),
                        borderSide:
                            const BorderSide(color: AppColors.primary, width: 2),
                      ),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 12.h,
                      ),
                    ),
                    maxLines: null,
                  ),
                ),
                SizedBox(width: 8.w),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                  child: IconButton(
                    icon: Icon(
                      Icons.send,
                      size: 20.sp,
                      color: Colors.white,
                    ),
                    onPressed: _isLoading ? null : _sendMessage,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
