import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:app_control_riego/screens/detalle_riego.dart';

// ============================================================
// BLOQUE 1: PANTALLA DE HISTORIAL
// ============================================================
class PantallaHistorial extends StatefulWidget {
  const PantallaHistorial({super.key});

  @override
  State<PantallaHistorial> createState() => _PantallaHistorialState();
}

// ============================================================
// BLOQUE 2: ESTADO DE LA PANTALLA
// ============================================================
class _PantallaHistorialState extends State<PantallaHistorial> {
  
  // ============================================================
  // BLOQUE 2.1: VARIABLES PRINCIPALES
  // ============================================================
  List<String> _riegosIds = [];
  Map<String, Map<String, dynamic>> _riegosData = {};
  bool _cargando = true;

// ============================================================
// BLOQUE 2.2: VARIABLES DE FILTRO
// ============================================================
String? _parcelaSeleccionada;
int? _mesSeleccionado;
int? _anioSeleccionado;
List<String> _parcelasUnicas = [];
List<int> _mesesDisponibles = [];
List<int> _aniosDisponibles = [];
  // ============================================================
  // BLOQUE 2.3: INICIALIZACIÓN
  // ============================================================
  @override
  void initState() {
    super.initState();
    _cargarHistorial();
  }

// ============================================================
// BLOQUE 2.4: CARGAR HISTORIAL
// ============================================================
Future<void> _cargarHistorial() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  
  List<String>? ids = prefs.getStringList('riegos_ids');
  
  if (ids != null) {
    _riegosIds = ids.reversed.toList();
    Set<String> parcelasSet = {};
    Set<int> mesesSet = {};
    Set<int> aniosSet = {};
    
    for (String id in _riegosIds) {
      String fechaStr = prefs.getString('riego_${id}_fecha') ?? '';
      DateTime fecha = DateTime.parse(fechaStr);
      
      String fechaInicioStr = prefs.getString('riego_${id}_fecha_inicio') ?? '';
      DateTime fechaInicio = fecha;
      if (fechaInicioStr.isNotEmpty) {
        try {
          fechaInicio = DateTime.parse(fechaInicioStr);
        } catch (e) {}
      }
      
      String rapidosStr = prefs.getString('riego_${id}_rapidos') ?? '';
      String lentosStr = prefs.getString('riego_${id}_lentos') ?? '';
      
      List<Map<String, dynamic>> rapidos = [];
      List<Map<String, dynamic>> lentos = [];
      
      if (rapidosStr.isNotEmpty) {
        rapidos = rapidosStr.split(',').map((item) {
          List<String> parts = item.split(':');
          return {'surco': int.parse(parts[0]), 'tiempo': int.parse(parts[1])};
        }).toList();
      }
      
      if (lentosStr.isNotEmpty) {
        lentos = lentosStr.split(',').map((item) {
          List<String> parts = item.split(':');
          return {'surco': int.parse(parts[0]), 'tiempo': int.parse(parts[1])};
        }).toList();
      }
      
      String parcela = prefs.getString('riego_${id}_parcela') ?? '';
      parcelasSet.add(parcela);
      mesesSet.add(fecha.month);
      aniosSet.add(fecha.year);
      
      _riegosData[id] = {
        'fecha': fecha,
        'fechaInicio': fechaInicio,
        'parcela': parcela,
        'surcos': prefs.getInt('riego_${id}_surcos') ?? 0,
        'duracion': prefs.getInt('riego_${id}_duracion') ?? 0,
        'terminados': prefs.getInt('riego_${id}_terminados') ?? 0,
        'omitidos': prefs.getInt('riego_${id}_omitidos') ?? 0,
        'promedio': prefs.getDouble('riego_${id}_promedio') ?? 0,
        'rapidos': rapidos,
        'lentos': lentos,
      };
    }
    
    _parcelasUnicas = parcelasSet.toList()..sort();
    _mesesDisponibles = mesesSet.toList()..sort();
    _aniosDisponibles = aniosSet.toList()..sort();
    
    if (_aniosDisponibles.isNotEmpty) {
      _anioSeleccionado = _aniosDisponibles.last;
    }
  }
  
  setState(() {
    _cargando = false;
  });
}

  // ============================================================
