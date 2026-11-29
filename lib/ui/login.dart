
import 'dart:async';
import 'package:flutter/material.dart';
import '../estado/proveedor.dart';
import 'comunes.dart';

class PantallaLogin extends StatefulWidget {
  const PantallaLogin({super.key});

  @override
  State<PantallaLogin> createState() => _PantallaLoginState();
}

class _PantallaLoginState extends State<PantallaLogin> {
  final _u = TextEditingController();
  final _c = TextEditingController();

  String? _eu, _ec, _general;
  bool _ver = false;
  Timer? _t;

  @override
  void initState() {
    super.initState();
    _t = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    _u.dispose();
    _c.dispose();
    super.dispose();
  }

  void _ingresar() {
    final s = Estado.de(context);

    setState(() {
      _eu = _u.text.trim().isEmpty ? 'Ingrese su usuario.' : null;
      _ec = _c.text.isEmpty ? 'Ingrese su contraseña.' : null;
      _general = null;
    });

    if (_eu != null || _ec != null) return;

    final r = s.iniciarSesion(_u.text, _c.text);

    if (r != null) {
      setState(() => _general = r);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = Estado.de(context);

    final bloq = s.bloqueoHasta != null &&
        DateTime.now().isBefore(s.bloqueoHasta!);

    final seg = bloq
        ? s.bloqueoHasta!.difference(DateTime.now()).inSeconds + 1
        : 0;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colores.navy,
              Colores.navy2,
              Colores.teal,
            ],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: -90,
              right: -70,
              child: Container(
                width: 260,
                height: 260,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.045),
                ),
              ),
            ),
            Positioned(
              bottom: -110,
              left: -70,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.045),
                ),
              ),
            ),
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: Container(
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.18),
                          blurRadius: 35,
                          offset: const Offset(0, 15),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Center(
                          child: Container(
                            width: 68,
                            height: 68,
                            decoration: BoxDecoration(
                              color: Colores.navy,
                              borderRadius: BorderRadius.circular(19),
                              boxShadow: [
                                BoxShadow(
                                  color: Colores.navy.withOpacity(0.18),
                                  blurRadius: 12,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.local_hospital_rounded,
                              color: Colors.white,
                              size: 36,
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        const Text(
                          'TRIAJE INTELIGENTE',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            color: Colores.navy,
                            letterSpacing: 0.5,
                          ),
                        ),

                        const SizedBox(height: 7),

                        const Text(
                          'Sistema de apoyo a la priorización de pacientes',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.4,
                            color: Colores.tenue,
                          ),
                        ),

                        const SizedBox(height: 20),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 9,
                          ),
                          decoration: BoxDecoration(
                            color: Colores.menta,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.verified_user_outlined,
                                color: Colores.teal,
                                size: 17,
                              ),
                              SizedBox(width: 8),
                              Text(
                                'Acceso para personal autorizado',
                                style: TextStyle(
                                  color: Colores.navy,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 25),

                        const Text(
                          'Iniciar sesión',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                            color: Colores.navy,
                          ),
                        ),

                        const SizedBox(height: 5),

                        const Text(
                          'Ingrese sus credenciales para continuar.',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colores.tenue,
                          ),
                        ),

                        const SizedBox(height: 18),

                        Campo(
                          _u,
                          'Usuario',
                          requerido: true,
                          error: _eu,
                          maxLength: 40,
                          alCambiar: (_) => setState(() => _eu = null),
                        ),

                        const SizedBox(height: 10),

                        Campo(
                          _c,
                          'Contraseña',
                          requerido: true,
                          error: _ec,
                          oculto: !_ver,
                          maxLength: 40,
                          alCambiar: (_) => setState(() => _ec = null),
                          sufijo: IconButton(
                            tooltip: _ver ? 'Ocultar' : 'Mostrar',
                            icon: Icon(
                              _ver
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                            ),
                            onPressed: () {
                              setState(() => _ver = !_ver);
                            },
                          ),
                        ),

                        if (bloq) ...[
                          const SizedBox(height: 12),
                          Aviso.texto(
                            TipoAviso.error,
                            'Acceso bloqueado por 3 intentos fallidos. Espere $seg s.',
                          ),
                        ] else if (_general != null) ...[
                          const SizedBox(height: 12),
                          Aviso.texto(
                            TipoAviso.error,
                            _general!,
                          ),
                        ],

                        const SizedBox(height: 20),

                        SizedBox(
                          height: 50,
                          child: FilledButton.icon(
                            onPressed: bloq ? null : _ingresar,
                            icon: const Icon(Icons.login_rounded),
                            label: const Text(
                              'Ingresar al sistema',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            style: FilledButton.styleFrom(
                              backgroundColor: Colores.navy,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 22),

                        const Divider(color: Colores.linea),

                        const SizedBox(height: 12),

                        const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.info_outline,
                              size: 15,
                              color: Colores.tenue,
                            ),
                            SizedBox(width: 6),
                            Text(
                              'Prototipo académico APF3',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colores.tenue,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 7),

                        const Text(
                          'Datos ficticios para demostración. La decisión clínica corresponde al personal de salud.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 11,
                            height: 1.5,
                            color: Colores.tenue,
                          ),
                        ),

                        const SizedBox(height: 12),

                        const Text(
                          'Usuarios de prueba: enfermera1 / Triaje2026! · medico.jefe / Jefe2026! · comite / Comite2026!',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 10.5,
                            height: 1.5,
                            color: Colores.tenue,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
