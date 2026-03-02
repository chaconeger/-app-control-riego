import 'package:flutter/material.dart';

// ============================================================
// BLOQUE 7: PANEL DE RANGO (VERSIÓN FINAL)
// ============================================================
class PanelRango extends StatefulWidget {
  final int totalSurcos;
  final Function(int, int, String) onAplicar;

  const PanelRango({
    super.key,
    required this.totalSurcos,
    required this.onAplicar,
  });

  @override
  State<PanelRango> createState() => _PanelRangoState();
}

// ============================================================
// BLOQUE 7.1: ESTADO DEL PANEL
// ============================================================
class _PanelRangoState extends State<PanelRango> {
  // ============================================================
  // BLOQUE 7.1.1: VARIABLES
  // ============================================================
  int _inicio = 1;
  late int _fin;
  String _estadoSeleccionado = '⚪';
  String _campoActivo = 'inicio';
  String _inicioTexto = '1';
  String _finTexto = '';
  bool _primerDigitoInicio = true;
  bool _primerDigitoFin = true;

  // ============================================================
  // BLOQUE 7.1.2: INICIALIZACIÓN
  // ============================================================
  @override
  void initState() {
    super.initState();
    _fin = widget.totalSurcos;
    _finTexto = _fin.toString();
  }

  // ============================================================
  // BLOQUE 7.1.3: FUNCIÓN DEL TECLADO
  // ============================================================
  void _teclaPresionada(String tecla) {
    setState(() {
      if (_campoActivo == 'inicio') {
        if (tecla == '⌫') {
          if (_inicioTexto.length > 1) {
            _inicioTexto = _inicioTexto.substring(0, _inicioTexto.length - 1);
          } else {
            _inicioTexto = '';
          }
          _primerDigitoInicio = false;
        } else if (tecla != '✓') {
          if (_primerDigitoInicio || _inicioTexto.isEmpty) {
            _inicioTexto = tecla;
            _primerDigitoInicio = false;
          } else {
            _inicioTexto = _inicioTexto + tecla;
          }
        }
        
        _inicio = int.tryParse(_inicioTexto) ?? 1;
        
      } else {
        if (tecla == '⌫') {
          if (_finTexto.length > 1) {
            _finTexto = _finTexto.substring(0, _finTexto.length - 1);
          } else {
            _finTexto = '';
          }
          _primerDigitoFin = false;
        } else if (tecla != '✓') {
          if (_primerDigitoFin || _finTexto.isEmpty) {
            _finTexto = tecla;
            _primerDigitoFin = false;
          } else {
            _finTexto = _finTexto + tecla;
          }
        }
        
        _fin = int.tryParse(_finTexto) ?? widget.totalSurcos;
      }
    });
  }

  // ============================================================
  // BLOQUE 7.1.4: VALIDACIÓN PARA BOTÓN APLICAR
  // ============================================================
  bool get _rangoValido {
    if (_inicioTexto.isEmpty || _finTexto.isEmpty) return false;
    
    int inicio = int.tryParse(_inicioTexto) ?? 1;
    int fin = int.tryParse(_finTexto) ?? 1;
    
    return inicio >= 1 && 
           fin <= widget.totalSurcos && 
           inicio <= fin;
  }

