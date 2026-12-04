package com.cdgm.futsal.models;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.Map;

/**
 * Inscripcion  -  Paquete MODELS (entidad)  ·  Taller 2
 * Una fila de "inscripciones" (equipo inscrito en un torneo).
 * Los atributos se llaman como las columnas en camelCase (nom_equipo -> nomEquipo).
 */
public class Inscripcion extends EntidadBase {

    private Integer idInscripcion;
    private Integer idEquipo;
    private String nomEquipo;   // JOIN con equipos
    private Integer idTorneo;
    private String nomTorneo;   // JOIN con torneos
    private Integer idDelegado;
    private String nomDelegado;   // JOIN con usuarios
    private LocalDate fechaSolicitud;
    private BigDecimal montoInscripcion;
    private String estadoInscripcion;

    /** Fila de MySQL o datos del formulario -> Inscripcion. */
    public static Inscripcion desdeMapa(Map<String, Object> datos) {
        return crearDesdeMapa(Inscripcion.class, datos);
    }

    public Integer getIdInscripcion() { return idInscripcion; }
    public Integer getIdEquipo() { return idEquipo; }
    public String getNomEquipo() { return nomEquipo; }
    public Integer getIdTorneo() { return idTorneo; }
    public String getNomTorneo() { return nomTorneo; }
    public Integer getIdDelegado() { return idDelegado; }
    public String getNomDelegado() { return nomDelegado; }
    public LocalDate getFechaSolicitud() { return fechaSolicitud; }
    public BigDecimal getMontoInscripcion() { return montoInscripcion; }
    public String getEstadoInscripcion() { return estadoInscripcion; }
}
