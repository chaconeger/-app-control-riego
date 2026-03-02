// ============================================================
// IMPORTACIONES
// ============================================================
import 'dart:async';
import 'package:flutter/material.dart';
import '../widgets/bloque_parcela_surcos.dart';
import '../widgets/bloque_iniciar_finalizar.dart';
import '../widgets/bloque_cronometro.dart';
import '../widgets/bloque_contadores.dart';
import '../widgets/bloque_grid_surcos.dart';
import '../widgets/panel_rango.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../screens/pantalla_historial.dart';

// ============================================================
// PANTALLA PRINCIPAL
// ============================================================
class PantallaRiego extends StatefulWidget {
  const PantallaRiego({super.key});

  @override
  State<PantallaRiego> createState() => _PantallaRiegoState();
}

// ============================================================
// ESTADO DE LA PANTALLA
// ============================================================
class _PantallaRiegoState extends State<PantallaRiego> {
  
  // ============================================================
  // BLOQUE 1: VARIABLES DE ESTADO
  // ============================================================
  String parcelaSeleccionada = 'CHUYITA';
  int numeroSurcos = 200;
  bool riegoActivo = false;
  bool enPausa = false;
  bool bloqueado = false;
  
  final List<String> parcelas = [
    'CHUYITA',
    'JUAN ANGUIANO',
    'SERAFÍN',
  ];

  // ============================================================
  // BLOQUE 2: VARIABLES DE SURCOS Y CRONÓMETRO
  // ============================================================
  late List<String> estadosSurcos;
  late List<int> tiemposSurcos;
  Timer? _timer;
  int _segundos = 0;
  String _tiempoFormateado = '00:00:00';
  DateTime? _fechaInicio;

  // ============================================================
  // BLOQUE 3: INICIALIZACIÓN
  // ============================================================
  @override
  void initState() {
    super.initState();
    _inicializarSurcos();
  }

