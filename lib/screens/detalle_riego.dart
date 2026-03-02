import 'package:flutter/material.dart';

// ============================================================
// BLOQUE 1: PANTALLA DE DETALLE DEL RIEGO
// ============================================================
class DetalleRiego extends StatelessWidget {
  
  // ============================================================
  // BLOQUE 1.1: VARIABLES
  // ============================================================
  final Map<String, dynamic> datos;

  const DetalleRiego({
    super.key,
    required this.datos,
  });

  // ============================================================
  // BLOQUE 1.2: BUILD PRINCIPAL
  // ============================================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: _buildContenido(),
      floatingActionButton: _buildBotonCerrar(context),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  // ============================================================
  // BLOQUE 1.3: APP BAR
  // ============================================================
  AppBar _buildAppBar() {
    return AppBar(
      title: const Text('📊 Detalle del Riego'),
      backgroundColor: Colors.green,
      foregroundColor: Colors.white,
    );
  }

  // ============================================================
  // BLOQUE 1.4: CONTENIDO PRINCIPAL
  // ============================================================
  Widget _buildContenido() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCabecera(),
          const SizedBox(height: 20),
          _buildInfoRiego(),
          const SizedBox(height: 20),
          _buildRegadosOmitidos(),
          const SizedBox(height: 20),
          _buildPromedio(),
          const SizedBox(height: 20),
          _buildTablaTops(),
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  // ============================================================
  // BLOQUE 1.5: CABECERA (PARCELA Y SURCOS)
  // ============================================================
  Widget _buildCabecera() {
    return Center(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('🌽 ', style: TextStyle(fontSize: 32)),
              Text(
                datos['parcela'],
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '🌱 ${datos['surcos']} surcos',
            style: const TextStyle(fontSize: 18),
          ),
        ],
      ),
    );
  }

 // ============================================================
