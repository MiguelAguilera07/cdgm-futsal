package com.cdgm.futsal.controllers.api;

import com.cdgm.futsal.exceptions.ErrorConflicto;
import com.cdgm.futsal.exceptions.ErrorReferenciaInvalida;
import com.cdgm.futsal.models.CrudModelo;
import com.cdgm.futsal.models.Inscripcion;
import com.cdgm.futsal.models.InscripcionModelo;
import com.cdgm.futsal.models.Torneo;
import com.cdgm.futsal.models.TorneoModelo;
import com.cdgm.futsal.services.ValidadorDatos;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;

import java.sql.SQLException;
import java.util.List;
import java.util.Map;

/**
 * InscripcionApiServlet  -  Paquete CONTROLLERS.API (Servlet)  ·  Taller 2
 * Rutas: GET/POST /api/inscripciones, GET/PUT/DELETE /api/inscripciones/{id}
 * Consultar: cualquier rol con sesión.  Crear/editar/eliminar: Administrador y Organizador.
 * Regla extra: al APROBAR una inscripción no se puede pasar el cupo máximo del torneo.
 * (Que un equipo no se inscriba dos veces lo garantiza el UNIQUE de la base de datos.)
 */
@WebServlet(name = "InscripcionApiServlet", urlPatterns = {"/api/inscripciones/*"})
public class InscripcionApiServlet extends ControladorCrud<Inscripcion> {

    @Override protected String modulo() { return "inscripciones"; }
    @Override protected String campoLlave() { return "idInscripcion"; }
    @Override protected String nombreSingular() { return "Inscripción"; }
    @Override protected boolean esFemenino() { return true; }

    @Override
    protected CrudModelo<Inscripcion> crearModelo() {
        return new InscripcionModelo();
    }

    @Override
    protected List<String> validar(Map<String, Object> datos, boolean esNuevo) {
        return ValidadorDatos.validarInscripcion(datos);
    }

    @Override
    protected Inscripcion convertir(Map<String, Object> datos) {
        return Inscripcion.desdeMapa(datos);
    }

    @Override
    protected void verificarReglas(HttpServletRequest peticion, Map<String, Object> datos, Integer idActual)
            throws SQLException {
        if (!"Aprobada".equals(datos.get("estadoInscripcion"))) {
            return;
        }
        int idTorneo = (Integer) datos.get("idTorneo");
        Torneo torneo = new TorneoModelo().buscarPorId(idTorneo);
        if (torneo == null) {
            throw new ErrorReferenciaInvalida("El torneo seleccionado no existe.");
        }
        int aprobadas = new InscripcionModelo().contarAprobadas(idTorneo, idActual == null ? 0 : idActual);
        if (aprobadas >= torneo.getCupoMaximo()) {
            throw new ErrorConflicto("El torneo " + torneo.getNomTorneo() + " ya completó su cupo de "
                    + torneo.getCupoMaximo() + " equipos aprobados.");
        }
    }
}
