import 'package:guitar_mood/models/song.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class PdfService {
  /// Genera el PDF de la canción con acordes y letra.
  static Future<void> downloadSongPdf(Song song) async {
    final pdf = pw.Document();

    // Colores derivados del mood (usa tu color de ánimo)
    final moodColor = PdfColor.fromInt(song.mood.color.toARGB32());

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (context) => [
          // Cabecera
          pw.Container(
            padding: const pw.EdgeInsets.all(12),
            decoration: pw.BoxDecoration(
              color: moodColor,
              borderRadius: pw.BorderRadius.circular(8),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  song.title,
                  style: pw.TextStyle(
                    fontSize: 24,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.white,
                  ),
                ),
                pw.SizedBox(height: 4),
                pw.Text(
                  song.artist,
                  style: const pw.TextStyle(
                    fontSize: 14,
                    color: PdfColors.white,
                  ),
                ),
                pw.SizedBox(height: 4),
                pw.Text(
                  'Ánimo: ${song.mood.displayName}',
                  style: const pw.TextStyle(
                    fontSize: 11,
                    color: PdfColors.white,
                  ),
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 16),

          // Acordes
          pw.Text(
            'ACORDES',
            style: pw.TextStyle(
              fontSize: 14,
              fontWeight: pw.FontWeight.bold,
              color: moodColor,
            ),
          ),
          pw.SizedBox(height: 6),
          pw.Wrap(
            spacing: 8,
            runSpacing: 8,
            children: song.chords.map((chord) {
              return pw.Container(
                padding: const pw.EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: pw.BoxDecoration(
                  color: moodColor,
                  borderRadius: pw.BorderRadius.circular(6),
                ),
                child: pw.Text(
                  chord,
                  style: pw.TextStyle(
                    fontSize: 12,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.white,
                  ),
                ),
              );
            }).toList(),
          ),
          pw.SizedBox(height: 20),

          // Letra con acordes (parseo igual que en pantalla)
          pw.Text(
            'LETRA Y ACORDES',
            style: pw.TextStyle(
              fontSize: 14,
              fontWeight: pw.FontWeight.bold,
              color: moodColor,
            ),
          ),
          pw.SizedBox(height: 8),
          ..._buildLyricsPdf(song, moodColor),
        ],
      ),
    );

    // Abre el diálogo nativo para guardar/compartir/imprimir
    await Printing.layoutPdf(
      onLayout: (format) async => pdf.save(),
      name: '${song.title} - ${song.artist}.pdf',
    );
  }

  /// Convierte la letra con marcadores [Acorde] en widgets PDF.
  static List<pw.Widget> _buildLyricsPdf(Song song, PdfColor moodColor) {
    final widgets = <pw.Widget>[];
    final lines = song.lyrics.split('\n');

    for (final line in lines) {
      if (line.trim().isEmpty) {
        widgets.add(pw.SizedBox(height: 10));
        continue;
      }

      final chordMatches = RegExp(r'\[([^\]]+)\]').allMatches(line).toList();

      // Línea sin acordes: texto normal
      if (chordMatches.isEmpty) {
        widgets.add(
          pw.Padding(
            padding: const pw.EdgeInsets.only(bottom: 10),
            child: pw.Text(line, style: const pw.TextStyle(fontSize: 12)),
          ),
        );
        continue;
      }

      // Construimos filas: acorde encima, letra debajo
      final segments = <pw.Widget>[];
      final leading = line.substring(0, chordMatches.first.start);
      if (leading.isNotEmpty) {
        segments.add(pw.Text(leading, style: const pw.TextStyle(fontSize: 12)));
      }

      for (var i = 0; i < chordMatches.length; i++) {
        final match = chordMatches[i];
        final end = i + 1 < chordMatches.length
            ? chordMatches[i + 1].start
            : line.length;
        final lyric = line.substring(match.end, end).trim();

        segments.add(
          pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            mainAxisSize: pw.MainAxisSize.min,
            children: [
              pw.Container(
                padding: const pw.EdgeInsets.symmetric(
                  horizontal: 3,
                  vertical: 1,
                ),
                decoration: pw.BoxDecoration(
                  color: moodColor,
                  borderRadius: pw.BorderRadius.circular(3),
                ),
                child: pw.Text(
                  match.group(1)!,
                  style: pw.TextStyle(
                    fontSize: 11,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.white,
                  ),
                ),
              ),
              if (lyric.isNotEmpty)
                pw.Padding(
                  padding: const pw.EdgeInsets.only(top: 2),
                  child: pw.Text(
                    lyric,
                    style: const pw.TextStyle(fontSize: 12),
                  ),
                ),
            ],
          ),
        );
      }

      widgets.add(
        pw.Padding(
          padding: const pw.EdgeInsets.only(bottom: 10),
          child: pw.Wrap(
            spacing: 3,
            runSpacing: 4,
            crossAxisAlignment: pw.WrapCrossAlignment.end,
            children: segments,
          ),
        ),
      );
    }

    return widgets;
  }
}
