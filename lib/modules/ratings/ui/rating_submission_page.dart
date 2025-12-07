import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/rating_controller.dart';
import '../domain/rating.dart';

class RatingSubmissionPage extends StatefulWidget {
  final String rideId;
  final String toUserId;
  final String userName;
  final String? userImage;

  const RatingSubmissionPage({
    Key? key,
    required this.rideId,
    required this.toUserId,
    required this.userName,
    this.userImage,
  }) : super(key: key);

  @override
  State<RatingSubmissionPage> createState() => _RatingSubmissionPageState();
}

class _RatingSubmissionPageState extends State<RatingSubmissionPage> {
  late final RatingController controller = Get.find<RatingController>();
  final TextEditingController _commentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    controller.resetForm();
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Avaliar Usuário'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Foto e nome do usuário
              _buildUserSection(),
              const SizedBox(height: 32),

              // Seletor de estrelas
              _buildStarRating(),
              const SizedBox(height: 24),

              // Avaliação em texto
              Obx(
                () => Text(
                  controller.getRatingLabel(controller.selectedRating.value),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: controller.getRatingColor(
                          controller.selectedRating.value,
                        ),
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
              const SizedBox(height: 32),

              // Campo de comentário
              _buildCommentField(),
              const SizedBox(height: 24),

              // Tags
              _buildTagSelection(),
              const SizedBox(height: 32),

              // Mensagem de erro
              Obx(
                () => controller.errorMessage.isNotEmpty
                    ? Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.red.shade50,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.red),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.error, color: Colors.red),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  controller.errorMessage.value,
                                  style: const TextStyle(color: Colors.red),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : const SizedBox.shrink(),
              ),

              // Mensagem de sucesso
              Obx(
                () => controller.successMessage.isNotEmpty
                    ? Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.green.shade50,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.green),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.check_circle,
                                  color: Colors.green),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  controller.successMessage.value,
                                  style: const TextStyle(color: Colors.green),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : const SizedBox.shrink(),
              ),

              // Botão enviar
              _buildSubmitButton(),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUserSection() {
    return Column(
      children: [
        // Avatar
        CircleAvatar(
          radius: 50,
          backgroundColor: Colors.grey.shade200,
          backgroundImage: widget.userImage != null
              ? NetworkImage(widget.userImage!)
              : null,
          child: widget.userImage == null
              ? const Icon(Icons.person, size: 50)
              : null,
        ),
        const SizedBox(height: 16),
        // Nome
        Text(
          widget.userName,
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ],
    );
  }

  Widget _buildStarRating() {
    return Column(
      children: [
        Text(
          'Qual foi sua experiência?',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 24),
        Obx(
          () => Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (int i = 1; i <= 5; i++)
                GestureDetector(
                  onTap: () => controller.setRating(i.toDouble()),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Icon(
                      controller.selectedRating.value >= i
                          ? Icons.star
                          : Icons.star_border,
                      size: 48,
                      color: controller.selectedRating.value >= i
                          ? Colors.amber
                          : Colors.grey,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCommentField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Obx(
          () => Text(
            controller.selectedRating.value < 4.0
                ? 'Comentário (obrigatório)'
                : 'Comentário (opcional)',
            style: Theme.of(context).textTheme.labelLarge,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _commentController,
          maxLines: 4,
          minLines: 3,
          maxLength: 500,
          onChanged: (value) => controller.setComment(value),
          decoration: InputDecoration(
            hintText: 'Compartilhe sua experiência...',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            counterText: '',
            contentPadding: const EdgeInsets.all(16),
          ),
        ),
      ],
    );
  }

  Widget _buildTagSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Destaque positivo (opcional)',
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: 12),
        Obx(
          () => Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final tag in RatingController.defaultTags)
                FilterChip(
                  label: Text(tag),
                  selected: controller.selectedTags.contains(tag),
                  onSelected: (selected) {
                    controller.toggleTag(tag);
                  },
                  selectedColor: Colors.black.withOpacity(0.1),
                  labelStyle: TextStyle(
                    color: controller.selectedTags.contains(tag)
                        ? Colors.black
                        : Colors.grey,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSubmitButton() {
    return Obx(
      () => SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: controller.isSubmitting.value
              ? null
              : () => _handleSubmit(),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            backgroundColor: Colors.black,
            disabledBackgroundColor: Colors.grey,
          ),
          child: controller.isSubmitting.value
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor:
                        AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
              : const Text(
                  'Enviar Avaliação',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
        ),
      ),
    );
  }

  Future<void> _handleSubmit() async {
    final success = await controller.submitRating(
      rideId: widget.rideId,
      toUserId: widget.toUserId,
    );

    if (success && mounted) {
      // Aguardar 1.5 segundos antes de voltar
      await Future.delayed(const Duration(milliseconds: 1500));
      Get.back(result: true);
    }
  }
}
