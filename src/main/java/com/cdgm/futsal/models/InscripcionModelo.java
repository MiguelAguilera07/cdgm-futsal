package com.cdgm.futsal.models;

import java.sql.SQLException;

/** InscripcionModelo  -  Paquete MODELS (acceso a datos de "inscripciones")  ·  Taller 2 */
public class InscripcionModelo extends CrudModelo<Inscripcion> {

    public InscripcionModelo() {
        super(Inscripcion::desdeMapa);
    }

    @Override
    protected String consultaBase() {
        return "SELECT i.id_inscripcion, i.id_equipo, e.nom_equipo, i.id_torneo, t.nom_torneo, i.id_delegado, "
                + "u.nom_usuario AS nom_delegado, i.fecha_solicitud, i.monto_inscripcion, i.estado_inscripcion "
                + "FROM inscripciones i "
                + "JOIN equipos e ON e.id_equipo = i.id_equipo "
                + "JOIN torneos t ON t.id_torneo = i.id_torneo "
                + "LEFT JOIN usuarios u ON u.id_usuario = i.id_delegado";
    }

    @Override protected String columnaLlaveConsulta() { return "i.id_inscripcion"; }
    @Override protected String ordenListado() { return "i.fecha_solicitud DESC, i.id_inscripcion DESC"; }
    @Override protected String tabla() { return "inscripciones"; }
    @Override protected String llavePrimaria() { return "id_inscripcion"; }

    @Override
    public int insertar(Inscripcion i) throws SQLException {
        return insertarYObtenerId("INSERT INTO inscripciones (id_equipo, id_torneo, id_delegado, fecha_solicitud, "
                        + "monto_inscripcion, estado_inscripcion) VALUES (?, ?, ?, ?, ?, ?)",
                i.getIdEquipo(), i.getIdTorneo(), i.getIdDelegado(), i.getFechaSolicitud(),
                i.getMontoInscripcion(), i.getEstadoInscripcion());
    }

    @Override
    public int actualizar(Inscripcion i) throws SQLException {
        return ejecutarComando("UPDATE inscripciones SET id_equipo = ?, id_torneo = ?, id_delegado = ?, "
                        + "fecha_solicitud = ?, monto_inscripcion = ?, estado_inscripcion = ? WHERE id_inscripcion = ?",
                i.getIdEquipo(), i.getIdTorneo(), i.getIdDelegado(), i.getFechaSolicitud(),
                i.getMontoInscripcion(), i.getEstadoInscripcion(), i.getIdInscripcion());
    }

    /** Cuántas inscripciones APROBADAS tiene el torneo (para no pasar el cupo). */
    public int contarAprobadas(int idTorneo, int idInscripcionExcluir) throws SQLException {
        Object total = ejecutarConsulta("SELECT COUNT(*) AS total FROM inscripciones WHERE id_torneo = ? "
                        + "AND estado_inscripcion = 'Aprobada' AND id_inscripcion <> ?", idTorneo, idInscripcionExcluir)
                .get(0).get("total");
        return ((Number) total).intValue();
    }
}
