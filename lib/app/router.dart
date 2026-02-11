import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

// Auth
import '../features/auth/presentation/login_screen.dart';
import '../features/auth/presentation/recuperar_contrasena_screen.dart';

// Campesino
import '../features/campesino/presentation/home_screen.dart';
import '../features/campesino/presentation/mis_solicitudes_screen.dart';
import '../features/campesino/presentation/crear_solicitud_tipo_screen.dart';
import '../features/campesino/presentation/crear_solicitud_stepper_screen.dart';
import '../features/campesino/presentation/detalle_solicitud_screen.dart';
import '../features/campesino/presentation/documentos_screen.dart';
import '../features/campesino/presentation/observaciones_screen.dart';
import '../features/campesino/presentation/notificaciones_screen.dart';

// Asociación
import '../features/asociacion/presentation/home_asociacion_screen.dart';
import '../features/asociacion/presentation/mis_proyectos_screen.dart';
import '../features/asociacion/presentation/crear_proyecto_stepper_screen.dart';
import '../features/asociacion/presentation/detalle_proyecto_screen.dart';
import '../features/asociacion/presentation/documentos_proyecto_screen.dart';
import '../features/asociacion/presentation/observaciones_proyecto_screen.dart';

// Gestor
import '../features/gestor/presentation/home_gestor_screen.dart';
import '../features/gestor/presentation/bandeja_casos_screen.dart';
import '../features/gestor/presentation/detalle_caso_gestor_screen.dart';
import '../features/gestor/presentation/checklist_revision_screen.dart';
import '../features/gestor/presentation/validacion_documentos_screen.dart';
import '../features/gestor/presentation/crear_observacion_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: "/login",
    routes: [
      // -------- Auth --------
      GoRoute(path: "/login", builder: (_, __) => const LoginScreen()),
      GoRoute(
        path: "/recuperar",
        builder: (_, __) => const RecuperarContrasenaScreen(),
      ),

      // -------- Campesino --------
      GoRoute(
        path: "/campesino/home",
        builder: (_, __) => const HomeCampesinoScreen(),
      ),
      GoRoute(
        path: "/solicitudes",
        builder: (_, __) => const MisSolicitudesScreen(),
      ),
      GoRoute(
        path: "/crear/tipo",
        builder: (_, __) => const CrearSolicitudTipoScreen(),
      ),
      GoRoute(
        path: "/crear/stepper",
        builder: (_, __) => const CrearSolicitudStepperScreen(),
      ),
      GoRoute(
        path: "/solicitud/:id",
        builder: (_, s) => DetalleSolicitudScreen(id: s.pathParameters["id"]!),
      ),
      GoRoute(
        path: "/solicitud/:id/documentos",
        builder: (_, s) => DocumentosScreen(id: s.pathParameters["id"]!),
      ),
      GoRoute(
        path: "/solicitud/:id/observaciones",
        builder: (_, s) => ObservacionesScreen(id: s.pathParameters["id"]!),
      ),
      GoRoute(
        path: "/notificaciones",
        builder: (_, __) => const NotificacionesScreen(),
      ),

      // -------- Asociación --------
      GoRoute(
        path: "/asociacion/home",
        builder: (_, __) => const HomeAsociacionScreen(),
      ),
      GoRoute(
        path: "/asociacion/proyectos",
        builder: (_, __) => const MisProyectosScreen(),
      ),
      GoRoute(
        path: "/asociacion/proyectos/crear",
        builder: (_, __) => const CrearProyectoStepperScreen(),
      ),
      GoRoute(
        path: "/asociacion/proyecto/:id",
        builder: (_, s) => DetalleProyectoScreen(id: s.pathParameters["id"]!),
      ),
      GoRoute(
        path: "/asociacion/proyecto/:id/documentos",
        builder:
            (_, s) => DocumentosProyectoScreen(id: s.pathParameters["id"]!),
      ),
      GoRoute(
        path: "/asociacion/proyecto/:id/observaciones",
        builder:
            (_, s) => ObservacionesProyectoScreen(id: s.pathParameters["id"]!),
      ),

      // -------- Gestor --------
      GoRoute(
        path: "/gestor/home",
        builder: (_, __) => const HomeGestorScreen(),
      ),
      GoRoute(
        path: "/gestor/bandeja",
        builder: (_, s) {
          final tipo = s.uri.queryParameters["tipo"] ?? "SOLICITUD";
          return BandejaCasosScreen(tipo: tipo);
        },
      ),
      GoRoute(
        path: "/gestor/caso/:id",
        builder: (_, s) => DetalleCasoGestorScreen(id: s.pathParameters["id"]!),
      ),
      GoRoute(
        path: "/gestor/caso/:id/checklist",
        builder: (_, s) => ChecklistRevisionScreen(id: s.pathParameters["id"]!),
      ),
      GoRoute(
        path: "/gestor/caso/:id/validacion",
        builder:
            (_, s) => ValidacionDocumentosScreen(id: s.pathParameters["id"]!),
      ),
      GoRoute(
        path: "/gestor/caso/:id/observacion",
        builder: (_, s) => CrearObservacionScreen(id: s.pathParameters["id"]!),
      ),
    ],
  );
});
