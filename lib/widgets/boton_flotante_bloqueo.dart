import 'package:flutter/material.dart';

// ============================================================
// BLOQUE 1: BOTÓN FLOTANTE DE BLOQUEO
// ============================================================
class BotonFlotanteBloqueo extends StatelessWidget {
  final bool bloqueado;
  final VoidCallback onToggle;

  const BotonFlotanteBloqueo({
    super.key,
    required this.bloqueado,
    required this.onToggle,
  });

  // ============================================================
  // BLOQUE 1.1: BUILD PRINCIPAL
  // ============================================================
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: bloqueado ? null : onToggle,        // Bloquear: toque simple (solo si está desbloqueado)
      onDoubleTap: bloqueado ? onToggle : null,  // Desbloquear: doble toque (solo si está bloqueado)
      child: _buildBoton(),
    );
  }

  // ============================================================
  // BLOQUE 1.2: CONSTRUCCIÓN DEL BOTÓN
  // ============================================================
  Widget _buildBoton() {
    return Container(
      width: 70,
      height: 70,
      decoration: _buildDecoracion(),
      child: _buildContenido(),
    );
  }

  // ============================================================
  // BLOQUE 1.3: DECORACIÓN
  // ============================================================
  BoxDecoration _buildDecoracion() {
    return BoxDecoration(
      color: bloqueado ? Colors.red : Colors.green,
      borderRadius: BorderRadius.circular(35),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.3),
          spreadRadius: 2,
          blurRadius: 5,
          offset: const Offset(0, 3),
        ),
      ],
    );
  }

  // ============================================================
  // BLOQUE 1.4: CONTENIDO (ICONO Y TEXTO)
  // ============================================================
  Widget _buildContenido() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            bloqueado ? '🔒' : '🔓',
            style: const TextStyle(fontSize: 24, color: Colors.white),
          ),
          Text(
            'BLOQUEO',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}