import 'package:flutter/material.dart';

// ============================================================
// BLOQUE 4: CONTADORES + RANGO
// ============================================================
class BloqueContadores extends StatelessWidget {
  
  // ============================================================
  // BLOQUE 4.1: VARIABLES
  // ============================================================
  final int pendientes;
  final int enRiego;
  final int terminados;
  final int omitidos;
  final bool riegoActivo;
  final bool bloqueado;
  final VoidCallback onRangoTap;

  const BloqueContadores({
    super.key,
    required this.pendientes,
    required this.enRiego,
    required this.terminados,
    required this.omitidos,
    required this.riegoActivo,
    required this.bloqueado,
    required this.onRangoTap,
  });

  // ============================================================
  // BLOQUE 4.2: BUILD PRINCIPAL
  // ============================================================
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: _buildDecoracion(),
      child: Row(
        children: [
          _buildContadores(),
          _buildBotonRango(),
        ],
      ),
    );
  }

  // ============================================================
  // BLOQUE 4.3: DECORACIÓN
  // ============================================================
  BoxDecoration _buildDecoracion() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey.shade300),
    );
  }

  // ============================================================
  // BLOQUE 4.4: CONTADORES
  // ============================================================
  Widget _buildContadores() {
    return Expanded(
      flex: 4,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildContador('⚪', pendientes.toString(), 'PENDIENTE', riegoActivo ? Colors.grey : Colors.grey.shade400),
          _buildContador('🔵', enRiego.toString(), 'EN RIEGO', riegoActivo ? Colors.blue : Colors.grey.shade400),
          _buildContador('🟢', terminados.toString(), 'TERMINADO', riegoActivo ? Colors.green : Colors.grey.shade400),
          _buildContador('🟡', omitidos.toString(), 'OMITIDO', riegoActivo ? Colors.amber : Colors.grey.shade400),
        ],
      ),
    );
  }

  // ============================================================
  // BLOQUE 4.5: CONTADOR INDIVIDUAL
  // ============================================================
  Widget _buildContador(String icono, String cantidad, String etiqueta, Color color) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '$icono $cantidad',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          etiqueta,
          style: TextStyle(
            fontSize: 10,
            color: color,
          ),
        ),
      ],
    );
  }

  // ============================================================
  // BLOQUE 4.6: BOTÓN RANGO
  // ============================================================
  Widget _buildBotonRango() {
    bool activo = riegoActivo && !bloqueado;
    
    return Container(
      width: 50,
      height: 50,
      margin: const EdgeInsets.only(left: 4),
      decoration: BoxDecoration(
        color: activo ? Colors.blue : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: activo ? Colors.blue.shade700 : Colors.grey.shade400,
          width: 2,
        ),
      ),
      child: IconButton(
        icon: const Text('⚡', style: TextStyle(fontSize: 24)),
        onPressed: activo ? onRangoTap : null,
        color: Colors.white,
      ),
    );
  }
}