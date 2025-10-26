import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/hotel_detail_screen.dart';
import 'screens/room_selection_screen.dart';
import 'screens/booking_summary_screen.dart';
import 'screens/payment_screen.dart';
import 'screens/booking_confirmation_screen.dart';
import 'screens/reviews_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const HotelBookingApp());
}

class HotelBookingApp extends StatelessWidget {
  const HotelBookingApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HotelStay',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        fontFamily: 'Poppins',
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/home': (context) =>
            const HomeScreen(), // Changed from Home_Screen to HomeScreen
        '/hotel-detail': (context) => const HotelDetailScreen(),
        '/room-selection': (context) => const RoomSelectionScreen(),
        '/booking-summary': (context) => const BookingSummaryScreen(),
        '/payment': (context) => const PaymentScreen(),
        '/booking-confirmation': (context) => const BookingConfirmationScreen(),
        '/reviews': (context) => const ReviewsScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}
