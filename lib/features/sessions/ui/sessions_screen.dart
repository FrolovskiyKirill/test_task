import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/session_viewmodel.dart';
import 'widgets/date_section.dart';

class SessionsScreen extends StatefulWidget {
  const SessionsScreen({super.key});

  @override
  State<SessionsScreen> createState() => _SessionsScreenState();
}

class _SessionsScreenState extends State<SessionsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SessionViewModel>().fetchSessions();
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<SessionViewModel>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: _buildBody(viewModel),
    );
  }

  Widget _buildBody(SessionViewModel viewModel) {
    if (viewModel.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (viewModel.error != null) {
      return Center(child: Text(viewModel.error!));
    }

    final dates = viewModel.groupedSessions.keys.toList();

    return ListView.builder(
      itemCount: dates.length,
      itemBuilder: (context, index) {
        final date = dates[index];
        final sessions = viewModel.groupedSessions[date]!;
        final total = viewModel.getTotalForDate(date);

        return DateSection(
          date: date,
          sessions: sessions,
          total: total,
        );
      },
    );
  }
}