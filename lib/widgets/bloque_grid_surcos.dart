import 'package:flutter/material.dart';

// ============================================================
// BLOQUE 5: GRID DE SURCOS
// ============================================================
class BloqueGridSurcos extends StatelessWidget {
  
  // ============================================================
  // BLOQUE 5.1: VARIABLES
  // ============================================================
  final int numeroSurcos;
  final bool riegoActivo;
  final bool enPausa;
  final bool bloqueado;
  final List<String> estadosSurcos;
  final List<int> tiemposSurcos;
  final Function(int) onSurcoTap;
  final Function(int, String) onCambioEstadoManual;

  const BloqueGridSurcos({
    super.key,
    required this.numeroSurcos,
    required this.riegoActivo,
    required this.enPausa,
    required this.bloqueado,
    required this.estadosSurcos,
    required this.tiemposSurcos,
    required this.onSurcoTap,
    required this.onCambioEstadoManual,
  });

  // ============================================================
  // BLOQUE 5.2: BUILD PRINCIPAL
  // ============================================================
  @override
  Widget build(BuildContext context) {
    bool activo = riegoActivo && !enPausa;
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: GridView.builder(
        padding: const EdgeInsets.all(8),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 5,
          childAspectRatio: 0.9,
          crossAxisSpacing: 6,
          mainAxisSpacing: 6,
        ),
        itemCount: numeroSurcos,
        itemBuilder: (context, index) {
          String estado = estadosSurcos[index];
          int tiempo = tiemposSurcos[index];
          
          // Definir colores
          Color colorTexto;
          switch(estado) {
            case '🔵':
              colorTexto = Colors.blue.shade800;
              break;
            case '🟢':
              colorTexto = Colors.green.shade800;
              break;
            case '🟡':
              colorTexto = Colors.amber.shade800;
              break;
            default:
              colorTexto = activo ? Colors.black : Colors.grey.shade500;
          }
          
          Color colorFondo = bloqueado 
              ? Colors.grey.shade300 
              : (activo ? Colors.grey.shade100 : Colors.grey.shade200);
          
          Color colorBorde = bloqueado 
              ? Colors.grey.shade400 
              : (activo ? Colors.grey.shade400 : Colors.grey.shade300);
          
          // Formatear tiempo
          String tiempoFormateado = 
              '${(tiempo ~/ 60).toString().padLeft(2, '0')}:${(tiempo % 60).toString().padLeft(2, '0')}';
          
          return GestureDetector(
            onTap: (activo && !bloqueado && estado != '🟡') ? () => onSurcoTap(index + 1) : null,
            onLongPress: (activo && !bloqueado) ? () {
              showDialog(
                context: context,
                builder: (dialogContext) {
                  return AlertDialog(
                    title: Text('Surco ${index + 1}'),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ListTile(
                          leading: const Text('⚪', style: TextStyle(fontSize: 24)),
                          title: const Text('Pendiente'),
                          selected: estado == '⚪',
                          onTap: () {
                            Navigator.pop(dialogContext);
                            onCambioEstadoManual(index, '⚪');
                          },
                        ),
                        ListTile(
                          leading: const Text('🔵', style: TextStyle(fontSize: 24)),
                          title: const Text('En riego'),
                          selected: estado == '🔵',
                          onTap: () {
                            Navigator.pop(dialogContext);
                            onCambioEstadoManual(index, '🔵');
                          },
                        ),
                        ListTile(
                          leading: const Text('🟢', style: TextStyle(fontSize: 24)),
                          title: const Text('Terminado'),
                          selected: estado == '🟢',
                          onTap: () {
                            Navigator.pop(dialogContext);
                            onCambioEstadoManual(index, '🟢');
                          },
                        ),
                        ListTile(
                          leading: const Text('🟡', style: TextStyle(fontSize: 24)),
                          title: const Text('Omitido'),
                          selected: estado == '🟡',
                          onTap: () {
                            Navigator.pop(dialogContext);
                            onCambioEstadoManual(index, '🟡');
                          },
                        ),
                      ],
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(dialogContext),
                        child: const Text('CANCELAR'),
                      ),
                    ],
                  );
                },
              );
            } : null,
            child: Container(
              decoration: BoxDecoration(
                color: colorFondo,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: colorBorde, width: 2),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(estado, style: const TextStyle(fontSize: 14)),
                  const SizedBox(height: 2),
                  Text(
                    '${index + 1}',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: colorTexto),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    tiempoFormateado,
                    style: TextStyle(fontSize: 14, color: bloqueado ? Colors.grey.shade500 : Colors.grey.shade700),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}