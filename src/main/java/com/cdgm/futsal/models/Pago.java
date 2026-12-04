package com.cdgm.futsal.models;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.Map;

/**
 * Pago  -  Paquete MODELS (entidad)  ·  Taller 2
 * Una fila de "pagos" con el equipo y el torneo de su inscripción.
 * Los atributos se llaman como las columnas en camelCase (nom_equipo -> nomEquipo).
 */
public class Pago extends EntidadBase {

    private Integer idPago;
    private Integer idInscripcion;
    private String nomEquipo;
    private String nomTorneo;
    private BigDecimal montoPago;
    private String metodoPago;
    private String compPago;
    private LocalDate fechaPago;
    private String estadoPago;

    /** Fila de MySQL o datos del formulario -> Pago. */
    public static Pago desdeMapa(Map<String, Object> datos) {
        return crearDesdeMapa(Pago.class, datos);
    }

    public Integer getIdPago() { return idPago; }
    public Integer getIdInscripcion() { return idInscripcion; }
    public String getNomEquipo() { return nomEquipo; }
    public String getNomTorneo() { return nomTorneo; }
    public BigDecimal getMontoPago() { return montoPago; }
    public String getMetodoPago() { return metodoPago; }
    public String getCompPago() { return compPago; }
    public LocalDate getFechaPago() { return fechaPago; }
    public String getEstadoPago() { return estadoPago; }
}
