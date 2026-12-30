part of 'home_page.dart';

// Datos de los proyectos. Para agregar uno, basta con sumar un _Project.
class _Project {
  final String title;

  /// Si usa modelos de IA; alimenta el contador de la portada.
  bool get usesAi => tech.any(
      const {'IA', 'Agente IA', 'Gemini', 'OpenAI'}.contains);

  /// Texto corto, para la tarjeta en móvil.
  final String short;

  /// Texto completo, para la tarjeta en escritorio y el detalle.
  final String description;
  final List<String> highlights;
  final List<String> tech;
  final Color color;
  final IconData icon;
  final String? logoAsset;
  final Color? logoBgColor;
  final String? statusLabel;
  final String? statusIcon;
  final Color? statusColor;
  final bool featured;

  const _Project({
    required this.title,
    required this.short,
    required this.description,
    required this.highlights,
    required this.tech,
    required this.color,
    required this.icon,
    this.logoAsset,
    this.logoBgColor,
    this.statusLabel,
    this.statusIcon,
    this.statusColor,
    this.featured = false,
  });
}

const _green = Color(0xFF10B981);
const _amber = Color(0xFFF59E0B);

const _projects = <_Project>[
  _Project(
    title: 'Vida · Agente de IA',
    short:
        'Asistente de IA personal en Android, escritorio, Telegram y WhatsApp. Desde el celular llama, pone alarmas, abre apps y más.',
    description:
        'Asistente de IA personal construido sobre el agente Hermes. Conversa por app Android, app de escritorio, Telegram y WhatsApp, con voz y memoria de documentos, y ejecuta acciones reales en el celular.',
    highlights: [
      '16 acciones en el celular: llamadas, SMS, linterna, alarmas, calendario, abrir apps y YouTube.',
      'Backend propio en Python con más de 40 herramientas MCP, desplegado en un VPS.',
      'App de escritorio para Windows y Linux.',
    ],
    tech: ['Flutter', 'Python', 'Agente IA', 'Telegram', 'Gemini', 'WhatsApp'],
    color: Color(0xFF00D2B8),
    icon: Icons.smart_toy_rounded,
    logoAsset: 'assets/img/logo_vida.jpg',
    statusLabel: 'Activo',
    statusIcon: '🟢',
    statusColor: _green,
    featured: true,
  ),
  _Project(
    title: 'AlertaEstudiantil',
    short:
        'Detecta estudiantes en riesgo académico y envía alertas automáticas con recomendaciones generadas por IA.',
    description:
        'Sistema que detecta estudiantes en riesgo académico y envía alertas automáticas con recomendaciones personalizadas generadas por IA.',
    highlights: [
      '2.º lugar en un hackathon.',
      'Desarrollado en 36 horas.',
      'Automatización con n8n y despliegue en Cloud Run.',
    ],
    tech: ['Flutter', 'n8n', 'IA', 'Cloud Run', 'Dart'],
    color: Color(0xFF42A5F5),
    icon: Icons.school_rounded,
    statusLabel: '2.º lugar · Hackathon',
    statusIcon: '🥈',
    statusColor: Color(0xFFFFD43B),
    featured: true,
  ),
  _Project(
    title: 'Bot Oro · XAU/USD',
    short:
        'Trading de oro con IA: señales por Telegram, panel web en vivo y conexión a MetaTrader 5.',
    description:
        'Sistema de trading de oro (XAU/USD) con IA para scalping en 15 minutos: detecta setups, valida las entradas con modelos de Claude y avisa por Telegram.',
    highlights: [
      'Panel web con gráfico en vivo y unos 90 módulos de indicadores.',
      'Conexión a MetaTrader 5 mediante un puente propio en un VPS Windows.',
      'Cada idea se mide con backtests antes de adoptarse.',
    ],
    tech: ['Python', 'IA', 'MetaTrader 5', 'Telegram', 'JavaScript', 'Deriv'],
    color: Color(0xFFF5B301),
    icon: Icons.trending_up_rounded,
    logoAsset: 'assets/img/logo_bot_oro.png',
    statusLabel: 'Activo',
    statusIcon: '🟢',
    statusColor: _green,
    featured: true,
  ),
  _Project(
    title: 'Round 2',
    short:
        'Entrenamiento y nutrición: plan semanal, registro en el gym y escáner de alimentos.',
    description:
        'App de entrenamiento y nutrición: plan semanal, registro de series en el gym y control de calorías y proteína, con los datos guardados en el teléfono.',
    highlights: [
      'Coach de progresión con reglas deterministas: sugiere qué levantar hoy según la última sesión.',
      'Escáner de códigos de barras con Open Food Facts.',
      'Estimación de comidas por foto con IA (Gemini).',
      'Metas de calorías y proteína según el perfil.',
    ],
    tech: ['Flutter', 'Riverpod', 'Drift', 'Gemini'],
    color: Color(0xFFFF6D5A),
    icon: Icons.fitness_center_rounded,
    logoAsset: 'assets/img/logo_round2.png',
    statusLabel: 'En desarrollo',
    statusIcon: '🚧',
    statusColor: _amber,
  ),
  _Project(
    title: 'FluentFight',
    short:
        'Entrena inglés todos los días: palabra del día, plan, test y repaso con IA.',
    description:
        'App Android para entrenar inglés a diario: palabra del día, plan según tus horas libres, test de 5 preguntas y repaso de tus errores.',
    highlights: [
      'La IA arma el plan y los tests, y explica por qué fallaste.',
      'Funciona sin internet y sincroniza con la nube al reconectarse.',
      'Nivel automático de A1 a C1 según tus resultados.',
      'Las claves de IA viven en el servidor, nunca en el teléfono.',
    ],
    tech: ['React Native', 'TypeScript', 'Supabase', 'Gemini'],
    color: Color(0xFFC6F24E),
    icon: Icons.translate_rounded,
    logoAsset: 'assets/img/logo_fluentfight.png',
    statusLabel: 'Activo',
    statusIcon: '🟢',
    statusColor: _green,
  ),
  _Project(
    title: 'LockPass',
    short: 'Gestor de contraseñas con cifrado AES-256 y acceso biométrico.',
    description:
        'Gestor de contraseñas y notas seguras con cifrado AES-256-GCM. Funciona sin internet y sincroniza cuando hay conexión.',
    highlights: [
      'Acceso con huella o rostro y bloqueo automático.',
      'Generador de contraseñas seguras.',
      'Detección de root y bloqueo de capturas de pantalla.',
    ],
    tech: ['Flutter', 'Firebase', 'SQLite', 'Riverpod'],
    color: Color(0xFFF97316),
    icon: Icons.lock_rounded,
    logoAsset: 'assets/img/logo_lockpas.png',
    statusLabel: 'Activo',
    statusIcon: '🟢',
    statusColor: _green,
  ),
  _Project(
    title: 'JaraSecurity',
    short: 'Seguridad privada: reportes, control y supervisión.',
    description:
        'App para una empresa de seguridad privada con sistema de reportes, control y módulos de supervisión.',
    highlights: [
      'Hecha a medida para la operación diaria de la empresa.',
      'En producción.',
    ],
    tech: ['Flutter', 'Dart'],
    color: Color(0xFFC9A961),
    icon: Icons.security_rounded,
    logoAsset: 'assets/img/logo_jara.png',
    statusLabel: 'Producción',
    statusIcon: '🟢',
    statusColor: _green,
  ),
  _Project(
    title: 'FinanzIA',
    short: 'Finanzas personales con un asistente de IA que analiza tus gastos.',
    description:
        'App de finanzas personales: ingresos, gastos, deudas y metas de ahorro, con un asistente de IA que da consejos según tus datos.',
    highlights: [
      'Balance con indicador de riesgo y gráficos por categoría.',
      'Seguimiento de deudas con estrategias de pago.',
      'Acceso biométrico y alertas de presupuesto.',
    ],
    tech: ['Flutter', 'Firebase', 'OpenAI', 'FL Chart'],
    color: Color(0xFF5B8DEF),
    icon: Icons.account_balance_wallet_rounded,
    logoAsset: 'assets/img/logo_finanzia.png',
    logoBgColor: Colors.white,
  ),
  _Project(
    title: 'Penthum',
    short: 'Mensajería anónima con mensajes efímeros y cifrado E2E.',
    description:
        'App de mensajería anónima con mensajes efímeros y cifrado de extremo a extremo (AES-256).',
    highlights: [
      'Salas temporales a las que se entra con un QR.',
      'Protección contra capturas de pantalla.',
      'Base de datos local cifrada con SQLCipher.',
    ],
    tech: ['Flutter', 'Firebase', 'Riverpod', 'SQLCipher'],
    color: Color(0xFF7C5CFF),
    icon: Icons.shield_moon_rounded,
    logoAsset: 'assets/img/logo_penthum.png',
    statusLabel: 'En desarrollo',
    statusIcon: '🚧',
    statusColor: _amber,
  ),
];

