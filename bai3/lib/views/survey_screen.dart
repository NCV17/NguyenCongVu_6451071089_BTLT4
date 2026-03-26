import 'package:flutter/material.dart';
import '../models/survey_model.dart';
import '../utils/app_constants.dart';
import '../widget/custom_text_field.dart';

class SurveyScreen extends StatefulWidget {
  const SurveyScreen({super.key});

  @override
  State<SurveyScreen> createState() => _SurveyScreenState();
}

class _SurveyScreenState extends State<SurveyScreen> {
  final List<Interest> interests = [
    Interest(name: 'Phim ảnh', englishName: 'Movies', icon: Icons.movie),
    Interest(name: 'Thể thao', englishName: 'Sports', icon: Icons.public),
    Interest(name: 'Âm nhạc', englishName: 'Music', icon: Icons.music_note),
    Interest(name: 'Du lịch', englishName: 'Travel', icon: Icons.luggage),
  ];

  SatisfactionLevel _satisfactionLevel = SatisfactionLevel.satisfied;
  final TextEditingController _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Default selection based on mockup
    interests[0].isSelected = true;
    interests[1].isSelected = true;
    interests[2].isSelected = true;
    interests[3].isSelected = true;
  }

  void _submitSurvey() {
    bool hasSelectedInterest = interests.any((interest) => interest.isSelected);
    
    if (!hasSelectedInterest) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: BorderSide(color: Colors.red.shade100, width: 1),
          ),
          margin: const EdgeInsets.all(16),
          content: Row(
            children: [
              Container(
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                padding: const EdgeInsets.all(2),
                child: const Icon(Icons.priority_high, color: Colors.white, size: 16),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Text(
                    'Validate',
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    'Bạn phải chọn ít nhất 1 sở thích',
                    style: TextStyle(color: Colors.red),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    } else {
      // Success case
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Gửi khảo sát thành công!'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appTitle),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // MSSV
            const Center(
              child: Text(
                AppConstants.studentId,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),
            const SizedBox(height: 20),
            
            // Interests Section
            const Text(
              'SỞ THÍCH (INTERESTS)',
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black54),
            ),
            const SizedBox(height: 8),
            Card(
              elevation: 0,
              margin: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: BorderSide(color: Colors.grey.shade300),
              ),
              child: Column(
                children: interests.map((interest) {
                  return CheckboxListTile(
                    title: Row(
                      children: [
                        Icon(interest.icon, color: Colors.grey, size: 20),
                        const SizedBox(width: 12),
                        Text('${interest.name} (${interest.englishName})', style: const TextStyle(fontSize: 14)),
                      ],
                    ),
                    value: interest.isSelected,
                    activeColor: Colors.blue,
                    onChanged: (bool? value) {
                      setState(() {
                        interest.isSelected = value ?? false;
                      });
                    },
                    controlAffinity: ListTileControlAffinity.trailing,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                    dense: true,
                  );
                }).toList(),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Satisfaction Section
            const Text(
              'MỨC ĐỘ HÀI LÒNG (SATISFACTION LEVEL)',
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black54),
            ),
            const SizedBox(height: 8),
            Card(
              elevation: 0,
              margin: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: BorderSide(color: Colors.grey.shade300),
              ),
              child: Column(
                children: SatisfactionLevel.values.map((level) {
                  return RadioListTile<SatisfactionLevel>(
                    title: Row(
                      children: [
                        Icon(level.icon, color: Colors.grey, size: 20),
                        const SizedBox(width: 12),
                        Text(level.name, style: const TextStyle(fontSize: 14)),
                      ],
                    ),
                    value: level,
                    activeColor: Colors.blue,
                    groupValue: _satisfactionLevel,
                    onChanged: (SatisfactionLevel? value) {
                      setState(() {
                        _satisfactionLevel = value!;
                      });
                    },
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                    dense: true,
                  );
                }).toList(),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Additional Notes
            const Text(
              'GHI CHÚ THÊM (ADDITIONAL NOTES)',
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black54),
            ),
            const SizedBox(height: 8),
            CustomTextField(
              controller: _notesController,
              hintText: 'Ghi chú thêm...',
            ),
            
            const SizedBox(height: 32),
            
            // Submit Button
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _submitSurvey,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                child: const Text(
                  'Gửi Khảo Sát',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
