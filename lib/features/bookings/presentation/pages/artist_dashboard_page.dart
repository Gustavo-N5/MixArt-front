import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:mixart_front/core/utils/date_time_extencion.dart';
import 'package:mixart_front/core/widgets/buttons/link_button.dart';
import 'package:mixart_front/core/widgets/text/text_base.dart';
import '../bloc/artist_bloc.dart';

class ArtistDashboardPage extends StatelessWidget {
  const ArtistDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Agenda do Artista")),
      body: BlocBuilder<ArtistBloc, ArtistState>(
        builder: (context, state) {
          if (state is ArtistLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is ArtistLoaded) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                spacing: 20,
                children: [
                  Card(
                    color: Color(0xFF202124),
                    elevation: 2,
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      width: double.infinity,
                      child: Column(
                        spacing: 10,
                        children: [
                          TextBase(
                            text: "Carteira",
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                          TextBase(
                            text:
                                "R\$ ${state.walletBalance.toStringAsFixed(2)}",
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                      ),
                    ),
                  ),
                  ListView.builder(
                    itemCount: state.bookings.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      final booking = state.bookings[index];
                      return Card(
                        child: ListTile(
                          title: TextBase(
                            text: "Show: ${booking.date.toBrDateTime()}",
                            color: Color(0xFF202124),
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                          subtitle: Text(
                            "Total: R\$ ${booking.totalValue.toStringAsFixed(2)}",
                          ),
                          trailing: LinkButton(
                            label: "Aceitar",
                            color: Colors.green,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            onTap: () => _confirmDialog(context, booking),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            );
          }
          return const Center(child: Text("Nenhuma proposta."));
        },
      ),
    );
  }

  void _confirmDialog(BuildContext context, dynamic booking) {
    final artistBloc = context.read<ArtistBloc>();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Aceitar Show?"),
        content: Text(
          "Um valor de R\$ ${booking.depositValue.toStringAsFixed(2)} (30%) será creditado na sua Carteira.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Cancelar"),
          ),
          ElevatedButton(
            onPressed: () {
              artistBloc.add(AcceptBookingRequest(booking.id!));
              Navigator.pop(ctx);
            },
            child: const Text("Sim, Confirmar"),
          ),
        ],
      ),
    );
  }
}
