package com.cdgm.futsal.models;

import com.cdgm.futsal.config.ConexionBd;

import java.sql.SQLException;
import java.util.List;
import java.util.Map;

/**
 * ConsultasModelo  -  Paquete MODELS (solo lectura)  ·  Taller 2
 * Consultas que NO son CRUD: el resumen del panel principal. Usa las VISTAS del script cdgm_futsal.sql.
 * Los alias van en camelCase porque el resultado viaja directo al JSON.
 */
public class ConsultasModelo extends ConexionBd {

    // ------------------------- Panel principal -------------------------

    public Map<String, Object> resumenPanel() throws SQLException {
        return ejecutarConsulta("SELECT "
                + "(SELECT COUNT(*) FROM jugadores) AS totalJugadores, "
                + "(SELECT COUNT(*) FROM equipos WHERE estado_equipo = 'Activo') AS equiposActivos, "
                + "(SELECT COUNT(*) FROM torneos WHERE estado_torneo = 'En curso') AS torneosEnCurso, "
                + "(SELECT total_pendiente FROM v_resumen_pagos) AS pagosPendientes").get(0);
    }

    public List<Map<String, Object>> inscripcionesRecientes() throws SQLException {
        return ejecutarConsulta("SELECT e.nom_equipo AS nomEquipo, t.nom_torneo AS nomTorneo, "
                + "i.estado_inscripcion AS estadoInscripcion FROM inscripciones i "
                + "JOIN equipos e ON e.id_equipo = i.id_equipo JOIN torneos t ON t.id_torneo = i.id_torneo "
                + "ORDER BY i.fecha_solicitud DESC, i.id_inscripcion DESC LIMIT 5");
    }

}
