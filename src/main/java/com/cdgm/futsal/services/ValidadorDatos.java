package com.cdgm.futsal.services;

import java.time.LocalDate;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * ValidadorDatos  -  Paquete SERVICES  ·  Taller 2
 * Reglas de CADA formulario del dashboard. Se valida en el servidor aunque la
 * vista ya valide en JavaScript: el navegador se puede saltar, el servidor no.
 * Cada método devuelve la lista de errores (vacía = todo bien) y deja los
 * datos limpios y con su tipo correcto para el modelo.
 *
 * Las listas cerradas son las mismas de los ENUM del script cdgm_futsal.sql.
 */
public final class ValidadorDatos {

    public static final Set<String> ESTADOS_ACTIVO = conjunto("Activo", "Inactivo");
    public static final Set<String> SUPERFICIES = conjunto("Sintética", "Parqué", "Cemento", "Madera");
    public static final Set<String> ESTADOS_CANCHA = conjunto("Disponible", "Ocupada", "Mantenimiento", "Inactiva");
    public static final Set<String> CATEGORIAS = conjunto("A", "B", "C");
    public static final Set<String> POSICIONES = conjunto("Portero", "Defensa", "Mediocampista", "Delantero");
    public static final Set<String> ESTADOS_JUGADOR = conjunto("Activo", "Lesionado", "Sancionado", "Inactivo");
    public static final Set<String> FORMATOS_TORNEO = conjunto("Liga", "Eliminación directa", "Grupos + Eliminación");
    public static final Set<String> ESTADOS_TORNEO = conjunto("Planificado", "Inscripciones", "En curso", "Finalizado", "Cancelado");
    public static final Set<String> ESTADOS_INSCRIPCION = conjunto("Pendiente", "Aprobada", "Rechazada");
    public static final Set<String> METODOS_PAGO = conjunto("PSE", "Transferencia", "Efectivo", "Nequi", "Daviplata");
    public static final Set<String> ESTADOS_PAGO = conjunto("Pendiente", "Pagado", "Anulado");

    public static final int CLAVE_MINIMA = 8;

    private ValidadorDatos() {
    }

    /** esNuevo = true al crear: la contraseña es obligatoria. Al editar es opcional (vacía = no cambia). */
    public static List<String> validarUsuario(Map<String, Object> datos, boolean esNuevo) {
        LectorFormulario campos = new LectorFormulario(datos);
        campos.texto("nomUsuario", "El nombre", 100, true);
        campos.correo("correoUsuario", "El correo", true);
        campos.documento("documento", "El documento", false);
        campos.telefono("telefono", "El teléfono");
        campos.id("idRol", "El rol", true);
        campos.opcion("estadoUsuario", "El estado", ESTADOS_ACTIVO, "Activo");
        Object clave = datos.get("clave");
        String textoClave = clave == null ? "" : String.valueOf(clave);
        if (esNuevo || !textoClave.isEmpty()) {
            if (textoClave.length() < CLAVE_MINIMA) {
                campos.agregarError("La contraseña debe tener mínimo " + CLAVE_MINIMA + " caracteres.");
            } else if (textoClave.length() > 72) {
                campos.agregarError("La contraseña admite máximo 72 caracteres.");
            }
        }
        return campos.errores();
    }

    public static List<String> validarCancha(Map<String, Object> datos) {
        LectorFormulario campos = new LectorFormulario(datos);
        campos.texto("nomCancha", "El nombre de la cancha", 100, true);
        campos.texto("direccionCancha", "La dirección", 200, true);
        campos.entero("capacidad", "La capacidad", 0, 100000, false);
        if (datos.get("capacidad") == null) {
            datos.put("capacidad", 0);
        }
        campos.opcion("tipoSuperficie", "La superficie", SUPERFICIES, null);
        campos.texto("horario", "El horario", 60, false);
        campos.opcion("estadoCancha", "El estado", ESTADOS_CANCHA, "Disponible");
        return campos.errores();
    }

