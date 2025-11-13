import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:wms_mobile/providers/auth_provider.dart';
import 'package:wms_mobile/providers/dashboard_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch dashboard data when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<DashboardProvider>().fetchDashboardData();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final dashboardProvider = context.watch<DashboardProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('WMS Dashboard'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: dashboardProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Welcome section with user name
                    Text(
                      'Welcome, ${authProvider.user?.name ?? 'User'}',
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Manage your inventory efficiently',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 32),

                    // Dashboard metrics
                    if (dashboardProvider.hasData) ...[
                      Text(
                        'Dashboard',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 16),
                      GridView.count(
                        crossAxisCount: 2,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: 1.2,
                        children: [
                          _buildMetricCard(
                            context,
                            label: 'Total Items',
                            value: dashboardProvider.data!.totalItems.toString(),
                            icon: Icons.inventory_2,
                            color: Colors.blue,
                          ),
                          _buildMetricCard(
                            context,
                            label: 'Low Stock',
                            value: dashboardProvider.data!.lowStockItems.toString(),
                            icon: Icons.warning,
                            color: Colors.orange,
                          ),
                          _buildMetricCard(
                            context,
                            label: 'Total Orders',
                            value: dashboardProvider.data!.totalOrders.toString(),
                            icon: Icons.local_shipping,
                            color: Colors.green,
                          ),
                          _buildMetricCard(
                            context,
                            label: 'Pending',
                            value: dashboardProvider.data!.pendingOrders.toString(),
                            icon: Icons.hourglass_bottom,
                            color: Colors.red,
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),
                    ],

                    // Quick actions
                    Text(
                      'Quick Actions',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 16),
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                      children: [
                        _buildQuickActionCard(
                          context,
                          icon: Icons.inventory_2,
                          title: 'Inventory',
                          onTap: () => context.push('/inventory'),
                        ),
                        _buildQuickActionCard(
                          context,
                          icon: Icons.local_shipping,
                          title: 'Orders',
                          onTap: () {},
                        ),
                        _buildQuickActionCard(
                          context,
                          icon: Icons.assessment,
                          title: 'Reports',
                          onTap: () {},
                        ),
                        _buildQuickActionCard(
                          context,
                          icon: Icons.people,
                          title: 'Users',
                          onTap: () {},
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),

                    // Recent activity
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Recent Activity',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        TextButton.icon(
                          onPressed: () => dashboardProvider.refreshDashboard(),
                          icon: const Icon(Icons.refresh),
                          label: const Text('Refresh'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    if (dashboardProvider.hasData && 
                        dashboardProvider.data!.recentActivity.isNotEmpty)
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: dashboardProvider.data!.recentActivity.length,
                        itemBuilder: (context, index) {
                          final activity = dashboardProvider.data!.recentActivity[index];
                          return _buildActivityItem(context, activity);
                        },
                      )
                    else
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Center(
                          child: Text('No recent activity'),
                        ),
                      ),
                  ],
                ),
              ),
            ),
    );
  }

  /// Build metric card for dashboard stats
  Widget _buildMetricCard(
    BuildContext context, {
    required String label,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: color),
            const SizedBox(height: 8),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  /// Build quick action card
  Widget _buildQuickActionCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 48,
              color: Theme.of(context).primaryColor,
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }

  /// Build activity item
  Widget _buildActivityItem(BuildContext context, ActivityLog activity) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey[200]!),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: _getActivityColor(activity.action),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                _getActivityIcon(activity.action),
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    activity.description,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _formatTime(activity.timestamp),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Get color for activity based on action type
  Color _getActivityColor(String action) {
    switch (action) {
      case 'STOCK_UPDATE':
        return Colors.blue;
      case 'ORDER_CREATED':
        return Colors.green;
      case 'ORDER_SHIPPED':
        return Colors.cyan;
      case 'ITEM_ADDED':
        return Colors.purple;
      case 'STOCK_WARNING':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  /// Get icon for activity based on action type
  IconData _getActivityIcon(String action) {
    switch (action) {
      case 'STOCK_UPDATE':
        return Icons.update;
      case 'ORDER_CREATED':
        return Icons.add_box;
      case 'ORDER_SHIPPED':
        return Icons.local_shipping;
      case 'ITEM_ADDED':
        return Icons.add_circle;
      case 'STOCK_WARNING':
        return Icons.warning;
      default:
        return Icons.info;
    }
  }

  /// Format timestamp to readable format
  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 1) {
      return 'just now';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }
}