// Detalle de un proyecto
class _ProjectDialog extends StatelessWidget {
  final _Project project;

  const _ProjectDialog({required this.project});

  @override
  Widget build(BuildContext context) {
    final p = project;
    final isMobile = MediaQuery.of(context).size.width < 768;
    final body = TextStyle(
      fontSize: isMobile ? 14 : 16,
      color: Colors.white.withValues(alpha: 0.78),
      height: 1.55,
    );

    return Dialog(
      backgroundColor: const Color(0xFF111827),
      insetPadding: EdgeInsets.all(isMobile ? 16 : 40),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: p.color.withValues(alpha: 0.4)),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: SingleChildScrollView(
          padding: EdgeInsets.all(isMobile ? 20 : 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  if (p.logoAsset != null)
                    _ProjectLogoBox(
                      asset: p.logoAsset!,
                      size: isMobile ? 48 : 60,
                      color: p.color,
                      fallbackIcon: p.icon,
                      backgroundColor: p.logoBgColor,
                    )
                  else
                    Icon(p.icon, size: isMobile ? 44 : 52, color: p.color),
                  const Spacer(),
                  IconButton(
                    tooltip: 'Cerrar',
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded, color: Colors.white),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Text(
                p.title,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: isMobile ? 24 : 32,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  height: 1.1,
                ),
              ),
              if (p.statusLabel != null) ...[
                const SizedBox(height: 12),
                _StatusPill(
                  label: p.statusLabel!,
                  icon: p.statusIcon,
                  color: p.statusColor ?? p.color,
                  isMobile: isMobile,
                ),
              ],
              const SizedBox(height: 16),
              Text(p.description, style: body),
              const SizedBox(height: 16),
              for (final h in p.highlights)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 3),
                        child: Icon(Icons.check_rounded,
                            size: 18, color: p.color),
                      ),
                      const SizedBox(width: 10),
                      Expanded(child: Text(h, style: body)),
                    ],
                  ),
                ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final t in p.tech)
                    _TechTag(label: t, color: p.color, isMobile: isMobile),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