    public static List<String> validarEquipo(Map<String, Object> datos) {
        LectorFormulario campos = new LectorFormulario(datos);
        campos.texto("nomEquipo", "El nombre del equipo", 100, true);
        campos.id("idDelegado", "El delegado", false);
        campos.id("idCanchaSede", "La sede", false);
        campos.opcion("categoria", "La categoría", CATEGORIAS, null);
        campos.texto("colorUniforme", "El color del uniforme", 50, false);
        campos.texto("descripcion", "La descripción", 1000, false);
        campos.opcion("estadoEquipo", "El estado", ESTADOS_ACTIVO, "Activo");
        return campos.errores();
    }

    public static List<String> validarJugador(Map<String, Object> datos) {
        LectorFormulario campos = new LectorFormulario(datos);
        campos.texto("nomJugador", "El nombre del jugador", 100, true);
        campos.documento("documento", "El documento", true);
        campos.correo("correoJugador", "El correo", false);
        LocalDate nacimiento = campos.fecha("fechaNacimiento", "La fecha de nacimiento", false);
        if (nacimiento != null && nacimiento.isAfter(LocalDate.now())) {
            campos.agregarError("La fecha de nacimiento no puede ser futura.");
        }
        campos.id("idEquipo", "El equipo", true);
        campos.opcion("posicion", "La posición", POSICIONES, null);
        campos.entero("dorsal", "El dorsal", 1, 99, true);
        campos.opcion("estadoJugador", "El estado", ESTADOS_JUGADOR, "Activo");
        return campos.errores();
    }

    public static List<String> validarTorneo(Map<String, Object> datos) {
        LectorFormulario campos = new LectorFormulario(datos);
        campos.texto("nomTorneo", "El nombre del torneo", 100, true);
        campos.id("idOrganizador", "El organizador", false);
        campos.opcion("formatoTorneo", "El formato", FORMATOS_TORNEO, "Liga");
        LocalDate inicio = campos.fecha("fechaInicio", "La fecha de inicio", false);
        LocalDate fin = campos.fecha("fechaFin", "La fecha de fin", false);
        if (inicio != null && fin != null && fin.isBefore(inicio)) {
            campos.agregarError("La fecha de fin no puede ser anterior a la de inicio.");
        }
        campos.entero("cupoMaximo", "El cupo máximo", 2, 64, false);
        if (datos.get("cupoMaximo") == null) {
            datos.put("cupoMaximo", 16);
        }
        campos.opcion("estadoTorneo", "El estado", ESTADOS_TORNEO, "Planificado");
        campos.texto("reglamento", "El reglamento", 2000, false);
        return campos.errores();
    }

    public static List<String> validarInscripcion(Map<String, Object> datos) {
        LectorFormulario campos = new LectorFormulario(datos);
        campos.id("idEquipo", "El equipo", true);
        campos.id("idTorneo", "El torneo", true);
        campos.id("idDelegado", "El delegado", false);
        campos.fecha("fechaSolicitud", "La fecha de solicitud", true);
        campos.dinero("montoInscripcion", "El monto", false, true);
        if (datos.get("montoInscripcion") == null) {
            datos.put("montoInscripcion", java.math.BigDecimal.ZERO);
        }
        campos.opcion("estadoInscripcion", "El estado", ESTADOS_INSCRIPCION, "Pendiente");
        return campos.errores();
    }

    public static List<String> validarPago(Map<String, Object> datos) {
        LectorFormulario campos = new LectorFormulario(datos);
        campos.id("idInscripcion", "La inscripción", true);
        campos.dinero("montoPago", "El monto", true, false);
        campos.opcion("metodoPago", "El método de pago", METODOS_PAGO, null);
        String comprobante = campos.texto("compPago", "El comprobante", 50, false);
        if ("—".equals(comprobante) || "-".equals(comprobante)) {
            datos.put("compPago", null);       // sin comprobante: NULL (la columna es UNIQUE)
        }
        campos.fecha("fechaPago", "La fecha de pago", true);
        campos.opcion("estadoPago", "El estado", ESTADOS_PAGO, "Pendiente");
        return campos.errores();
    }

    /** Conjunto que conserva el orden (para mostrar las opciones en el mensaje de error). */
    private static Set<String> conjunto(String... valores) {
        return java.util.Collections.unmodifiableSet(new LinkedHashSet<>(List.of(valores)));
    }
}
