// Admin Dashboard
import 'package:flutter/material.dart';
import 'package:press_club/Colors/AppTheme.dart';
import 'package:press_club/Models/models.dart';
import 'package:press_club/Screens/CreateEventdialog.dart';

class AdminDashboard extends StatefulWidget {
  final User user;

  AdminDashboard({required this.user});

  @override
  _AdminDashboardState createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  String selectedTab = 'Overview';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surfaceColor,
      appBar: AppBar(
        title: Text('Admin Dashboard'),
      ),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(16),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children:
                    ['Overview', 'Users', 'Events', 'Bookings', 'Analytics']
                        .map((tab) => Padding(
                              padding: EdgeInsets.only(right: 8),
                              child: _buildTabButton(tab),
                            ))
                        .toList(),
              ),
            ),
          ),
          Expanded(child: _buildTabContent()),
        ],
      ),
    );
  }

  Widget _buildTabButton(String tab) {
    bool isSelected = selectedTab == tab;
    return ElevatedButton(
      onPressed: () => setState(() => selectedTab = tab),
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? AppTheme.primaryColor : Colors.white,
        foregroundColor: isSelected ? Colors.white : Colors.grey[700],
        elevation: isSelected ? 4 : 1,
      ),
      child: Text(tab),
    );
  }

  Widget _buildTabContent() {
    switch (selectedTab) {
      case 'Overview':
        return _buildOverviewTab();
      case 'Users':
        return _buildUsersTab();
      case 'Events':
        return _buildEventsTab();
      case 'Bookings':
        return _buildBookingsTab();
      case 'Analytics':
        return _buildAnalyticsTab();
      default:
        return _buildOverviewTab();
    }
  }

  Widget _buildOverviewTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stats Cards
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.5,
            children: [
              _buildStatCard('Total Users', '247', Icons.people, Colors.blue),
              _buildStatCard('Active Events', '12', Icons.event, Colors.green),
              _buildStatCard('Total Bookings', '89', Icons.book, Colors.orange),
              _buildStatCard(
                  'Revenue', '₹2,14,500', Icons.currency_rupee, Colors.purple),
            ],
          ),
          SizedBox(height: 24),

          // Recent Activity
          Text(
            'Recent Activity',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),

          Card(
            child: Column(
              children: [
                _buildActivityItem(
                    'New user registration', 'TechCorp Brand', '2 min ago'),
                Divider(),
                _buildActivityItem(
                    'Booking confirmed', 'Healthcare Summit', '15 min ago'),
                Divider(),
                _buildActivityItem(
                    'Event published', 'Environmental Meet', '1 hour ago'),
                Divider(),
                _buildActivityItem(
                    'User approved', 'MediaHouse Inc.', '2 hours ago'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
      String label, String value, IconData icon, Color color) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUsersTab() {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search users...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
              ),
              SizedBox(width: 12),
              ElevatedButton(
                onPressed: () {},
                child: Text('Filter'),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: EdgeInsets.symmetric(horizontal: 16),
            itemCount: 5,
            itemBuilder: (context, index) => _buildUserCard(index),
          ),
        ),
      ],
    );
  }

  Widget _buildUserCard(int index) {
    final users = [
      {
        'name': 'John Doe',
        'email': 'john@techcorp.com',
        'role': 'Brand',
        'status': 'Pending'
      },
      {
        'name': 'Jane Smith',
        'email': 'jane@newstoday.com',
        'role': 'Journalist',
        'status': 'Active'
      },
      {
        'name': 'Mike Johnson',
        'email': 'mike@healthcare.com',
        'role': 'Brand',
        'status': 'Active'
      },
    ];

    final user = users[index % users.length];
    Color statusColor =
        user['status'] == 'Active' ? Colors.green : Colors.orange;

    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppTheme.primaryColor,
          child: Text(user['name']![0]),
        ),
        title:
            Text(user['name']!, style: TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(user['email']!),
            SizedBox(height: 4),
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    user['status']!,
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    user['role']!,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: PopupMenuButton(
          itemBuilder: (context) => [
            PopupMenuItem(
              child: Text('View Details'),
              value: 'view',
            ),
            if (user['status'] == 'Pending')
              PopupMenuItem(
                child: Text('Approve'),
                value: 'approve',
              ),
            PopupMenuItem(
              child: Text('Suspend'),
              value: 'suspend',
            ),
          ],
          onSelected: (value) => _handleUserAction(value.toString(), user),
        ),
      ),
    );
  }

  Widget _buildEventsTab() {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search events...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
              ),
              SizedBox(width: 12),
              ElevatedButton(
                onPressed: () => _showCreateEventDialog(),
                child: Text('Add Event'),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: EdgeInsets.symmetric(horizontal: 16),
            itemCount: 4,
            itemBuilder: (context, index) => _buildAdminEventCard(index),
          ),
        ),
      ],
    );
  }

  Widget _buildAdminEventCard(int index) {
    final events = [
      {
        'title': 'Tech Innovation Summit',
        'date': 'Dec 15, 2024',
        'venue': 'Main Hall',
        'bookings': '15',
        'revenue': '₹37,500',
        'status': 'Published'
      },
      {
        'title': 'Healthcare Conference',
        'date': 'Dec 18, 2024',
        'venue': 'Conference Room A',
        'bookings': '8',
        'revenue': '₹14,400',
        'status': 'Draft'
      },
    ];

    final event = events[index % events.length];
    Color statusColor =
        event['status'] == 'Published' ? Colors.green : Colors.orange;

    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    event['title']!,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: statusColor),
                  ),
                  child: Text(
                    event['status']!,
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.calendar_today, size: 16, color: Colors.grey[600]),
                SizedBox(width: 8),
                Text(event['date']!),
                SizedBox(width: 24),
                Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
                SizedBox(width: 8),
                Text(event['venue']!),
              ],
            ),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Bookings',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    Text(
                      event['bookings']!,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Revenue',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    Text(
                      event['revenue']!,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  ],
                ),
                PopupMenuButton(
                  itemBuilder: (context) => [
                    PopupMenuItem(child: Text('Edit'), value: 'edit'),
                    PopupMenuItem(child: Text('View Details'), value: 'view'),
                    if (event['status'] == 'Draft')
                      PopupMenuItem(child: Text('Publish'), value: 'publish'),
                    PopupMenuItem(child: Text('Delete'), value: 'delete'),
                  ],
                  onSelected: (value) =>
                      _handleEventAction(value.toString(), event),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBookingsTab() {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search bookings...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
              ),
              SizedBox(width: 12),
              ElevatedButton(
                onPressed: () {},
                child: Text('Export'),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: EdgeInsets.symmetric(horizontal: 16),
            itemCount: 5,
            itemBuilder: (context, index) => _buildAdminBookingCard(index),
          ),
        ),
      ],
    );
  }

  Widget _buildAdminBookingCard(int index) {
    final bookings = [
      {
        'id': 'BK001',
        'eventTitle': 'Tech Innovation Summit',
        'userName': 'TechCorp Ltd.',
        'date': 'Dec 15, 2024',
        'timeSlot': '10:00 AM - 11:00 AM',
        'amount': '₹2,500',
        'status': 'Confirmed'
      },
      {
        'id': 'BK002',
        'eventTitle': 'Healthcare Conference',
        'userName': 'MediCare Inc.',
        'date': 'Dec 18, 2024',
        'timeSlot': '2:00 PM - 3:00 PM',
        'amount': '₹1,800',
        'status': 'Pending'
      },
    ];

    final booking = bookings[index % bookings.length];
    Color statusColor =
        booking['status'] == 'Confirmed' ? Colors.green : Colors.orange;

    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: AppTheme.primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Center(
            child: Text(
              booking['id']!.substring(2),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),
          ),
        ),
        title: Text(
          booking['eventTitle']!,
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('By: ${booking['userName']}'),
            Text('${booking['date']} • ${booking['timeSlot']}'),
            SizedBox(height: 4),
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    booking['status']!,
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Text(
                  booking['amount']!,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primaryColor,
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: PopupMenuButton(
          itemBuilder: (context) => [
            PopupMenuItem(child: Text('View Details'), value: 'view'),
            if (booking['status'] == 'Pending')
              PopupMenuItem(child: Text('Confirm'), value: 'confirm'),
            PopupMenuItem(child: Text('Cancel'), value: 'cancel'),
          ],
          onSelected: (value) =>
              _handleBookingAction(value.toString(), booking),
        ),
      ),
    );
  }

  Widget _buildAnalyticsTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Analytics Overview',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),

          // Revenue Chart
          Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Monthly Revenue',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),
                  Container(
                    height: 200,
                    child: Center(
                      child: Text(
                        'Revenue Chart Placeholder\n(Integration with charts library needed)',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 16),

          // Event Performance
          Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Event Performance',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16),
                  _buildPerformanceItem(
                      'Tech Innovation Summit', '85%', Colors.green),
                  _buildPerformanceItem(
                      'Healthcare Conference', '65%', Colors.orange),
                  _buildPerformanceItem(
                      'Environmental Meet', '40%', Colors.red),
                ],
              ),
            ),
          ),
          SizedBox(height: 16),

          // User Statistics
          Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'User Statistics',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildUserStat('Journalists', '156', Colors.blue),
                      _buildUserStat('Brands', '91', Colors.purple),
                      _buildUserStat('Guests', '28', Colors.grey),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPerformanceItem(
      String eventName, String percentage, Color color) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(eventName),
          ),
          Expanded(
            flex: 2,
            child: LinearProgressIndicator(
              value: double.parse(percentage.replaceAll('%', '')) / 100,
              backgroundColor: Colors.grey[300],
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
          SizedBox(width: 12),
          Text(
            percentage,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserStat(String label, String count, Color color) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              count,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ),
        SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildActivityItem(String title, String subtitle, String time) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppTheme.primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Icon(
          Icons.notifications,
          color: AppTheme.primaryColor,
          size: 20,
        ),
      ),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle),
      trailing: Text(
        time,
        style: TextStyle(color: Colors.grey[600], fontSize: 12),
      ),
    );
  }

  void _handleUserAction(String action, Map<String, String> user) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('User $action action performed'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _handleEventAction(String action, Map<String, String> event) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Event $action action performed'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _handleBookingAction(String action, Map<String, String> booking) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Booking $action action performed'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showCreateEventDialog() {
    showDialog(
      context: context,
      builder: (context) => CreateEventDialog(),
    );
  }
}
