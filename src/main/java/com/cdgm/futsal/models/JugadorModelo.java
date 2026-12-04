package com.cdgm.futsal.models;

import java.sql.SQLException;

/**
 * JugadorModelo  -  Paquete MODELS (acceso a datos de "jugadores")  ·  Taller 2
 * id_usuario (la cuenta del jugador) no está en el formulario: el UPDATE no lo toca.
 */
public class JugadorModelo extends CrudModelo<Jugador> {

    public JugadorModelo() {
        super(Jugador::desdeMapa);
    }

    @Override
    protected String consultaBase() {
        return "SELECT j.id_jugador, j.id_usuario, j.nom_jugador, j.documento, j.correo_jugador, "
                + "j.fecha_nacimiento, j.id_equipo, e.nom_equipo, j.posicion, j.dorsal, j.estado_jugador "
                + "FROM jugadores j LEFT JOIN equipos e ON e.id_equipo = j.id_equipo";
    }

    @Override protected String columnaLlaveConsulta() { return "j.id_jugador"; }
    @Override protected String ordenListado() { return "j.nom_jugador"; }
    @Override protected String tabla() { return "jugadores"; }
    @Override protected String llavePrimaria() { return "id_jugador"; }

    @Override
    public int insertar(Jugador j) throws SQLException {
        return insertarYObtenerId("INSERT INTO jugadores (nom_jugador, documento, correo_jugador, fecha_nacimiento, "
                        + "id_equipo, posicion, dorsal, estado_jugador) VALUES (?, ?, ?, ?, ?, ?, ?, ?)",
                j.getNomJugador(), j.getDocumento(), j.getCorreoJugador(), j.getFechaNacimiento(),
                j.getIdEquipo(), j.getPosicion(), j.getDorsal(), j.getEstadoJugador());
    }

    @Override
    public int actualizar(Jugador j) throws SQLException {
        return ejecutarComando("UPDATE jugadores SET nom_jugador = ?, documento = ?, correo_jugador = ?, "
                        + "fecha_nacimiento = ?, id_equipo = ?, posicion = ?, dorsal = ?, estado_jugador = ? "
                        + "WHERE id_jugador = ?",
                j.getNomJugador(), j.getDocumento(), j.getCorreoJugador(), j.getFechaNacimiento(),
                j.getIdEquipo(), j.getPosicion(), j.getDorsal(), j.getEstadoJugador(), j.getIdJugador());
    }
}