  // ============================================================
  // BLOQUE 7.1.5: BUILD PRINCIPAL
  // ============================================================
  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: _buildDecoracionPanel(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildTitulo(),
            const SizedBox(height: 20),
            _buildSelectorRango(),
            const SizedBox(height: 20),
            _buildTeclado(),
            const SizedBox(height: 20),
            _buildSelectorEstado(),
            const SizedBox(height: 20),
            _buildBotonesAccion(),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // BLOQUE 7.1.6: DECORACIÓN DEL PANEL
  // ============================================================
  BoxDecoration _buildDecoracionPanel() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.3),
          spreadRadius: 2,
          blurRadius: 10,
          offset: const Offset(0, 5),
        ),
      ],
    );
  }

  // ============================================================
  // BLOQUE 7.1.7: TÍTULO
  // ============================================================
  Widget _buildTitulo() {
    return const Text(
      'RANGO DE SURCOS',
      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    );
  }

  // ============================================================
  // BLOQUE 7.1.8: SELECTOR DE RANGO
  // ============================================================
  Widget _buildSelectorRango() {
    return Row(
      children: [
        Expanded(
          child: _buildCampoRango('INICIO', _inicioTexto, _campoActivo == 'inicio'),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Text('al', style: TextStyle(fontSize: 18)),
        ),
        Expanded(
          child: _buildCampoRango('FIN', _finTexto, _campoActivo == 'fin'),
        ),
      ],
    );
  }

  // ============================================================
  // BLOQUE 7.1.9: CAMPO DE RANGO INDIVIDUAL
  // ============================================================
  Widget _buildCampoRango(String etiqueta, String valor, bool activo) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _campoActivo = etiqueta == 'INICIO' ? 'inicio' : 'fin';
          if (etiqueta == 'INICIO') {
            _primerDigitoInicio = true;
          } else {
            _primerDigitoFin = true;
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(
            color: activo ? Colors.blue : Colors.grey.shade400,
            width: activo ? 3 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
          color: activo ? Colors.blue.shade50 : Colors.white,
        ),
        child: Column(
          children: [
            Text(
              etiqueta,
              style: TextStyle(
                fontSize: 14,
                color: activo ? Colors.blue : Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              valor.isEmpty ? ' ' : valor,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: activo ? Colors.blue : Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // BLOQUE 7.1.10: TECLADO NUMÉRICO
  // ============================================================
  Widget _buildTeclado() {
    return Column(
      children: [
        Row(
          children: [
            _buildBotonTecla('1'),
            _buildBotonTecla('2'),
            _buildBotonTecla('3'),
            _buildBotonTecla('4'),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            _buildBotonTecla('5'),
            _buildBotonTecla('6'),
            _buildBotonTecla('7'),
            _buildBotonTecla('8'),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            _buildBotonTecla('9'),
            _buildBotonTecla('0'),
            _buildBotonTecla('⌫'),
            _buildBotonTecla('✓'),
          ],
        ),
      ],
    );
  }

  // ============================================================
  // BLOQUE 7.1.11: BOTÓN DEL TECLADO
  // ============================================================
  Widget _buildBotonTecla(String tecla) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: GestureDetector(
          onTap: () => _teclaPresionada(tecla),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: tecla == '✓' 
                  ? Colors.green 
                  : (tecla == '⌫' ? Colors.orange.shade100 : Colors.grey.shade200),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: tecla == '✓' 
                    ? Colors.green.shade700 
                    : (tecla == '⌫' ? Colors.orange.shade400 : Colors.grey.shade400),
                width: 2,
              ),
            ),
            child: Center(
              child: Text(
                tecla,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: tecla == '✓' 
                      ? Colors.white 
                      : (tecla == '⌫' ? Colors.orange.shade800 : Colors.black),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ============================================================
  // BLOQUE 7.1.12: SELECTOR DE ESTADO
  // ============================================================
  Widget _buildSelectorEstado() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        _buildChipEstado('⚪', 'PENDIENTE'),
        _buildChipEstado('🔵', 'EN RIEGO'),
        _buildChipEstado('🟢', 'TERMINADO'),
        //_buildChipEstado('🟡', 'OMITIDO'),
      ],
    );
  }

  // ============================================================
  // BLOQUE 7.1.13: CHIP DE ESTADO
  // ============================================================
  Widget _buildChipEstado(String icono, String texto) {
    bool seleccionado = _estadoSeleccionado == icono;
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _estadoSeleccionado = icono;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          border: Border.all(
            color: seleccionado ? Colors.blue : Colors.grey.shade300,
            width: seleccionado ? 3 : 1,
          ),
          borderRadius: BorderRadius.circular(30),
          color: seleccionado ? Colors.blue.shade50 : Colors.white,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(icono, style: const TextStyle(fontSize: 18)),
            const SizedBox(width: 6),
            Text(
              texto,
              style: TextStyle(
                fontSize: 14,
                fontWeight: seleccionado ? FontWeight.bold : FontWeight.normal,
                color: seleccionado ? Colors.blue.shade800 : Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // BLOQUE 7.1.14: BOTONES DE ACCIÓN
  // ============================================================
  Widget _buildBotonesAccion() {
    return Row(
      children: [
        Expanded(
          child: _buildBotonCancelar(),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildBotonAplicar(),
        ),
      ],
    );
  }

  // ============================================================
  // BLOQUE 7.1.15: BOTÓN CANCELAR
  // ============================================================
  Widget _buildBotonCancelar() {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).pop();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Center(
          child: Text(
            'CANCELAR',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  // ============================================================
  // BLOQUE 7.1.16: BOTÓN APLICAR (CON VALIDACIÓN)
  // ============================================================
  Widget _buildBotonAplicar() {
    bool valido = _rangoValido;
    
    return GestureDetector(
      onTap: valido ? () {
        int inicio = int.parse(_inicioTexto);
        int fin = int.parse(_finTexto);
        widget.onAplicar(inicio, fin, _estadoSeleccionado);
        Navigator.of(context).pop();
      } : null,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: valido ? Colors.blue : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(
            'APLICAR',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: valido ? Colors.white : Colors.grey.shade600,
            ),
          ),
        ),
      ),
    );
  }
}