// BLOQUE 2.5: FUNCIÓN DE FILTRADO
// ============================================================
List<String> get _riegosFiltrados {
  return _riegosIds.where((id) {
    var data = _riegosData[id]!;
    
    // Filtrar por parcela
    if (_parcelaSeleccionada != null && data['parcela'] != _parcelaSeleccionada) {
      return false;
    }
    
    // Filtrar por mes/año
    if (_mesSeleccionado != null && _anioSeleccionado != null) {
      DateTime fecha = data['fecha'];
      if (fecha.month != _mesSeleccionado || fecha.year != _anioSeleccionado) {
        return false;
      }
    }
    
    return true;
  }).toList();
}
  // ============================================================
// BLOQUE 2.6: NOMBRES DE MESES (SIN Ñ)
// ============================================================
String _nombreMes(int mes) {
  const meses = [
    'Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio',
    'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre'
  ];
  return meses[mes - 1];
}

  // ============================================================
  // BLOQUE 2.7: FUNCIONES DE FORMATEO
  // ============================================================
  String _formatearFecha(DateTime fecha) {
    return '${fecha.day}/${fecha.month}/${fecha.year} ${fecha.hour}:${fecha.minute.toString().padLeft(2, '0')}';
  }

  String _formatearDuracion(int segundos) {
    int horas = segundos ~/ 3600;
    int minutos = (segundos % 3600) ~/ 60;
    int segs = segundos % 60;
    
    if (horas > 0) {
      return '${horas}h ${minutos}m';
    } else {
      return '${minutos}m ${segs}s';
    }
  }

  // ============================================================
  // BLOQUE 2.8: BUILD PRINCIPAL
  // ============================================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : _riegosIds.isEmpty
              ? _buildVacio()
              : _buildContenido(),
    );
  }

  // ============================================================
  // BLOQUE 2.9: APP BAR
  // ============================================================
  AppBar _buildAppBar() {
    return AppBar(
      title: const Text('📋 Historial de Riegos'),
      backgroundColor: Colors.green,
      foregroundColor: Colors.white,
    );
  }

  // ============================================================
  // BLOQUE 2.10: VISTA VACÍA
  // ============================================================
  Widget _buildVacio() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('📭', style: TextStyle(fontSize: 64)),
          const SizedBox(height: 16),
          const Text(
            'No hay riegos guardados',
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
          const SizedBox(height: 24),
          _buildBotonVolver(),
        ],
      ),
    );
  }

  // ============================================================
  // BLOQUE 2.11: BOTÓN VOLVER
  // ============================================================
  Widget _buildBotonVolver() {
    return ElevatedButton(
      onPressed: () => Navigator.pop(context),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
      ),
      child: const Text('VOLVER'),
    );
  }

  // ============================================================
  // BLOQUE 2.12: CONTENIDO CON FILTROS
  // ============================================================
  Widget _buildContenido() {
    return Column(
      children: [
        _buildFiltros(),
        Expanded(
          child: _riegosFiltrados.isEmpty
              ? _buildSinResultados()
              : _buildLista(_riegosFiltrados),
        ),
      ],
    );
  }

 // ============================================================
