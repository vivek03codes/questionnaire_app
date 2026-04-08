import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/models/questionnaire_model.dart';
import '../controllers/questionnaire_controller.dart';

class QuestionnaireScreen extends StatelessWidget {
  const QuestionnaireScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final questionnaire = Get.arguments as QuestionnaireModel;
    final controller = Get.find<QuestionnaireController>();
    return Scaffold(
      appBar: AppBar(title: Text(questionnaire.title)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Obx(
              () => LinearProgressIndicator(
                borderRadius: BorderRadius.circular(100),
                value: controller.selectedAnswers.length / questionnaire.questions.length,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: questionnaire.questions.length,
              itemBuilder: (context, index) {
                final question = questionnaire.questions[index];
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: const Color(0xFFEEF2FF),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                'Q${index + 1}',
                                style: const TextStyle(
                                  color: Color(0xFF3B5BDB),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                question.text,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ...question.options.map(
                          (option) => Obx(
                            () => RadioListTile<String>(
                              value: option,
                              groupValue: controller.selectedAnswers[question.id],
                              onChanged: (value) {
                                if (value != null) {
                                  controller.selectedAnswers[question.id] = value;
                                }
                              },
                              title: Text(option),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 4),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            minimum: const EdgeInsets.all(16),
            child: Obx(
              () => SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: controller.isSubmitting.value
                      ? null
                      : () => controller.submit(questionnaire),
                  child: controller.isSubmitting.value
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Submit'),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