  void _inicializarSurcos() {
    estadosSurcos = List<String>.filled(numeroSurcos, '⚪');
    tiemposSurcos = List<int>.filled(numeroSurcos, 0);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // ============================================================
  // BLOQUE 4: FUNCIONES DEL CRONÓMETRO
  // ============================================================
  void _iniciarCronometro() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (riegoActivo && !enPausa) {
        setState(() {
          _segundos++;
          _tiempoFormateado = _formatearTiempo(_segundos);
          
          for (int i = 0; i < estadosSurcos.length; i++) {
            if (estadosSurcos[i] == '🔵') {
              tiemposSurcos[i]++;
            }
          }
        });
      }
    });
  }

  String _formatearTiempo(int segundos) {
    int horas = segundos ~/ 3600;
    int minutos = (segundos % 3600) ~/ 60;
    int segs = segundos % 60;
    return '${horas.toString().padLeft(2, '0')}:${minutos.toString().padLeft(2, '0')}:${segs.toString().padLeft(2, '0')}';
  }

  void _reiniciarCronometro() {
    _timer?.cancel();
    setState(() {
      _segundos = 0;
      _tiempoFormateado = '00:00:00';
    });
  }

  // ============================================================
  // BLOQUE 5: FUNCIONES DE CONTROL DE RIEGO
  // ============================================================
  void iniciarRiego() {
    if (bloqueado) return;
    
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(
            '🚜 INICIAR RIEGO',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.green),
            textAlign: TextAlign.center,
          ),
          content: Container(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('🌽 ', style: TextStyle(fontSize: 28)),
                    Text(
                      parcelaSeleccionada,
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('🌱 ', style: TextStyle(fontSize: 28)),
                    Text(
                      '$numeroSurcos surcos',
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                const Text(
                  '¿Estás seguro?',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
          actions: [
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.grey.shade300,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: const Text(
                      'CANCELAR',
                      style: TextStyle(fontSize: 18, color: Colors.black),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                      _iniciarRiegoConfirmado();
                    },
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: const Text(
                      'INICIAR',
                      style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  void _iniciarRiegoConfirmado() {
    setState(() {
      riegoActivo = true;
      enPausa = false;
      _fechaInicio = DateTime.now();
      
      for (int i = 0; i < estadosSurcos.length; i++) {
        estadosSurcos[i] = '⚪';
        tiemposSurcos[i] = 0;
      }
    });
    _reiniciarCronometro();
    _iniciarCronometro();
  }

  void pausarRiego() {
    if (bloqueado) return;
    setState(() {
      enPausa = true;
    });
  }

  void reanudarRiego() {
    if (bloqueado) return;
    setState(() {
      enPausa = false;
    });
  }

  // ============================================================
  // BLOQUE 6: FUNCIONES DE BLOQUEO
  // ============================================================
  void toggleBloqueo() {
    setState(() {
      bloqueado = !bloqueado;
    });
  }

  // ============================================================
  // BLOQUE 7: FUNCIÓN FINALIZAR RIEGO
  // ============================================================
  void finalizarRiego() {
    if (bloqueado) return;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return DialogoFinalizarRiego(
          tiempoTranscurrido: _tiempoFormateado,
          surcosRegados: conteoSurcos['terminados']!,
          onConfirmar: _confirmarFinalizar,
        );
      },
    );
  }

  void _confirmarFinalizar() {
    _timer?.cancel();
    
    DateTime fechaFin = DateTime.now();
    
    setState(() {
      riegoActivo = false;
      enPausa = false;
      
      for (int i = 0; i < estadosSurcos.length; i++) {
        if (estadosSurcos[i] == '⚪' || estadosSurcos[i] == '🔵') {
          estadosSurcos[i] = '🟢';
        }
      }
    });
    
    _mostrarResumenRiego(fechaFin);
  }

  // ============================================================
  // BLOQUE 7.1: FUNCIÓN PARA MOSTRAR RESUMEN
  // ============================================================
  void _mostrarResumenRiego(DateTime fechaFin) {
    if (_fechaInicio == null) return;
    
    int duracionTotal = _segundos;
    String duracionFormateada = _formatearTiempo(duracionTotal);
    
    int totalTerminados = 0;
    int sumaTiempos = 0;
    int totalOmitidos = 0;
    List<MapEntry<int, int>> tiemposSurcosList = [];
    
    for (int i = 0; i < estadosSurcos.length; i++) {
      if (estadosSurcos[i] == '🟢') {
        totalTerminados++;
        sumaTiempos += tiemposSurcos[i];
        tiemposSurcosList.add(MapEntry(i + 1, tiemposSurcos[i]));
      } else if (estadosSurcos[i] == '🟡') {
        totalOmitidos++;
      }
    }
    
    double promedio = totalTerminados > 0 ? sumaTiempos / totalTerminados : 0;
    int minutosPromedio = (promedio / 60).floor();
    int segundosPromedio = (promedio % 60).floor();
    String promedioFormateado = '${minutosPromedio}:${segundosPromedio.toString().padLeft(2, '0')} min';
    
    tiemposSurcosList.sort((a, b) => a.value.compareTo(b.value));
    
    List<MapEntry<int, int>> rapidos = tiemposSurcosList.take(5).toList();
    List<MapEntry<int, int>> lentos = tiemposSurcosList.reversed.take(5).toList();
    
    String fechaInicioStr = '${_fechaInicio!.day}/${_fechaInicio!.month}/${_fechaInicio!.year} ${_fechaInicio!.hour}:${_fechaInicio!.minute.toString().padLeft(2, '0')}';
    String fechaFinStr = '${fechaFin.day}/${fechaFin.month}/${fechaFin.year} ${fechaFin.hour}:${fechaFin.minute.toString().padLeft(2, '0')}';
    
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(
            '📋 RESUMEN DEL RIEGO',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          content: Container(
            width: double.maxFinite,
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('🌽 ', style: TextStyle(fontSize: 24)),
                          Text(
                            parcelaSeleccionada,
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      Text(
                        '🌱 $numeroSurcos surcos',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 20),
                
                _buildInfoRow('📅 Inicio:', fechaInicioStr),
                _buildInfoRow('📅 Fin:', fechaFinStr),
                _buildInfoRow('⏱️ Duración:', duracionFormateada),
                
                const Divider(height: 20),
                
                _buildInfoRow('🟢 Terminados:', '$totalTerminados surcos'),
                _buildInfoRow('🟡 Omitidos:', '$totalOmitidos surcos'),
                _buildInfoRow('⚡ Promedio:', promedioFormateado),
                
                const Divider(height: 20),
                
                if (rapidos.isNotEmpty) ...[
                  const Text('🏆 TOP 5 MÁS RÁPIDOS:', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 5),
                  ...rapidos.map((e) => _buildTopRow(e.key, e.value)),
                  const SizedBox(height: 10),
                ],
                
                if (lentos.isNotEmpty) ...[
                  const Text('🐢 TOP 5 MÁS LENTOS:', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 5),
                  ...lentos.map((e) => _buildTopRow(e.key, e.value)),
                ],
              ],
            ),
          ),
          actions: [
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () {
                      _guardarResumen(fechaFin, duracionTotal, totalTerminados, totalOmitidos, promedio, rapidos, lentos);
                      Navigator.pop(context);
                    },
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: const Text(
                      'ACEPTAR',
                      style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  // ============================================================
  // BLOQUE 7.2: FUNCIÓN AUXILIAR PARA FILAS
  // ============================================================
  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  // ============================================================
  // BLOQUE 7.3: FUNCIÓN AUXILIAR PARA TOP
  // ============================================================
  Widget _buildTopRow(int surco, int segundos) {
    int minutos = segundos ~/ 60;
    int segs = segundos % 60;
    String tiempo = '${minutos}:${segs.toString().padLeft(2, '0')}';
    
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Surco $surco:'),
          Text(tiempo, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  // ============================================================
  // BLOQUE 7.4: FUNCIÓN PARA GUARDAR EN HISTORIAL
  // ============================================================
  void _guardarResumen(DateTime fechaFin, int duracion, int terminados, int omitidos, double promedio, List rapidos, List lentos) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    
    String id = DateTime.now().millisecondsSinceEpoch.toString();
    
    await prefs.setString('riego_${id}_fecha', fechaFin.toIso8601String());
    await prefs.setString('riego_${id}_fecha_inicio', _fechaInicio!.toIso8601String());
    await prefs.setString('riego_${id}_parcela', parcelaSeleccionada);
    await prefs.setInt('riego_${id}_surcos', numeroSurcos);
    await prefs.setInt('riego_${id}_duracion', duracion);
    await prefs.setInt('riego_${id}_terminados', terminados);
    await prefs.setInt('riego_${id}_omitidos', omitidos);
    await prefs.setDouble('riego_${id}_promedio', promedio);
    
    String rapidosStr = rapidos.map((e) => '${e.key}:${e.value}').join(',');
    String lentosStr = lentos.map((e) => '${e.key}:${e.value}').join(',');
    
    await prefs.setString('riego_${id}_rapidos', rapidosStr);
    await prefs.setString('riego_${id}_lentos', lentosStr);
    
    List<String>? ids = prefs.getStringList('riegos_ids');
    if (ids == null) {
      ids = [id];
    } else {
      ids.add(id);
    }
    await prefs.setStringList('riegos_ids', ids);
  }

  // ============================================================
  // BLOQUE 8: FUNCIONES DE PANEL RANGO
  // ============================================================
  void togglePanelRango() {
    if (bloqueado) return;
    if (riegoActivo && !enPausa) {
      _abrirPanelRango();
    }
  }

  void _abrirPanelRango() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return PanelRango(
          totalSurcos: numeroSurcos,
          onAplicar: (inicio, fin, estado) {
            setState(() {
              for (int i = inicio - 1; i <= fin - 1; i++) {
                if (i >= 0 && i < estadosSurcos.length && estadosSurcos[i] != '🟡') {
                  estadosSurcos[i] = estado;
                }
              }
            });
          },
        );
      },
    );
  }

  // ============================================================
  // BLOQUE 9: FUNCIONES DE PARCELA Y SURCOS
  // ============================================================
  void cambiarParcela(String nuevaParcela) {
    if (bloqueado) return;
    setState(() {
      parcelaSeleccionada = nuevaParcela;
    });
  }

  void cambiarSurcos(int nuevosSurcos) {
    if (bloqueado) return;
    
    setState(() {
      if (nuevosSurcos > numeroSurcos) {
        int diferencia = nuevosSurcos - numeroSurcos;
        List<String> nuevosEstados = List.from(estadosSurcos);
        List<int> nuevosTiempos = List.from(tiemposSurcos);
        
        nuevosEstados.addAll(List<String>.filled(diferencia, '⚪'));
        nuevosTiempos.addAll(List<int>.filled(diferencia, 0));
        
        estadosSurcos = nuevosEstados;
        tiemposSurcos = nuevosTiempos;
      } else if (nuevosSurcos < numeroSurcos) {
        estadosSurcos = estadosSurcos.sublist(0, nuevosSurcos);
        tiemposSurcos = tiemposSurcos.sublist(0, nuevosSurcos);
      }
      numeroSurcos = nuevosSurcos;
    });
  }

  // ============================================================
  // BLOQUE 10: FUNCIÓN PARA TOCAR SURCOS
  // ============================================================
  void surcoTap(int numeroSurco) {
    if (bloqueado || !riegoActivo || enPausa) return;
    
    int index = numeroSurco - 1;
    setState(() {
      if (estadosSurcos[index] == '⚪') {
        estadosSurcos[index] = '🔵';
      } else if (estadosSurcos[index] == '🔵') {
        estadosSurcos[index] = '🟢';
      } else if (estadosSurcos[index] == '🟢') {
        estadosSurcos[index] = '⚪';
      }
    });
  }

  void cambiarEstadoManual(int index, String nuevoEstado) {
    setState(() {
      estadosSurcos[index] = nuevoEstado;
    });
  }

  // ============================================================
  // BLOQUE 11: FUNCIÓN PARA CONTAR SURCOS
  // ============================================================
  Map<String, int> get conteoSurcos {
    int pendientes = 0;
    int enRiego = 0;
    int terminados = 0;
    int omitidos = 0;
    
    for (String estado in estadosSurcos) {
      if (estado == '⚪') {
        pendientes++;
      } else if (estado == '🔵') {
        enRiego++;
      } else if (estado == '🟢') {
        terminados++;
      } else if (estado == '🟡') {
        omitidos++;
      }
    }
    
    return {
      'pendientes': pendientes,
      'enRiego': enRiego,
      'terminados': terminados,
      'omitidos': omitidos,
    };
  }

  // ============================================================
  // BLOQUE 12: BUILD - INTERFAZ DE USUARIO (CON BORDE ROJO)
  // ============================================================
  @override
  Widget build(BuildContext context) {
    Map conteo = conteoSurcos;
    
    return Container(
      decoration: BoxDecoration(
        border: bloqueado
            ? Border.all(
                color: Colors.red,
                width: 5,
              )
            : null,
      ),
      child: Scaffold(
        backgroundColor: Colors.grey[100],
        body: SafeArea(
          child: Column(
            children: [
              BloqueParcelaSurcos(
                parcelaSeleccionada: parcelaSeleccionada,
                numeroSurcos: numeroSurcos,
                riegoActivo: riegoActivo,
                bloqueado: bloqueado,
                parcelasDisponibles: parcelas,
                onParcelaChanged: cambiarParcela,
                onSurcosChanged: cambiarSurcos,
              ),
              
              BloqueIniciarFinalizar(
                riegoActivo: riegoActivo,
                bloqueado: bloqueado,
                onIniciar: iniciarRiego,
                onFinalizar: finalizarRiego,
                onHistorial: _abrirHistorial,
              ),
              
              BloqueCronometro(
                riegoActivo: riegoActivo,
                enPausa: enPausa,
                bloqueado: bloqueado,
                tiempoTranscurrido: _tiempoFormateado,
                onPausar: pausarRiego,
                onReanudar: reanudarRiego,
                onToggleBloqueo: toggleBloqueo,
              ),
              
              BloqueContadores(
                pendientes: conteo['pendientes']!,
                enRiego: conteo['enRiego']!,
                terminados: conteo['terminados']!,
                omitidos: conteo['omitidos']!,
                riegoActivo: riegoActivo,
                bloqueado: bloqueado,
                onRangoTap: togglePanelRango,
              ),
              
              Expanded(
                child: BloqueGridSurcos(
                  numeroSurcos: numeroSurcos,
                  riegoActivo: riegoActivo,
                  enPausa: enPausa,
                  bloqueado: bloqueado,
                  estadosSurcos: estadosSurcos,
                  tiemposSurcos: tiemposSurcos,
                  onSurcoTap: surcoTap,
                  onCambioEstadoManual: cambiarEstadoManual,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================
  // BLOQUE 13: FUNCIÓN PARA ABRIR HISTORIAL
  // ============================================================
  void _abrirHistorial() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PantallaHistorial()),
    );
  }
}

// ============================================================
// BLOQUE 14: DIÁLOGO FINALIZAR RIEGO
// ============================================================
class DialogoFinalizarRiego extends StatefulWidget {
  final String tiempoTranscurrido;
  final int surcosRegados;
  final VoidCallback onConfirmar;

  const DialogoFinalizarRiego({
    super.key,
    required this.tiempoTranscurrido,
    required this.surcosRegados,
    required this.onConfirmar,
  });

  @override
  State<DialogoFinalizarRiego> createState() => _DialogoFinalizarRiegoState();
}

class _DialogoFinalizarRiegoState extends State<DialogoFinalizarRiego> {
  double _progreso = 0.0;
  bool _completado = false;
  Timer? _timer;
  bool _presionando = false;

  @override
  void initState() {
    super.initState();
  }

  void _iniciarPresion() {
    _presionando = true;
    _progreso = 0.0;
    
    _timer = Timer.periodic(const Duration(milliseconds: 50), (timer) {
      if (!_presionando) {
        timer.cancel();
        return;
      }
      
      setState(() {
        _progreso += 0.01;
        if (_progreso >= 1.0) {
          _progreso = 1.0;
          _completado = true;
          _presionando = false;
          timer.cancel();
          
          Navigator.pop(context);
          widget.onConfirmar();
        }
      });
    });
  }

  void _cancelarPresion() {
    setState(() {
      _presionando = false;
      _progreso = 0.0;
    });
    _timer?.cancel();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('¿FINALIZAR RIEGO?', style: TextStyle(fontWeight: FontWeight.bold)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                Text('Tiempo: ${widget.tiempoTranscurrido}', style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 4),
                Text('Surcos regados: ${widget.surcosRegados}', style: const TextStyle(fontSize: 16)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          
          GestureDetector(
            onLongPressStart: (_) => _iniciarPresion(),
            onLongPressEnd: (_) => _cancelarPresion(),
            onLongPressCancel: _cancelarPresion,
            child: Container(
              width: double.infinity,
              height: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _completado ? Colors.green : Colors.red.shade200,
                  width: 2,
                ),
              ),
              child: Stack(
                children: [
                  Container(
                    width: MediaQuery.of(context).size.width * 0.5 * _progreso,
                    height: 80,
                    decoration: BoxDecoration(
                      color: _completado ? Colors.green : Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'ACEPTAR',
                          style: TextStyle(
                            color: _completado ? Colors.green : Colors.red,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                        if (!_completado)
                          Text(
                            'Mantén presionado ${(5 - (_progreso * 5)).ceil()}s',
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 12,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 10),
          
          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: () => Navigator.pop(context),
              style: TextButton.styleFrom(
                backgroundColor: Colors.grey.shade200,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'CANCELAR',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}