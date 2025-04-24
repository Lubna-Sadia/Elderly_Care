import 'package:another_telephony/telephony.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

class SOSHandler {
  static final Telephony telephony = Telephony.instance;

  // Format contact numbers to include +880 country code
  static String formatNumber(String number) {
    number = number.trim();
    if (number.startsWith('0')) {
      return '+880${number.substring(1)}';
    } else if (!number.startsWith('+')) {
      return '+880$number'; // Fallback
    } else {
      return number;
    }
  }

  static Future<String> sendSOS({
    required String userName,
    required String contactString,
  }) async {
    try {
      // Request SMS permission
      if (!await Permission.sms.isGranted) {
        final result = await Permission.sms.request();
        if (!result.isGranted) {
          return 'SMS permission denied.';
        }
      }

      // Check if location services are enabled
      if (!await Geolocator.isLocationServiceEnabled()) {
        return 'Please enable location service to send SOS.';
      }

      // Request location permission
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return 'Location permission denied.';
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return 'Location permission permanently denied. Please change settings';
      }

      // Get current position
      Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.best, // Can also use high/medium/low
        ),
      );

      String locationUrl =
          "https://www.google.com/maps?q=${position.latitude},${position.longitude}";

      String message =
          "Emergency! $userName needs help.\nCurrent location: $locationUrl";

      // Clean and split contact numbers
      List<String> contactList =
          contactString.split(',').map((e) => e.trim()).toList();

      // format contacts
      List<String> formattedContacts =
          contactList
              .where((e) => e.trim().isNotEmpty)
              .map((e) => formatNumber(e))
              .toList();

      // Send SMS to each contact
      for (String number in formattedContacts) {
        await telephony.sendSms(
          to: number,
          message: message,
          isMultipart: true, // In case the message is long
        );
      }

      return 'success';
    } catch (e) {
      return 'Error sending SOS: $e';
    }
  }
}
