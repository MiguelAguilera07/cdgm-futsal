package com.cdgm.futsal.controllers;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * Control (MVC) para el módulo de Inscripciones.
 * Solo hace forward hacia la Vista JSP; los datos los pide la vista a /api/inscripciones.
 */
@WebServlet("/inscripciones")
public class InscripcionesServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/views/inscripciones.jsp");
        rd.forward(request, response);
    }
}
