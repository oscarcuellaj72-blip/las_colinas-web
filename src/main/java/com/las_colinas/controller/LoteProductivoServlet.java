package com.las_colinas.controller;

import com.las_colinas.model.LoteProductivo;
import com.las_colinas.service.LoteProductivoService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Date;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/lotes-productivos")
public class LoteProductivoServlet extends HttpServlet {

    private static final String VISTA_LISTA = "/WEB-INF/views/LoteProductivo/lista.jsp";
    private static final String VISTA_FORM = "/WEB-INF/views/LoteProductivo/formulario.jsp";

    private LoteProductivoService service;

    @Override
    public void init() throws ServletException {
        this.service = new LoteProductivoService();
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
                    req.setAttribute("lote", new LoteProductivo());
                    req.getRequestDispatcher(VISTA_FORM).forward(req, resp);
                }
                case "editar" -> {
                    int id = parseEntero(req.getParameter("id"), "El ID del lote productivo es obligatorio.", "El ID debe ser un número entero válido.");
                    LoteProductivo lote = service.buscarPorId(id);
                    if (lote == null) {
                        resp.sendRedirect(req.getContextPath() + "/lotes-productivos?error=No+se+encontro+el+lote");
                        return;
                    }
                    req.setAttribute("lote", lote);
                    req.getRequestDispatcher(VISTA_FORM).forward(req, resp);
                }
                case "eliminar" -> {
                    int id = parseEntero(req.getParameter("id"), "El ID del lote productivo es obligatorio.", "El ID debe ser un número entero válido.");
                    service.eliminar(id);
                    resp.sendRedirect(req.getContextPath() + "/lotes-productivos?mensaje=Lote+eliminado");
                }
                case "listar" -> {
                    String buscar = req.getParameter("buscar");
                    List<LoteProductivo> lista = (buscar != null && !buscar.isBlank())
                            ? service.buscarPorCodigo(buscar)
                            : service.listar();
                    req.setAttribute("lotes", lista);
                    req.setAttribute("buscar", buscar);
                    req.getRequestDispatcher(VISTA_LISTA).forward(req, resp);
                }
                default -> resp.sendRedirect(req.getContextPath() + "/lotes-productivos?action=listar");
            }
        } catch (IllegalArgumentException e) {
            req.setAttribute("error", e.getMessage());
            cargarListaYDespachar(req, resp);
        } catch (SQLException e) {
            throw new ServletException("Error de base de datos en LoteProductivoServlet", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String idParam = req.getParameter("idLoteProductivo");
        String codigoLote = req.getParameter("codigoLote");
        String especie = req.getParameter("especie");
        String cantidadParam = req.getParameter("cantidadInicial");
        String fechaParam = req.getParameter("fechaIngreso");
        String unidadParam = req.getParameter("idUnidadProductiva");

        LoteProductivo lote = new LoteProductivo();
        lote.setCodigoLote(codigoLote);
        lote.setEspecie(especie);

        boolean esEdicion = idParam != null && !idParam.isBlank();

        try {
            if (esEdicion) {
                lote.setIdLoteProductivo(parseEntero(idParam, "El ID es obligatorio.", "El ID del lote no es válido."));
            }
            if (cantidadParam != null && !cantidadParam.isBlank()) {
                lote.setCantidadInicial(parseEntero(cantidadParam, "La cantidad inicial es obligatoria.", "La cantidad inicial debe ser un número entero válido."));
            }
            if (fechaParam != null && !fechaParam.isBlank()) {
                try {
                    lote.setFechaIngreso(Date.valueOf(fechaParam.trim()));
                } catch (IllegalArgumentException e) {
                    throw new IllegalArgumentException("La fecha de ingreso no tiene un formato válido (AAAA-MM-DD).");
                }
            }
            if (unidadParam != null && !unidadParam.isBlank()) {
                lote.setIdUnidadProductiva(parseEntero(unidadParam, "El ID de la unidad productiva es obligatorio.", "El ID de la unidad productiva debe ser un número entero válido."));
            }

            if (esEdicion && lote.getIdLoteProductivo() > 0) {
                service.actualizar(lote);
                resp.sendRedirect(req.getContextPath() + "/lotes-productivos?mensaje=Lote+actualizado");
            } else {
                service.guardar(lote);
                resp.sendRedirect(req.getContextPath() + "/lotes-productivos?mensaje=Lote+guardado");
            }
        } catch (IllegalArgumentException e) {
            req.setAttribute("error", e.getMessage());
            req.setAttribute("lote", lote);
            req.getRequestDispatcher(VISTA_FORM).forward(req, resp);
        } catch (SQLException e) {
            throw new ServletException("Error al guardar/actualizar el lote productivo", e);
        }
    }

    private int parseEntero(String valor, String mensajeVacio, String mensajeInvalido) {
        if (valor == null || valor.isBlank()) {
            throw new IllegalArgumentException(mensajeVacio);
        }
        try {
            return Integer.parseInt(valor.trim());
        } catch (NumberFormatException e) {
            throw new IllegalArgumentException(mensajeInvalido);
        }
    }

    private void cargarListaYDespachar(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            req.setAttribute("lotes", service.listar());
            req.getRequestDispatcher(VISTA_LISTA).forward(req, resp);
        } catch (SQLException e) {
            throw new ServletException("Error al cargar la lista de lotes productivos", e);
        }
    }
}
