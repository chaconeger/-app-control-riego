import 'package:flutter/material.dart';
import 'package:app_control_riego/screens/pantalla_historial.dart';

// ============================================================
// BLOQUE 2: INICIAR / FINALIZAR / HISTORIAL
// ============================================================
class BloqueIniciarFinalizar extends StatelessWidget {
  
  // ============================================================
  // BLOQUE 2.1: VARIABLES
  // ============================================================
  final bool riegoActivo;
  final bool bloqueado;
  final VoidCallback onIniciar;
  final VoidCallback onFinalizar;
  final VoidCallback onHistorial;

  const BloqueIniciarFinalizar({
    super.key,
    required this.riegoActivo,
    required this.bloqueado,
    required this.onIniciar,
    required this.onFinalizar,
    required this.onHistorial,
  });

 // ============================================================
// BLOQUE 2.2: BUILD PRINCIPAL
// ============================================================
@override
Widget build(BuildContext context) {
  return Container(
    padding: const EdgeInsets.all(8),
    margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    child: Row(
      children: [
        Expanded(
          flex: 2,
          child: _buildBotonIniciar(),
        ),
        const SizedBox(width: 8),
        Expanded(
          flex: 2,
          child: _buildBotonFinalizar(),
        ),
        const SizedBox(width: 8),
        _buildBotonHistorial(context),  // ← AQUÍ PASAS EL CONTEXT
      ],
    ),
  );
}

  // ============================================================
  // BLOQUE 2.3: BOTÓN INICIAR (CON TEXTO)
  // ============================================================
  Widget _buildBotonIniciar() {
    bool activo = !riegoActivo && !bloqueado;
    
    return GestureDetector(
      onTap: activo ? onIniciar : null,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: activo ? Colors.green : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: activo ? Colors.green : Colors.grey.shade400,
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            'INICIAR RIEGO',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: activo ? Colors.white : Colors.grey.shade600,
            ),
          ),
        ),
      ),
    );
  }

  // ============================================================
  // BLOQUE 2.4: BOTÓN FINALIZAR (CON TEXTO)
  // ============================================================
  Widget _buildBotonFinalizar() {
    bool activo = riegoActivo && !bloqueado;
    
    return GestureDetector(
      onTap: activo ? onFinalizar : null,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: activo ? Colors.red : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: activo ? Colors.red : Colors.grey.shade400,
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            'FINALIZAR RIEGO',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: activo ? Colors.white : Colors.grey.shade600,
            ),
          ),
        ),
      ),
    );
  }

// ============================================================
// BLOQUE 2.5: BOTÓN HISTORIAL
// ============================================================
Widget _buildBotonHistorial(BuildContext context) {
  return GestureDetector(
    onTap: () {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => const PantallaHistorial()),
      );
    },
    child: Container(
      width: 50,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.blue.shade700,
          width: 2,
        ),
      ),
      child: const Center(
        child: Text(
          '📋',
          style: TextStyle(fontSize: 20),
        ),
      ),
    ),
  );
}
}