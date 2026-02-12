// ignore_for_file: use_build_context_synchronously

import 'package:mixart_front/core/widgets/buttons/fancy_button.dart';
import 'package:mixart_front/core/utils/date_time_extencion.dart';
import 'package:mixart_front/core/widgets/inputs/input_base.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/booking.dart';
import 'package:flutter/material.dart';
import '../bloc/contractor_bloc.dart';

class ContractorFormPage extends StatefulWidget {
  const ContractorFormPage({super.key});

  @override
  State<ContractorFormPage> createState() => _ContractorFormPageState();
}

class _ContractorFormPageState extends State<ContractorFormPage> {
  final _valueController = TextEditingController();
  final _dateController = TextEditingController();
  DateTime _selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Contratante")),
      body: BlocConsumer<ContractorBloc, ContractorState>(
        listener: (context, state) {
          if (state is ContractorSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Proposta enviada com sucesso!")),
            );
          }
          if (state is ContractorError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Card(
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      spacing: 10,
                      children: [
                        InputBase(
                          controller: _dateController,
                          label: "Data do Show",
                          onTap: () async {
                            final DateTime? pickedDate = await showDatePicker(
                              context: context,
                              initialDate: _selectedDate,
                              firstDate: DateTime.now(),
                              lastDate: DateTime(2030),
                            );

                            if (pickedDate != null) {
                              final TimeOfDay? pickedTime =
                                  await showTimePicker(
                                    context: context,
                                    initialTime: TimeOfDay.fromDateTime(
                                      _selectedDate,
                                    ),
                                  );
                              if (pickedTime != null) {
                                setState(() {
                                  _selectedDate = DateTime(
                                    pickedDate.year,
                                    pickedDate.month,
                                    pickedDate.day,
                                    pickedTime.hour,
                                    pickedTime.minute,
                                  );

                                  _dateController.text = _selectedDate
                                      .toBrDateTime();
                                });
                              }
                            }
                          },
                          prefixIcon: const Icon(
                            Icons.calendar_month,
                            color: Color(0xFF757A80),
                          ),
                        ),

                        InputBase(
                          controller: _valueController,
                          label: "Valor",
                          prefixIcon: const Icon(
                            Icons.attach_money,
                            color: Color(0xFF757A80),
                          ),
                        ),

                        FancyButton(
                          onTap: () {
                            final booking = Booking(
                              date: _selectedDate,
                              totalValue:
                                  double.tryParse(_valueController.text) ?? 0,
                            );
                            context.read<ContractorBloc>().add(
                              SendBookingRequest(booking),
                            );
                            _valueController.clear();
                            _dateController.clear();
                          },
                          label: 'Enviar Solicitação',
                          isLoading: state is ContractorLoading,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
