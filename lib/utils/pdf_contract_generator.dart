import 'dart:io';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';

class PdfContractGenerator {
  static Future<File> generateContract(
      String reservaId, String nombreCliente, String fecha, String franja) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Center(
              child: pw.Text("Contrato de Reserva - FiestaKids",
                  style: pw.TextStyle(
                      fontSize: 22, fontWeight: pw.FontWeight.bold)),
            ),
            pw.SizedBox(height: 20),
            pw.Text("Reserva: $reservaId"),
            pw.Text("Cliente: $nombreCliente"),
            pw.Text("Fecha evento: $fecha | $franja"),
            pw.SizedBox(height: 20),
            pw.Text(
                "Condiciones del servicio:\n"
                "- Reserva válida únicamente con pago de seña.\n"
                "- Cancelaciones hasta 72 horas antes permiten devolución parcial.\n"
                "- El cliente se compromete a respetar normas sanitarias y de seguridad.\n"),
            pw.SizedBox(height: 20),
            pw.Text("Firma digital del cliente: ____________________"),
          ],
        ),
      ),
    );

    final dir = await getApplicationDocumentsDirectory();
    final file = File("${dir.path}/contrato_$reservaId.pdf");
    await file.writeAsBytes(await pdf.save());
    return file;
  }
}
