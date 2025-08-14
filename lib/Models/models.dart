enum UserRole { admin, journalist, brand, guest }

class User {
  final String id;
  final String name;
  final String email;
  final UserRole role;
  final bool isApproved;
  final String? organization;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.isApproved = true,
    this.organization,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'role': role.toString().split('.').last,
      'is_approved': isApproved,
      'organization': organization,
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      role: UserRole.values.firstWhere(
        (e) => e.toString().split('.').last == json['role'],
        orElse: () => UserRole.guest, // Fallback to guest if role is invalid
      ),
      isApproved: json['is_approved'] ?? true,
      organization: json['organization'],
    );
  }
}

class Event {
  final String id;
  final String title;
  final String description;
  final DateTime startTime;
  final DateTime endTime;
  final String venue;
  final bool isPublished;
  final List<TimeSlot> timeSlots;

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.startTime,
    required this.endTime,
    required this.venue,
    required this.isPublished,
    required this.timeSlots,
  });
}

class TimeSlot {
  final String id;
  final DateTime startTime;
  final DateTime endTime;
  final double price;
  final bool isBooked;
  final String? bookedBy;

  TimeSlot({
    required this.id,
    required this.startTime,
    required this.endTime,
    required this.price,
    this.isBooked = false,
    this.bookedBy,
  });
}

class Booking {
  final String id;
  final String eventId;
  final String slotId;
  final String userId;
  final DateTime bookingDate;
  final String status;

  Booking({
    required this.id,
    required this.eventId,
    required this.slotId,
    required this.userId,
    required this.bookingDate,
    required this.status,
  });
}