// BLOQUE 2.13: FILTROS
// ============================================================
Widget _buildFiltros() {
  return Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.grey.shade50,
      border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
    ),
    child: Column(
      children: [
        // Selector de parcela
        DropdownButtonFormField<String>(
          value: _parcelaSeleccionada,
          decoration: const InputDecoration(
            labelText: '🌽 Parcela',
            border: OutlineInputBorder(),
            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          ),
          items: [
            const DropdownMenuItem<String>(
              value: null,
              child: Text('Todas las parcelas'),
            ),
            ..._parcelasUnicas.map((parcela) {
              return DropdownMenuItem<String>(
                value: parcela,
                child: Text(parcela),
              );
            }),
          ],
          onChanged: (valor) {
            setState(() {
              _parcelaSeleccionada = valor;
            });
          },
        ),
        const SizedBox(height: 8),
        
        // Selector de mes y año
        Row(
          children: [
            Expanded(
              child: DropdownButtonFormField<int>(
                value: _mesSeleccionado,
                decoration: const InputDecoration(
                  labelText: '📅 Mes',
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
                items: [
                  const DropdownMenuItem<int>(
                    value: null,
                    child: Text('Todos los meses'),
                  ),
                  ..._mesesDisponibles.map((mes) {
                    return DropdownMenuItem<int>(
                      value: mes,
                      child: Text(_nombreMes(mes)),
                    );
                  }),
                ],
                onChanged: (valor) {
                  setState(() {
                    _mesSeleccionado = valor;
                  });
                },
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: DropdownButtonFormField<int>(
                value: _anioSeleccionado,
                decoration: const InputDecoration(
                  labelText: '📅 Año',
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
                items: _aniosDisponibles.map((anio) {
                  return DropdownMenuItem<int>(
                    value: anio,
                    child: Text(anio.toString()),
                  );
                }).toList(),
                onChanged: (valor) {
                  setState(() {
                    _anioSeleccionado = valor;
                  });
                },
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

  // ============================================================
  // BLOQUE 2.14: SIN RESULTADOS DE FILTRO
  // ============================================================
  Widget _buildSinResultados() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('🔍', style: TextStyle(fontSize: 48)),
          const SizedBox(height: 16),
          const Text(
            'No hay riegos con esos filtros',
            style: TextStyle(fontSize: 16, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // ============================================================
  // BLOQUE 2.15: LISTA DE RIEGOS
  // ============================================================
  Widget _buildLista(List<String> ids) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: ids.length,
      itemBuilder: (context, index) {
        String id = ids[index];
        Map<String, dynamic> data = _riegosData[id]!;
        
        return _buildTarjetaRiego(id, data);
      },
    );
  }

 // ============================================================
// BLOQUE 2.16: TARJETA DE RIEGO (CON TOQUE LARGO)
// ============================================================
Widget _buildTarjetaRiego(String id, Map<String, dynamic> data) {
  return GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => DetalleRiego(datos: data),
        ),
      );
    },
    onLongPress: () {
      _mostrarDialogoEliminar(context, id, data['parcela'], data['fecha']);
    },
    child: Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: const Text('📅', style: TextStyle(fontSize: 24)),
        title: Text(
          data['parcela'],
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          '${_formatearFecha(data['fecha'])} - ${_formatearDuracion(data['duracion'])}',
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('🟢 ${data['terminados']}', style: const TextStyle(fontSize: 14)),
            const SizedBox(width: 8),
            Text('🟡 ${data['omitidos']}', style: const TextStyle(fontSize: 14)),
          ],
        ),
      ),
    ),
  );
}
// ============================================================
// BLOQUE 2.17: DIÁLOGO PARA ELIMINAR RIEGO
// ============================================================
void _mostrarDialogoEliminar(BuildContext context, String id, String parcela, DateTime fecha) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('🗑️ Eliminar riego'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('📅 ${_formatearFecha(fecha)}'),
            Text('🌽 $parcela'),
            const SizedBox(height: 16),
            const Text('¿Estás seguro?'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('CANCELAR'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await _eliminarRiego(id);
            },
            style: TextButton.styleFrom(
              foregroundColor: Colors.red,
            ),
            child: const Text('ELIMINAR'),
          ),
        ],
      );
    },
  );
}
// ============================================================
// BLOQUE 2.18: ELIMINAR RIEGO
// ============================================================
Future<void> _eliminarRiego(String id) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  
  // Eliminar todos los datos del riego
  await prefs.remove('riego_${id}_fecha');
  await prefs.remove('riego_${id}_fecha_inicio');
  await prefs.remove('riego_${id}_parcela');
  await prefs.remove('riego_${id}_surcos');
  await prefs.remove('riego_${id}_duracion');
  await prefs.remove('riego_${id}_terminados');
  await prefs.remove('riego_${id}_omitidos');
  await prefs.remove('riego_${id}_promedio');
  await prefs.remove('riego_${id}_rapidos');
  await prefs.remove('riego_${id}_lentos');
  
  // Actualizar la lista de IDs
  List<String>? ids = prefs.getStringList('riegos_ids');
  if (ids != null) {
    ids.remove(id);
    await prefs.setStringList('riegos_ids', ids);
  }
  
  // Recargar el historial
  setState(() {
    _cargando = true;
  });
  await _cargarHistorial();
}
}