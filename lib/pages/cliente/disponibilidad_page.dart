import 'package:flutter/material.dart';
import '../../constants/colors.dart';

class DisponibilidadPage extends StatefulWidget {
  const DisponibilidadPage({super.key});

  @override
  State<DisponibilidadPage> createState() => _DisponibilidadPageState();
}

class _DisponibilidadPageState extends State<DisponibilidadPage> {
  DateTime? fechaSeleccionada;
  String? franjaSeleccionada;

  final List<String> franjas = [
    "Mañana (09:00 - 12:00)",
    "Tarde (13:00 - 16:00)",
    "Noche (18:00 - 21:00)",
  ];

  Future<void> seleccionarFecha() async {
    final DateTime? fecha = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      initialDate: DateTime.now(),
      helpText: "Seleccionar fecha disponible",
      cancelText: "Cancelar",
      confirmText: "Aceptar",
    );

    if (!mounted) return;

    if (fecha != null) {
      setState(() {
        fechaSeleccionada = fecha;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.light,
      appBar: AppBar(
        title: const Text("Disponibilidad"),
        backgroundColor: AppColors.primary,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: seleccionarFecha,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: Text(
                fechaSeleccionada == null
                    ? "Seleccionar fecha 📅"
                    : "📆 ${fechaSeleccionada!.day}/${fechaSeleccionada!.month}/${fechaSeleccionada!.year}",
                style: const TextStyle(fontSize: 18),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Selecciona franja horaria:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            Column(
              children: franjas.map((franja) {
                return GestureDetector(
                  onTap: () {
                    setState(() => franjaSeleccionada = franja);
                  },
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: franjaSeleccionada == franja
                          ? AppColors.primary
                          : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [
                        BoxShadow(
                          offset: Offset(0, 3),
                          blurRadius: 6,
                          color: Colors.black26,
                        )
                      ],
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          color: franjaSeleccionada == franja
                              ? Colors.white
                              : AppColors.primary,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          franja,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: franjaSeleccionada == franja
                                ? Colors.white
                                : Colors.black87,
                          ),
                        )
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),

            const Spacer(),

            ElevatedButton(
              onPressed: fechaSeleccionada == null || franjaSeleccionada == null
                  ? null
                  : () {
                      Navigator.pushNamed(
                        context,
                        "/reservaDetalle",
                        arguments: {
                          "fecha": fechaSeleccionada,
                          "franja": franjaSeleccionada,
                        },
                      );
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                disabledBackgroundColor: Colors.grey,
                minimumSize: const Size(double.infinity, 55),
              ),
              child: const Text(
                "Continuar",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            )
          ],
        ),
      ),
    );
  }
}
