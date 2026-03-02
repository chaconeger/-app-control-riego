import 'package:flutter/material.dart';

// ============================================================
// BLOQUE 6: BOTÓN FLOTANTE RANGO
// ============================================================
class BotonFlotanteRango extends StatelessWidget {
  
  // ============================================================
  // BLOQUE 6.1: VARIABLES
  // ============================================================
  final bool activo;
  final VoidCallback onTap;

  const BotonFlotanteRango({
    super.key,
    required this.activo,
    required this.onTap,
  });

  // ============================================================
  // BLOQUE 6.2: BUILD PRINCIPAL
  // ============================================================
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: activo ? onTap : null,
      child: _buildBoton(),
    );
  }

  // ============================================================
  // BLOQUE 6.3: DISEÑO DEL BOTÓN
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
  // BLOQUE 6.4: DECORACIÓN
  // ============================================================
  BoxDecoration _buildDecoracion() {
    return BoxDecoration(
      color: activo ? Colors.blue : Colors.grey.shade400,
      borderRadius: BorderRadius.circular(35),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.3),
          spreadRadius: 2,
          blurRadius: 5,
          offset: const Offset(0, 3),
        ),
      ],
    );
  }

  // ============================================================
  // BLOQUE 6.5: CONTENIDO (ICONO Y TEXTO)
  // ============================================================
  Widget _buildContenido() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('⚡', style: TextStyle(fontSize: 24, color: Colors.white)),
          Text(
            'RANGO',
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