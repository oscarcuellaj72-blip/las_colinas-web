package com.las_colinas.controller;

import com.las_colinas.model.TipoUnidadProductiva;
import com.las_colinas.service.TipoUnidadProductivaService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/tipos-unidad-productiva")
public class TipoUnidadProductivaServlet extends HttpServlet {

    private static final String VISTA_LISTA = "/WEB-INF/views/TipoUnidadProductiva/lista.jsp";
    private static final String VISTA_FORM = "/WEB-INF/views/TipoUnidadProductiva/formulario.jsp";

    private TipoUnidadProductivaService service;

    @Override
    public void init() throws ServletException {
        this.service = new TipoUnidadProductivaService();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String action = req.getParameter("action");
        if (action == null || action.isBlank()) {
            action = "listar";
        }

        try {
            switch (action) {
                case "nuevo" -> {
                    req.setAttribute("tipo", new TipoUnidadProductiva());
                    req.getRequestDispatcher(VISTA_FORM).forward(req, resp);
                }
                case "editar" -> {
                    int id = parseId(req.getParameter("id"));
                    TipoUnidadProductiva tipo = service.buscarPorId(id);
                    if (tipo == null) {
                        resp.sendRedirect(req.getContextPath() + "/tipos-unidad-productiva?error=No+se+encontro+el+registro");
                        return;
                    }
                    req.setAttribute("tipo", tipo);
                    req.getRequestDispatcher(VISTA_FORM).forward(req, resp);
                }
                case "eliminar" -> {
                    int id = parseId(req.getParameter("id"));
                    service.eliminar(id);
                    resp.sendRedirect(req.getContextPath() + "/tipos-unidad-productiva?mensaje=Registro+eliminado");
                }
                case "listar" -> {
                    String buscar = req.getParameter("buscar");
                    List<TipoUnidadProductiva> lista = (buscar != null && !buscar.isBlank())
                            ? service.buscarPorNombre(buscar)
                            : service.listar();
                    req.setAttribute("tipos", lista);
                    req.setAttribute("buscar", buscar);
                    req.getRequestDispatcher(VISTA_LISTA).forward(req, resp);
                }
                default -> resp.sendRedirect(req.getContextPath() + "/tipos-unidad-productiva?action=listar");
            }
        } catch (IllegalArgumentException e) {
            req.setAttribute("error", e.getMessage());
            cargarListaYDespachar(req, resp);
        } catch (SQLException e) {
            throw new ServletException("Error de base de datos en TipoUnidadProductivaServlet", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String idParam = req.getParameter("idTipoUnidadProductiva");
        String nombre = req.getParameter("nombreTipoUnidadProductiva");

        TipoUnidadProductiva tipo = new TipoUnidadProductiva();
        tipo.setNombreTipoUnidadProductiva(nombre);

        boolean esEdicion = idParam != null && !idParam.isBlank();
        if (esEdicion) {
            try {
                tipo.setIdTipoUnidadProductiva(Integer.parseInt(idParam.trim()));
            } catch (NumberFormatException e) {
                req.setAttribute("error", "El identificador no es válido.");
                req.setAttribute("tipo", tipo);
                req.getRequestDispatcher(VISTA_FORM).forward(req, resp);
                return;
            }
        }

        try {
            if (esEdicion && tipo.getIdTipoUnidadProductiva() > 0) {
                service.actualizar(tipo);
                resp.sendRedirect(req.getContextPath() + "/tipos-unidad-productiva?mensaje=Registro+actualizado");
            } else {
                service.guardar(tipo);
                resp.sendRedirect(req.getContextPath() + "/tipos-unidad-productiva?mensaje=Registro+guardado");
            }
        } catch (IllegalArgumentException e) {
            req.setAttribute("error", e.getMessage());
            req.setAttribute("tipo", tipo);
            req.getRequestDispatcher(VISTA_FORM).forward(req, resp);
        } catch (SQLException e) {
            throw new ServletException("Error al guardar/actualizar el tipo de unidad productiva", e);
        }
    }

    private int parseId(String idParam) {
        if (idParam == null || idParam.isBlank()) {
            throw new IllegalArgumentException("El ID es obligatorio.");
        }
        try {
            return Integer.parseInt(idParam.trim());
        } catch (NumberFormatException e) {
            throw new IllegalArgumentException("El ID debe ser un número entero válido.");
        }
    }

    private void cargarListaYDespachar(HttpServletRequest req, HttpServletResponse resp)
        throws ServletException, IOException {
    try {
        req.setAttribute("tipos", service.listar());
        req.getRequestDispatcher(VISTA_LISTA).forward(req, resp);
    } catch (SQLException e) {
        throw new ServletException("Error al cargar la lista de tipos de unidad productiva", e);
    }
}
}
