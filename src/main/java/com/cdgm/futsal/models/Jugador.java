package com.cdgm.futsal.models;

import java.time.LocalDate;
import java.util.Map;

/**
 * Jugador  -  Paquete MODELS (entidad)  ·  Taller 2
 * Una fila de "jugadores" con el nombre de su equipo.
 * Los atributos se llaman como las columnas en camelCase (nom_equipo -> nomEquipo).
 */
public class Jugador extends EntidadBase {

    private Integer idJugador;
    private Integer idUsuario;
    private String nomJugador;
    private String documento;
    private String correoJugador;
    private LocalDate fechaNacimiento;
    private Integer idEquipo;
    private String nomEquipo;   // JOIN con equipos
    private String posicion;
    private Integer dorsal;
    private String estadoJugador;

    /** Fila de MySQL o datos del formulario -> Jugador. */
    public static Jugador desdeMapa(Map<String, Object> datos) {
        return crearDesdeMapa(Jugador.class, datos);
    }

    public Integer getIdJugador() { return idJugador; }
    public Integer getIdUsuario() { return idUsuario; }
    public String getNomJugador() { return nomJugador; }
    public String getDocumento() { return documento; }
    public String getCorreoJugador() { return correoJugador; }
    public LocalDate getFechaNacimiento() { return fechaNacimiento; }
    public Integer getIdEquipo() { return idEquipo; }
    public String getNomEquipo() { return nomEquipo; }
    public String getPosicion() { return posicion; }
    public Integer getDorsal() { return dorsal; }
    public String getEstadoJugador() { return estadoJugador; }
}