// BLOQUE 1.6: INFORMACIÓN DEL RIEGO (CON FECHAS COMPLETAS)
// ============================================================
Widget _buildInfoRiego() {
  DateTime fechaInicio = datos['fechaInicio'];
  DateTime fechaFin = datos['fecha'];
  
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.grey.shade50,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey.shade300),
    ),
    child: Column(
      children: [
        _buildInfoRowColor('📅 Inicio:', '${fechaInicio.day}/${fechaInicio.month} ${fechaInicio.hour}:${fechaInicio.minute.toString().padLeft(2, '0')}', Colors.blue),
        const Divider(height: 16, color: Colors.blue),
        _buildInfoRowColor('📅 Fin:', '${fechaFin.day}/${fechaFin.month} ${fechaFin.hour}:${fechaFin.minute.toString().padLeft(2, '0')}', Colors.green),
        const Divider(height: 16, color: Colors.green),
        _buildInfoRowColor('⏱️ Duración:', _formatearDuracion(datos['duracion']), Colors.amber),
      ],
    ),
  );
}

  // ============================================================
  // BLOQUE 1.7: REGADOS Y OMITIDOS (MANITAS NEGRAS, NEGRITAS)
  // ============================================================
  Widget _buildRegadosOmitidos() {
    return Row(
      children: [
        Expanded(
          child: Column(
            children: [
              const Text('🟢', style: TextStyle(fontSize: 24)),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('👉 ', style: TextStyle(fontSize: 16, color: Colors.black)),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'Regados: ',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
                        ),
                        TextSpan(
                          text: '${datos['terminados']}',
                          style: const TextStyle(fontSize: 16, color: Colors.black),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: Column(
            children: [
              const Text('🟡', style: TextStyle(fontSize: 24)),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('👉 ', style: TextStyle(fontSize: 16, color: Colors.black)),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'Omitidos: ',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
                        ),
                        TextSpan(
                          text: '${datos['omitidos']}',
                          style: const TextStyle(fontSize: 16, color: Colors.black),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ============================================================
  // BLOQUE 1.8: PROMEDIO (CON FONDO AZUL)
  // ============================================================
  Widget _buildPromedio() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.blue.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Text('⏱️ ', style: TextStyle(fontSize: 20)),
              Text(
                'TIEMPO PROMEDIO POR SURCO:',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Center(
            child: Text(
              _formatearPromedio(datos['promedio']),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue),
            ),
          ),
        ],
      ),
    );
  }

 // ============================================================
// BLOQUE 1.9: TABLA DE RÁPIDOS Y LENTOS (TEXTOS GRANDES)
// ============================================================
Widget _buildTablaTops() {
  if (datos['rapidos'] == null || datos['lentos'] == null) {
    return Container();
  }

  return Container(
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      children: [
        // Encabezados
        Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Text('🏆 ', style: TextStyle(fontSize: 22)),
                      Text('RÁPIDOS', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
              Container(width: 1, height: 28, color: Colors.grey.shade300),
              Expanded(
                child: Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Text('🐢 ', style: TextStyle(fontSize: 22)),
                      Text('LENTOS', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        
        // Filas de datos (todo en una línea)
        ...List.generate(5, (index) {
          var rapido = index < datos['rapidos'].length ? datos['rapidos'][index] : null;
          var lento = index < datos['lentos'].length ? datos['lentos'][index] : null;
          
          return Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: Colors.grey.shade300),
              ),
            ),
            child: Row(
              children: [
                // Columna rápidos
                Expanded(
                  child: rapido != null
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('#${rapido['surco']}', style: const TextStyle(fontSize: 16)),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.green.shade50,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                _formatearTiempoAmigable(rapido['tiempo']),
                                style: const TextStyle(fontSize: 14, color: Colors.green, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        )
                      : Container(),
                ),
                // Separador vertical
                Container(width: 1, height: 30, color: Colors.grey.shade300),
                // Columna lentos
                Expanded(
                  child: lento != null
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('#${lento['surco']}', style: const TextStyle(fontSize: 16)),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.red.shade50,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                _formatearTiempoAmigable(lento['tiempo']),
                                style: const TextStyle(fontSize: 14, color: Colors.red, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        )
                      : Container(),
                ),
              ],
            ),
          );
        }),
      ],
    ),
  );
}

  // ============================================================
  // BLOQUE 1.10: FILA DE INFORMACIÓN CON COLOR
  // ============================================================
  Widget _buildInfoRowColor(String label, String value, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: color)),
        Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ],
    );
  }

  // ============================================================
// BLOQUE 1.11: BOTÓN CERRAR
// ============================================================
Widget _buildBotonCerrar(BuildContext context) {
  return FloatingActionButton.extended(
    onPressed: () => Navigator.pop(context),
    label: const Text('CERRAR', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
    backgroundColor: Colors.green,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(30),
    ),
  );
}
  // ============================================================
  // BLOQUE 1.12: FUNCIONES DE FORMATEO
  // ============================================================
  String _formatearDuracion(int segundos) {
    int horas = segundos ~/ 3600;
    int minutos = (segundos % 3600) ~/ 60;
    int segs = segundos % 60;
    
    if (horas > 0) {
      return '${horas}h ${minutos}m ${segs}s';
    } else {
      return '${minutos}m ${segs}s';
    }
  }

  String _formatearPromedio(double promedio) {
    int minutos = (promedio / 60).floor();
    int segundos = (promedio % 60).floor();
    
    if (minutos > 0) {
      return '$minutos minuto${minutos > 1 ? 's' : ''} $segundos segundo${segundos > 1 ? 's' : ''}';
    } else {
      return '$segundos segundo${segundos > 1 ? 's' : ''}';
    }
  }

  String _formatearTiempoAmigable(int segundos) {
    int minutos = segundos ~/ 60;
    int segs = segundos % 60;
    
    if (minutos > 0) {
      return '${minutos}m ${segs}s';
    } else {
      return '${segs}s';
    }
  }
}