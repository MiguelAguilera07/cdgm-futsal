package com.cdgm.futsal.models;

import java.sql.SQLException;

/** PagoModelo  -  Paquete MODELS (acceso a datos de "pagos")  ·  Taller 2 */
public class PagoModelo extends CrudModelo<Pago> {

    public PagoModelo() {
        super(Pago::desdeMapa);
    }

    @Override
    protected String consultaBase() {
        return "SELECT pg.id_pago, pg.id_inscripcion, e.nom_equipo, t.nom_torneo, pg.monto_pago, pg.metodo_pago, "
                + "pg.comp_pago, pg.fecha_pago, pg.estado_pago "
                + "FROM pagos pg "
                + "JOIN inscripciones i ON i.id_inscripcion = pg.id_inscripcion "
                + "JOIN equipos e ON e.id_equipo = i.id_equipo "
                + "JOIN torneos t ON t.id_torneo = i.id_torneo";
    }

    @Override protected String columnaLlaveConsulta() { return "pg.id_pago"; }
    @Override protected String ordenListado() { return "pg.fecha_pago DESC, pg.id_pago DESC"; }
    @Override protected String tabla() { return "pagos"; }
    @Override protected String llavePrimaria() { return "id_pago"; }

    @Override
    public int insertar(Pago p) throws SQLException {
        return insertarYObtenerId("INSERT INTO pagos (id_inscripcion, monto_pago, metodo_pago, comp_pago, fecha_pago, "
                        + "estado_pago) VALUES (?, ?, ?, ?, ?, ?)",
                p.getIdInscripcion(), p.getMontoPago(), p.getMetodoPago(), p.getCompPago(), p.getFechaPago(),
                p.getEstadoPago());
    }

    @Override
    public int actualizar(Pago p) throws SQLException {
        return ejecutarComando("UPDATE pagos SET id_inscripcion = ?, monto_pago = ?, metodo_pago = ?, comp_pago = ?, "
                        + "fecha_pago = ?, estado_pago = ? WHERE id_pago = ?",
                p.getIdInscripcion(), p.getMontoPago(), p.getMetodoPago(), p.getCompPago(), p.getFechaPago(),
                p.getEstadoPago(), p.getIdPago());
    }
}
