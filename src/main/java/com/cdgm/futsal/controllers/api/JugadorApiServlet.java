package com.cdgm.futsal.controllers.api;

import com.cdgm.futsal.models.Jugador;
import com.cdgm.futsal.models.JugadorModelo;
import com.cdgm.futsal.models.CrudModelo;
import com.cdgm.futsal.services.ValidadorDatos;
import jakarta.servlet.annotation.WebServlet;

import java.util.List;
import java.util.Map;

/**
 * JugadorApiServlet  -  Paquete CONTROLLERS.API (Servlet)  ·  Taller 2
 * Rutas: GET /api/jugadores, GET /api/jugadores/{id}, POST /api/jugadores,
 *        PUT /api/jugadores/{id}, DELETE /api/jugadores/{id}
 * Consultar: cualquier rol con sesión.  Crear/editar/eliminar: Administrador.
 * Las 5 acciones están en ControladorCrud; aquí solo va lo propio del módulo.
 */
@WebServlet(name = "JugadorApiServlet", urlPatterns = {"/api/jugadores/*"})
public class JugadorApiServlet extends ControladorCrud<Jugador> {

    @Override protected String modulo() { return "jugadores"; }
    @Override protected String campoLlave() { return "idJugador"; }
    @Override protected String nombreSingular() { return "Jugador"; }

    @Override
    protected CrudModelo<Jugador> crearModelo() {
        return new JugadorModelo();
    }

    @Override
    protected List<String> validar(Map<String, Object> datos, boolean esNuevo) {
        return ValidadorDatos.validarJugador(datos);
    }

    @Override
    protected Jugador convertir(Map<String, Object> datos) {
        return Jugador.desdeMapa(datos);
    }
}
