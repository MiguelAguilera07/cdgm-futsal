package com.cdgm.futsal.controllers.api;

import com.cdgm.futsal.models.Pago;
import com.cdgm.futsal.models.PagoModelo;
import com.cdgm.futsal.models.CrudModelo;
import com.cdgm.futsal.services.ValidadorDatos;
import jakarta.servlet.annotation.WebServlet;

import java.util.List;
import java.util.Map;

/**
 * PagoApiServlet  -  Paquete CONTROLLERS.API (Servlet)  ·  Taller 2
 * Rutas: GET /api/pagos, GET /api/pagos/{id}, POST /api/pagos,
 *        PUT /api/pagos/{id}, DELETE /api/pagos/{id}
 * Consultar: cualquier rol con sesión.  Crear/editar/eliminar: Administrador.
 * Las 5 acciones están en ControladorCrud; aquí solo va lo propio del módulo.
 */
@WebServlet(name = "PagoApiServlet", urlPatterns = {"/api/pagos/*"})
public class PagoApiServlet extends ControladorCrud<Pago> {

    @Override protected String modulo() { return "pagos"; }
    @Override protected String campoLlave() { return "idPago"; }
    @Override protected String nombreSingular() { return "Pago"; }

    @Override
    protected CrudModelo<Pago> crearModelo() {
        return new PagoModelo();
    }

    @Override
    protected List<String> validar(Map<String, Object> datos, boolean esNuevo) {
        return ValidadorDatos.validarPago(datos);
    }

    @Override
    protected Pago convertir(Map<String, Object> datos) {
        return Pago.desdeMapa(datos);
    }
}
