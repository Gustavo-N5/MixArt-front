import 'package:mixart_front/features/bookings/presentation/bloc/artist_bloc.dart';
import 'package:mixart_front/features/bookings/presentation/pages/artist_dashboard_page.dart';
import 'package:mixart_front/features/bookings/presentation/pages/artist_or_dashboard__page.dart';

import 'features/bookings/presentation/pages/contractor_form_page.dart';
import 'features/bookings/presentation/bloc/contractor_bloc.dart';
import 'package:mixart_front/core/injects/inject.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  initInjectors();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mixart Bookings',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF202124),
          primary: const Color(0xFF202124),
          surface: Colors.white,
          onPrimary: Colors.white,
        ),

        datePickerTheme: DatePickerThemeData(
          headerBackgroundColor: const Color(0xFF202124),
          headerForegroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        timePickerTheme: TimePickerThemeData(
          backgroundColor: Colors.white,
          hourMinuteColor: const Color(0xFF202124).withAlpha(20),
          dayPeriodColor: const Color(0xFF202124).withAlpha(20),
        ),
      ),

      initialRoute: '/',

      routes: {
        '/': (context) => const ArtistOrDashboardPage(),

        '/contractor-form': (context) => BlocProvider(
          create: (_) => getIt<ContractorBloc>(),
          child: const ContractorFormPage(),
        ),

        '/artist-dashboard': (context) => BlocProvider(
          create: (_) => getIt<ArtistBloc>()..add(LoadPendingBookings()),
          child: const ArtistDashboardPage(),
        ),
      },
    );
  }
}
