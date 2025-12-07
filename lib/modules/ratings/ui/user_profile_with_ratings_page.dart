import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/rating_controller.dart';
import '../domain/rating.dart';

class UserProfileWithRatingsPage extends StatefulWidget {
  final String userId;
  final String userName;
  final String? userImage;
  final String userType; // 'passenger' ou 'driver'

  const UserProfileWithRatingsPage({
    Key? key,
    required this.userId,
    required this.userName,
    this.userImage,
    required this.userType,
  }) : super(key: key);

  @override
  State<UserProfileWithRatingsPage> createState() =>
      _UserProfileWithRatingsPageState();
}

class _UserProfileWithRatingsPageState
    extends State<UserProfileWithRatingsPage>
    with SingleTickerProviderStateMixin {
  late final RatingController controller = Get.find<RatingController>();
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    await Future.wait([
      controller.fetchUserRatingStats(widget.userId),
      controller.fetchUserRatings(userId: widget.userId),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perfil e Avaliações'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Cabeçalho com foto e info
          _buildProfileHeader(),

          // Tabs
          TabBar(
            controller: _tabController,
            tabs: const [
              Tab(text: 'Estatísticas'),
              Tab(text: 'Avaliações'),
            ],
          ),

          // Tab View
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildStatsTab(),
                _buildRatingsTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade200),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Avatar
          CircleAvatar(
            radius: 60,
            backgroundColor: Colors.grey.shade200,
            backgroundImage: widget.userImage != null
                ? NetworkImage(widget.userImage!)
                : null,
            child: widget.userImage == null
                ? const Icon(Icons.person, size: 60)
                : null,
          ),
          const SizedBox(height: 16),

          // Nome
          Text(
            widget.userName,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),

          // Tipo de usuário
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              widget.userType == 'driver' ? 'Motorista' : 'Passageiro',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
          const SizedBox(height: 16),

          // Rating e count
          Obx(
            () => controller.ratingStats.value != null
                ? _buildRatingRow(controller.ratingStats.value!)
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  Widget _buildRatingRow(RatingStats stats) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Estrelas
        Row(
          children: [
            for (int i = 0; i < 5; i++)
              Icon(
                i < stats.averageRating.toInt()
                    ? Icons.star
                    : Icons.star_border,
                color: Colors.amber,
                size: 20,
              ),
          ],
        ),
        const SizedBox(width: 8),

        // Avaliação
        Text(
          '${stats.averageRating.toStringAsFixed(1)}',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(width: 8),

        // Contagem
        Text(
          '(${stats.totalRatings} avaliações)',
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: Colors.grey,
              ),
        ),
      ],
    );
  }

  Widget _buildStatsTab() {
    return Obx(
      () {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        final stats = controller.ratingStats.value;
        if (stats == null) {
          return const Center(
            child: Text('Nenhuma avaliação disponível'),
          );
        }

        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Card com estatísticas gerais
                _buildStatsCard(stats),
                const SizedBox(height: 24),

                // Distribuição de avaliações
                _buildDistributionChart(stats),
                const SizedBox(height: 24),

                // Tags mais comuns
                if (stats.topTags.isNotEmpty) ...[
                  Text(
                    'Destaques',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 12),
                  _buildTopTags(stats),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatsCard(RatingStats stats) {
    return Card(
      elevation: 0,
      color: Colors.grey.shade50,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Avaliação Média',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            color: Colors.grey,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          stats.averageRating.toStringAsFixed(2),
                          style:
                              Theme.of(context).textTheme.headlineSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: controller.getRatingColor(
                                      stats.averageRating,
                                    ),
                                  ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '/ 5',
                          style:
                              Theme.of(context).textTheme.labelLarge?.copyWith(
                                    color: Colors.grey,
                                  ),
                        ),
                      ],
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        Icons.star,
                        color: Colors.amber,
                        size: 32,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              height: 8,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(4),
              ),
              child: FractionallySizedBox(
                widthFactor:
                    (stats.averageRating / 5).clamp(0.0, 1.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: controller.getRatingColor(stats.averageRating),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              controller.getRatingLabel(stats.averageRating),
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: controller.getRatingColor(stats.averageRating),
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDistributionChart(RatingStats stats) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Distribuição de Avaliações',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 16),
        Column(
          children: [
            for (int star = 5; star >= 1; star--)
              _buildDistributionRow(
                star: star,
                count: stats.ratingDistribution[star.toDouble()] ?? 0,
                total: stats.totalRatings,
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildDistributionRow({
    required int star,
    required int count,
    required int total,
  }) {
    final percentage = total > 0 ? (count / total) : 0.0;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SizedBox(
            width: 40,
            child: Row(
              children: [
                for (int i = 0; i < star; i++)
                  const Icon(Icons.star, size: 14, color: Colors.amber),
              ],
            ),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: percentage,
                minHeight: 8,
                backgroundColor: Colors.grey.shade200,
                valueColor:
                    AlwaysStoppedAnimation<Color>(
                      controller.getRatingColor(star.toDouble()),
                    ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 40,
            child: Text(
              count.toString(),
              textAlign: TextAlign.right,
              style: Theme.of(context).textTheme.labelMedium,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopTags(RatingStats stats) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final tag in stats.topTags.take(5))
          Chip(
            label: Text(tag),
            backgroundColor: Colors.black.withOpacity(0.1),
          ),
      ],
    );
  }

  Widget _buildRatingsTab() {
    return Obx(
      () {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        final ratings = controller.userRatings;
        if (ratings.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.rate_review_outlined,
                  size: 64,
                  color: Colors.grey.shade300,
                ),
                const SizedBox(height: 16),
                Text(
                  'Nenhuma avaliação ainda',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.grey,
                      ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: ratings.length,
          itemBuilder: (context, index) {
            return _buildRatingCard(ratings[index]);
          },
        );
      },
    );
  }

  Widget _buildRatingCard(Rating rating) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cabeçalho com estrelas
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    for (int i = 0; i < 5; i++)
                      Icon(
                        i < rating.rating.toInt()
                            ? Icons.star
                            : Icons.star_border,
                        color: Colors.amber,
                        size: 16,
                      ),
                  ],
                ),
                Text(
                  rating.createdAt.toString().split(' ')[0],
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: Colors.grey,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Comentário
            if (rating.comment.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    rating.comment,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                ],
              ),

            // Tags
            if (rating.tags.isNotEmpty)
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final tag in rating.tags)
                    Chip(
                      label: Text(
                        tag,
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                      padding: EdgeInsets.zero,
                      backgroundColor: Colors.grey.shade100,
                      side: BorderSide(color: Colors.grey.shade300),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
