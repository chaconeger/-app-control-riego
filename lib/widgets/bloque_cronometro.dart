import 'package:flutter/material.dart';

// ============================================================
// BLOQUE 3: CRONÓMETRO + CONTROLES
// ============================================================
class BloqueCronometro extends StatelessWidget {
  
  // ============================================================
  // BLOQUE 3.1: VARIABLES
  // ============================================================
  final bool riegoActivo;
  final bool enPausa;
  final bool bloqueado;
  final String tiempoTranscurrido;
  final VoidCallback onPausar;
  final VoidCallback onReanudar;
  final VoidCallback onToggleBloqueo;

  const BloqueCronometro({
    super.key,
    required this.riegoActivo,
    required this.enPausa,
    required this.bloqueado,
    required this.tiempoTranscurrido,
    required this.onPausar,
    required this.onReanudar,
    required this.onToggleBloqueo,
  });

  // ============================================================
  // BLOQUE 3.2: BUILD PRINCIPAL
  // ============================================================
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        children: [
          _buildCronometro(),
          const SizedBox(width: 8),
          _buildBotonPausa(),
          const SizedBox(width: 8),
          _buildBotonPlay(),
          const SizedBox(width: 8),
          _buildBotonBloqueo(),
        ],
      ),
    );
  }

  // ============================================================
  // BLOQUE 3.3: CRONÓMETRO (TAMAÑO NORMAL)
  // ============================================================
  Widget _buildCronometro() {
    return Expanded(
      flex: 2,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: riegoActivo ? Colors.blue.shade50 : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: riegoActivo ? Colors.blue.shade300 : Colors.grey.shade400,
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            '⏱️ $tiempoTranscurrido',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: riegoActivo ? Colors.blue.shade800 : Colors.grey.shade600,
            ),
          ),
        ),
      ),
    );
  }

  // ============================================================
  // BLOQUE 3.4: BOTÓN PAUSA (TAMAÑO NORMAL)
  // ============================================================
  Widget _buildBotonPausa() {
    bool activo = riegoActivo && !enPausa && !bloqueado;
    
    return Expanded(
      child: GestureDetector(
        onTap: activo ? onPausar : null,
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
          child: const Center(
            child: Text(
              '⏸️',
              style: TextStyle(fontSize: 20),
            ),
          ),
        ),
      ),
    );
  }

  // ============================================================
  // BLOQUE 3.5: BOTÓN PLAY (TAMAÑO NORMAL)
  // ============================================================
  Widget _buildBotonPlay() {
    bool activo = riegoActivo && enPausa && !bloqueado;
    
    return Expanded(
      child: GestureDetector(
        onTap: activo ? onReanudar : null,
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
          child: const Center(
            child: Text(
              '▶️',
              style: TextStyle(fontSize: 20),
            ),
          ),
        ),
      ),
    );
  }

  // ============================================================
  // BLOQUE 3.6: BOTÓN BLOQUEO (TAMAÑO NORMAL)
  // ============================================================
  Widget _buildBotonBloqueo() {
    bool activo = riegoActivo;
    
    return Expanded(
      child: GestureDetector(
        onTap: activo && !bloqueado ? onToggleBloqueo : null,
        onDoubleTap: activo && bloqueado ? onToggleBloqueo : null,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: activo 
                ? (bloqueado ? Colors.red : Colors.green)
                : Colors.grey.shade300,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: activo 
                  ? (bloqueado ? Colors.red : Colors.green)
                  : Colors.grey.shade400,
              width: 2,
            ),
          ),
          child: Center(
            child: Text(
              bloqueado ? '🔒' : '🔓',
              style: const TextStyle(fontSize: 20),
            ),
          ),
        ),
      ),
    );
  }
}