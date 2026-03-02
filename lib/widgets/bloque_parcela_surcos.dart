import 'package:flutter/material.dart';

// ============================================================
// BLOQUE 1: PARCELA Y SURCOS
// ============================================================
class BloqueParcelaSurcos extends StatelessWidget {
 // ============================================================
// BLOQUE 1.1: VARIABLES
// ============================================================
final String parcelaSeleccionada;
final int numeroSurcos;
final bool riegoActivo;
final bool bloqueado;  // ← NUEVA
final List<String> parcelasDisponibles;
final ValueChanged<String> onParcelaChanged;
final ValueChanged<int> onSurcosChanged;

  const BloqueParcelaSurcos({
  super.key,
  required this.parcelaSeleccionada,
  required this.numeroSurcos,
  required this.riegoActivo,
  required this.bloqueado,  // ← NUEVA
  required this.parcelasDisponibles,
  required this.onParcelaChanged,
  required this.onSurcosChanged,
});

  // ============================================================
  // BLOQUE 1.2: BUILD PRINCIPAL
  // ============================================================
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: _buildDecoracion(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildEtiquetas(),
          const SizedBox(height: 4),
          _buildCampos(context),
        ],
      ),
    );
  }

  // ============================================================
  // BLOQUE 1.3: DECORACIÓN DEL CONTENEDOR
  // ============================================================
  BoxDecoration _buildDecoracion() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.3),
          spreadRadius: 1,
          blurRadius: 3,
          offset: const Offset(0, 2),
        ),
      ],
    );
  }

  // ============================================================
  // BLOQUE 1.4: ETIQUETAS CON ICONOS
  // ============================================================
  Widget _buildEtiquetas() {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Padding(
            padding: const EdgeInsets.only(left: 30),
            child: Row(
              children: [
                const Text('🌽', style: TextStyle(fontSize: 18)),
                const SizedBox(width: 6),
                Text(
                  'PARCELA',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          flex: 2,
          child: Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Row(
              children: [
                const Text('🌱', style: TextStyle(fontSize: 18)),
                const SizedBox(width: 6),
                Text(
                  'SURCOS',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // BLOQUE 1.5: CAMPOS DE SELECCIÓN
  // ============================================================
  Widget _buildCampos(BuildContext context) {
    return Row(
      children: [
        _buildCampoParcela(context),
        const SizedBox(width: 8),
        _buildCampoSurcos(context),
      ],
    );
  }

  // ============================================================
  // BLOQUE 1.6: CAMPO DE PARCELA
  // ============================================================
  Widget _buildCampoParcela(BuildContext context) {
    return Expanded(
      flex: 3,
      child: Row(
        children: [
          const SizedBox(width: 4),
          Expanded(
              child: GestureDetector(
                onTap: riegoActivo ? null : () => _mostrarSelectorParcela(context),  // ← NUEVA
                child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade400, width: 2),
                  borderRadius: BorderRadius.circular(8),
                  color: riegoActivo ? Colors.grey.shade200 : Colors.white,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                   Text(
                  parcelaSeleccionada,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: riegoActivo ? Colors.grey.shade600 : Colors.black,
                  ),
                  overflow: TextOverflow.ellipsis,  // ← NUEVA LÍNEA
                  maxLines: 1,                       // ← NUEVA LÍNEA
),
                    Icon(
                      Icons.arrow_drop_down,
                      size: 24,
                      color: riegoActivo ? Colors.grey.shade400 : Colors.black,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // BLOQUE 1.7: CAMPO DE SURCOS
  // ============================================================
  Widget _buildCampoSurcos(BuildContext context) {
    return Expanded(
      flex: 2,
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
  if (bloqueado) return;
  _mostrarSelectorSurcos(context);
},
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade400, width: 2),
                  borderRadius: BorderRadius.circular(8),
                  color: riegoActivo ? Colors.grey.shade200 : Colors.white,
                ),
                child: Text(
                  numeroSurcos.toString(),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: riegoActivo ? Colors.grey.shade600 : Colors.black,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
          const SizedBox(width: 4),
          _buildBotonEditar(context),
        ],
      ),
    );
  }

 // ============================================================
// BLOQUE 1.8: BOTÓN 📝 (CON BLOQUEO)
// ============================================================
Widget _buildBotonEditar(BuildContext context) {
  bool activo = !bloqueado;  // Activo solo si NO está bloqueado
  
  return GestureDetector(
    onTap: activo ? () => _mostrarSelectorSurcos(context) : null,
    child: Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: activo ? Colors.green.shade50 : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: activo ? Colors.green.shade200 : Colors.grey.shade400,
          width: 2,
        ),
      ),
      child: Text(
        '📝',
        style: TextStyle(
          fontSize: 22,
          color: activo ? Colors.black87 : Colors.grey.shade600,
        ),
      ),
    ),
  );
}

  // ============================================================
  // BLOQUE 1.9: SELECTOR DE PARCELA
  // ============================================================
  void _mostrarSelectorParcela(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Seleccionar Parcela'),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: parcelasDisponibles.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(parcelasDisponibles[index]),
                  onTap: () {
                    onParcelaChanged(parcelasDisponibles[index]);
                    Navigator.pop(context);
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }
// ============================================================
// BLOQUE 1.10: SELECTOR DE SURCOS (CORREGIDO)
// ============================================================
void _mostrarSelectorSurcos(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      int tempNumero = numeroSurcos;  // ← VALOR ACTUAL, NO 200
      
      return StatefulBuilder(
        builder: (context, setState) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('CANTIDAD DE SURCOS', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(12)),
                    child: Center(child: Text('🚜 $tempNumero', style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold))),
                  ),
                  const SizedBox(height: 20),
                  _buildTecladoNumerico(
                    context, 
                    tempNumero, 
                    riegoActivo,
                    numeroSurcos,
                    (nuevoValor) { setState(() { tempNumero = nuevoValor; }); }
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.grey.shade300, padding: const EdgeInsets.symmetric(vertical: 16)),
                      child: const Text('CANCELAR', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}
// ============================================================
// BLOQUE 1.11: TECLADO NUMÉRICO (CORREGIDO)
// ============================================================
Widget _buildTecladoNumerico(
  BuildContext context,
  int tempNumero,
  bool riegoActivo,
  int numeroSurcosActual,
  Function(int) onNumeroCambiado,
) {
  return Column(
    children: [
      // Fila 1: 1 2 3
      Row(
        children: [
          _buildBotonNumero('1', () {
            if (tempNumero == 200 || tempNumero == numeroSurcosActual) {
              onNumeroCambiado(1); // Primer dígito: reemplaza
            } else {
              int nuevo = tempNumero * 10 + 1;
              if (nuevo > 1000) nuevo = 1000;
              onNumeroCambiado(nuevo); // Siguientes dígitos: agrega
            }
          }),
          _buildBotonNumero('2', () {
            if (tempNumero == 200 || tempNumero == numeroSurcosActual) {
              onNumeroCambiado(2);
            } else {
              int nuevo = tempNumero * 10 + 2;
              if (nuevo > 1000) nuevo = 1000;
              onNumeroCambiado(nuevo);
            }
          }),
          _buildBotonNumero('3', () {
            if (tempNumero == 200 || tempNumero == numeroSurcosActual) {
              onNumeroCambiado(3);
            } else {
              int nuevo = tempNumero * 10 + 3;
              if (nuevo > 1000) nuevo = 1000;
              onNumeroCambiado(nuevo);
            }
          }),
        ],
      ),
      const SizedBox(height: 8),
      
      // Fila 2: 4 5 6
      Row(
        children: [
          _buildBotonNumero('4', () {
            if (tempNumero == 200 || tempNumero == numeroSurcosActual) {
              onNumeroCambiado(4);
            } else {
              int nuevo = tempNumero * 10 + 4;
              if (nuevo > 1000) nuevo = 1000;
              onNumeroCambiado(nuevo);
            }
          }),
          _buildBotonNumero('5', () {
            if (tempNumero == 200 || tempNumero == numeroSurcosActual) {
              onNumeroCambiado(5);
            } else {
              int nuevo = tempNumero * 10 + 5;
              if (nuevo > 1000) nuevo = 1000;
              onNumeroCambiado(nuevo);
            }
          }),
          _buildBotonNumero('6', () {
            if (tempNumero == 200 || tempNumero == numeroSurcosActual) {
              onNumeroCambiado(6);
            } else {
              int nuevo = tempNumero * 10 + 6;
              if (nuevo > 1000) nuevo = 1000;
              onNumeroCambiado(nuevo);
            }
          }),
        ],
      ),
      const SizedBox(height: 8),
      
      // Fila 3: 7 8 9
      Row(
        children: [
          _buildBotonNumero('7', () {
            if (tempNumero == 200 || tempNumero == numeroSurcosActual) {
              onNumeroCambiado(7);
            } else {
              int nuevo = tempNumero * 10 + 7;
              if (nuevo > 1000) nuevo = 1000;
              onNumeroCambiado(nuevo);
            }
          }),
          _buildBotonNumero('8', () {
            if (tempNumero == 200 || tempNumero == numeroSurcosActual) {
              onNumeroCambiado(8);
            } else {
              int nuevo = tempNumero * 10 + 8;
              if (nuevo > 1000) nuevo = 1000;
              onNumeroCambiado(nuevo);
            }
          }),
          _buildBotonNumero('9', () {
            if (tempNumero == 200 || tempNumero == numeroSurcosActual) {
              onNumeroCambiado(9);
            } else {
              int nuevo = tempNumero * 10 + 9;
              if (nuevo > 1000) nuevo = 1000;
              onNumeroCambiado(nuevo);
            }
          }),
        ],
      ),
      const SizedBox(height: 8),
      
      // Fila 4: ⌫ 0 ✓
      Row(
        children: [
          // Botón Borrar
          Expanded(
            child: GestureDetector(
              onTap: () {
                int nuevoNumero = tempNumero ~/ 10;
                if (nuevoNumero == 0) nuevoNumero = 200;
                onNumeroCambiado(nuevoNumero);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  color: Colors.orange.shade100,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.orange.shade400, width: 2),
                ),
                child: const Center(
                  child: Text(
                    '⌫',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          
          // Botón 0
          _buildBotonNumero('0', () {
            if (tempNumero == 200 || tempNumero == numeroSurcosActual) {
              onNumeroCambiado(0);
            } else {
              int nuevo = tempNumero * 10 + 0;
              if (nuevo > 1000) nuevo = 1000;
              onNumeroCambiado(nuevo);
            }
          }),
          const SizedBox(width: 8),
          
          // Botón OK (CON VALIDACIÓN)
          Expanded(
            child: GestureDetector(
              onTap: () {
                int finalNumero = tempNumero == 0 ? 200 : tempNumero;
                
                // Validar: si riego activo, no permitir reducir
                if (riegoActivo && finalNumero < numeroSurcosActual) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('No puedes reducir surcos durante el riego'),
                      backgroundColor: Colors.red,
                      duration: Duration(seconds: 2),
                    ),
                  );
                  return;
                }
                
                onNumeroCambiado(finalNumero);
                onSurcosChanged(finalNumero);
                Navigator.pop(context);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.green.shade700, width: 2),
                ),
                child: const Center(
                  child: Text(
                    '✓',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ],
  );
}
// ============================================================
// BLOQUE 1.12: BOTÓN DE NÚMERO INDIVIDUAL
// ============================================================
Widget _buildBotonNumero(String numero, VoidCallback onTap) {
  return Expanded(
    child: GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 2),
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade400, width: 2),
        ),
        child: Center(
          child: Text(
            numero,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    ),
  );
}
  // ============================================================
  // BLOQUE 1.13: FUNCIÓN AUXILIAR PARA ACTUALIZAR NÚMERO
  // ============================================================
  int _actualizarNumero(int actual, int digito) {
    if (actual == 200) {
      return digito;
    } else {
      int nuevo = actual * 10 + digito;
      return nuevo > 1000 ? 1000 : nuevo;
    }
  }
}