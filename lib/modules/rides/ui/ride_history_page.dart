import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/ride_controller.dart';
import '../domain/ride.dart';

class RideHistoryPage extends StatefulWidget {
  final String userId;
  final String userType; // 'passenger' ou 'driver'

  const RideHistoryPage({
    Key? key,
    required this.userId,
    required this.userType,
  }) : super(key: key);

  @override
  State<RideHistoryPage> createState() => _RideHistoryPageState();
}

class _RideHistoryPageState extends State<RideHistoryPage>
    with SingleTickerProviderStateMixin {
  late final RideController controller = Get.find<RideController>();
  late TabController _tabController;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadInitialData();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _loadInitialData() {
    controller.loadRideHistory(
      userId: widget.userId,
      userType: widget.userType,
    );
    controller.loadStatistics(
      userId: widget.userId,
      userType: widget.userType,
    );
  }

  void _onScroll() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      controller.loadNextPage(widget.userId, widget.userType);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Histórico de Corridas'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Tabs
          TabBar(
            controller: _tabController,
            tabs: const [
              Tab(text: 'Corridas'),
              Tab(text: 'Estatísticas'),
            ],
          ),
          // Tab View
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildRidesTab(),
                _buildStatsTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRidesTab() {
    return Column(
      children: [
        // Filtros
        _buildFilters(),
        // Lista de corridas
        Expanded(
          child: Obx(
            () {
              if (controller.isLoading.value && controller.rides.isEmpty) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              if (controller.errorMessage.isNotEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error, size: 48, color: Colors.red),
                      const SizedBox(height: 16),
                      Text(controller.errorMessage.value),
                    ],
                  ),
                );
              }

              if (controller.rides.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.history,
                        size: 48,
                        color: Colors.grey.shade300,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Nenhuma corrida encontrada',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(color: Colors.grey),
                      ),
                    ],
                  ),
                );
              }

              return ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.all(12),
                itemCount: controller.rides.length +
                    (controller.isLoading.value ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == controller.rides.length) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: CircularProgressIndicator(),
                      ),
                    );
                  }

                  return _buildRideCard(controller.rides[index]);
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFilters() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          // Filtro Status
          _buildFilterChip(
            label: controller.selectedStatus.value == 'all'
                ? 'Status'
                : controller.selectedStatus.value,
            onTap: () => _showStatusFilter(),
          ),
          const SizedBox(width: 8),

          // Filtro Tipo
          _buildFilterChip(
            label: controller.selectedRideType.value == 'all'
                ? 'Tipo'
                : controller.selectedRideType.value,
            onTap: () => _showRideTypeFilter(),
          ),
          const SizedBox(width: 8),

          // Filtro Data
          _buildFilterChip(
            label: controller.startDate.value != null
                ? 'Data'
                : 'Data',
            onTap: () => _showDateFilter(),
          ),
          const SizedBox(width: 8),

          // Limpar filtros
          if (controller.selectedStatus.value != 'all' ||
              controller.selectedRideType.value != 'all' ||
              controller.startDate.value != null)
            GestureDetector(
              onTap: () {
                controller.clearFilters();
                _loadInitialData();
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.red),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.clear, size: 16, color: Colors.red),
                    SizedBox(width: 4),
                    Text(
                      'Limpar',
                      style: TextStyle(color: Colors.red, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildFilterChip({
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Text(
              label,
              style: const TextStyle(fontSize: 12),
            ),
            const SizedBox(width: 4),
            const Icon(Icons.expand_more, size: 16),
          ],
        ),
      ),
    );
  }

  void _showStatusFilter() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('Todas'),
              onTap: () {
                controller.setStatusFilter('all');
                controller.loadRideHistory(
                  userId: widget.userId,
                  userType: widget.userType,
                );
                Get.back();
              },
            ),
            ListTile(
              title: const Text('Concluídas'),
              onTap: () {
                controller.setStatusFilter('completed');
                controller.loadRideHistory(
                  userId: widget.userId,
                  userType: widget.userType,
                );
                Get.back();
              },
            ),
            ListTile(
              title: const Text('Canceladas'),
              onTap: () {
                controller.setStatusFilter('cancelled');
                controller.loadRideHistory(
                  userId: widget.userId,
                  userType: widget.userType,
                );
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showRideTypeFilter() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final type in ['all', 'UberX', 'Premier', 'Moto', 'Eats'])
              ListTile(
                title: Text(type == 'all' ? 'Todos' : type),
                onTap: () {
                  controller.setRideTypeFilter(type);
                  controller.loadRideHistory(
                    userId: widget.userId,
                    userType: widget.userType,
                  );
                  Get.back();
                },
              ),
          ],
        ),
      ),
    );
  }

  void _showDateFilter() {
    // Implementar date range picker
  }

  Widget _buildRideCard(Ride ride) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      color: Colors.white,
      child: InkWell(
        onTap: () {
          controller.loadRideDetails(ride.id);
          Get.toNamed('/ride-details', arguments: ride.id);
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Cabeçalho
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              controller.getRideTypeIcon(ride.rideType),
                              color:
                                  controller.getRideTypeColor(ride.rideType),
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              ride.rideType,
                              style: Theme.of(context)
                                  .textTheme
                                  .labelLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          ride.startTime
                              .toString()
                              .split(' ')[0],
                          style: Theme.of(context)
                              .textTheme
                              .labelSmall
                              ?.copyWith(
                                color: Colors.grey,
                              ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: controller.getStatusColor(ride.status)
                          .withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      ride.statusDisplay,
                      style:
                          Theme.of(context).textTheme.labelSmall?.copyWith(
                                color:
                                    controller.getStatusColor(ride.status),
                                fontWeight: FontWeight.bold,
                              ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Localização
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.location_on,
                    size: 16,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          ride.pickupLocation,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                        const SizedBox(height: 4),
                        Container(
                          width: 24,
                          height: 1,
                          color: Colors.grey.shade300,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          ride.dropoffLocation,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Footer com distância, tempo e valor
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildInfoBadge(
                    icon: Icons.route,
                    label: '${ride.distance.toStringAsFixed(1)} km',
                  ),
                  _buildInfoBadge(
                    icon: Icons.schedule,
                    label: '${ride.duration.toStringAsFixed(0)} min',
                  ),
                  _buildInfoBadge(
                    icon: Icons.attach_money,
                    label: 'R\$ ${ride.amount.toStringAsFixed(2)}',
                    isPrice: true,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoBadge({
    required IconData icon,
    required String label,
    bool isPrice = false,
  }) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey.shade500),
        const SizedBox(width: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: isPrice ? Colors.green : Colors.grey,
                fontWeight: isPrice ? FontWeight.bold : FontWeight.normal,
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

        if (controller.statistics.isEmpty) {
          return const Center(
            child: Text('Nenhuma estatística disponível'),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _buildStatCard(
                title: 'Total de Corridas',
                value: controller.statistics['totalRides'].toString(),
                icon: Icons.directions_car,
              ),
              const SizedBox(height: 12),
              _buildStatCard(
                title: 'Ganhos Totais',
                value: controller.getStatisticValue('totalEarnings',
                    format: 'currency'),
                icon: Icons.attach_money,
              ),
              const SizedBox(height: 12),
              _buildStatCard(
                title: 'Distância Total',
                value: controller.getStatisticValue('totalDistance',
                    format: 'distance'),
                icon: Icons.route,
              ),
              const SizedBox(height: 12),
              _buildStatCard(
                title: 'Taxa de Conclusão',
                value: controller.getStatisticValue('completionRate',
                    format: 'percentage'),
                icon: Icons.check_circle,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
  }) {
    return Card(
      elevation: 0,
      color: Colors.grey.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: Colors.grey,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  value,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
            Icon(icon, size: 32, color: Colors.black.withOpacity(0.1)),
          ],
        ),
      ),
    );
  }
}
