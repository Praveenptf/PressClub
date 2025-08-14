// Bookings Screen
import 'package:flutter/material.dart';
import 'package:press_club/Colors/AppTheme.dart';
import 'package:press_club/Models/models.dart';

class BookingsScreen extends StatefulWidget {
  final User user;

  BookingsScreen({required this.user});

  @override
  _BookingsScreenState createState() => _BookingsScreenState();
}

class _BookingsScreenState extends State<BookingsScreen> {
  String selectedTab = 'Active';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surfaceColor,
      appBar: AppBar(
        title: Text('My Bookings'),
      ),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(child: _buildTabButton('Active')),
                SizedBox(width: 12),
                Expanded(child: _buildTabButton('Completed')),
                SizedBox(width: 12),
                Expanded(child: _buildTabButton('Cancelled')),
              ],
            ),
          ),
          Expanded(child: _buildBookingsList()),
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

  Widget _buildBookingsList() {
    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16),
      itemCount: 3,
      itemBuilder: (context, index) => _buildBookingCard(index),
    );
  }

  Widget _buildBookingCard(int index) {
    final bookings = [
      {
        'eventTitle': 'Tech Innovation Summit',
        'date': 'Dec 15, 2024',
        'timeSlot': '10:00 AM - 11:00 AM',
        'venue': 'Main Hall',
        'amount': '₹2,500',
        'status': 'Confirmed',
        'bookingId': 'BK001'
      },
      {
        'eventTitle': 'Healthcare Conference',
        'date': 'Dec 18, 2024',
        'timeSlot': '2:00 PM - 3:00 PM',
        'venue': 'Conference Room A',
        'amount': '₹1,800',
        'status': 'Pending',
        'bookingId': 'BK002'
      },
    ];

    final booking = bookings[index % bookings.length];
    Color statusColor =
        booking['status'] == 'Confirmed' ? Colors.green : Colors.orange;

    return Card(
      margin: EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  booking['eventTitle']!,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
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
                    booking['status']!,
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
                Text(booking['date']!),
                SizedBox(width: 24),
                Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
                SizedBox(width: 8),
                Text(booking['timeSlot']!),
              ],
            ),
            SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
                SizedBox(width: 8),
                Text(booking['venue']!),
                Spacer(),
                Text(
                  booking['amount']!,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primaryColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Booking ID: ${booking['bookingId']}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                Row(
                  children: [
                    TextButton(
                      onPressed: () => _showBookingDetails(booking),
                      child: Text('Details'),
                    ),
                    if (booking['status'] != 'Cancelled')
                      TextButton(
                        onPressed: () => _cancelBooking(booking),
                        child: Text(
                          'Cancel',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showBookingDetails(Map<String, String> booking) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Booking Details',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              _buildDetailRow(Icons.event, 'Event', booking['eventTitle']!),
              _buildDetailRow(Icons.confirmation_number, 'Booking ID',
                  booking['bookingId']!),
              _buildDetailRow(Icons.calendar_today, 'Date', booking['date']!),
              _buildDetailRow(
                  Icons.access_time, 'Time Slot', booking['timeSlot']!),
              _buildDetailRow(Icons.location_on, 'Venue', booking['venue']!),
              _buildDetailRow(
                  Icons.currency_rupee, 'Amount', booking['amount']!),
              _buildDetailRow(Icons.info, 'Status', booking['status']!),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text('Close'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppTheme.primaryColor),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _cancelBooking(Map<String, String> booking) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Cancel Booking'),
        content: Text('Are you sure you want to cancel this booking?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('No'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Booking cancelled successfully'),
                  backgroundColor: Colors.red,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text('Yes, Cancel'),
          ),
        ],
      ),
    );
  }
}
