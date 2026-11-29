package com.las_colinas.service;

import com.las_colinas.model.TipoUnidadProductiva;
import java.sql.SQLException;
import java.util.List;

public class PruebaTipoUnidadProductivaService {

    public static void main(String[] args) throws SQLException {
        TipoUnidadProductivaService service = new TipoUnidadProductivaService();

        System.out.println("=== 1. LISTAR TIPOS DE UNIDAD PRODUCTIVA (SERVICE) ===");
        List<TipoUnidadProductiva> lista = service.listar();
        System.out.println("Total registros: " + lista.size());
        for (TipoUnidadProductiva tipo : lista) {
            System.out.println(tipo);
        }

        if (!lista.isEmpty()) {
            int idConsulta = lista.get(0).getIdTipoUnidadProductiva();
            System.out.println("=== 2. BUSCAR POR ID (" + idConsulta + ") (SERVICE) ===");
            TipoUnidadProductiva encontrado = service.buscarPorId(idConsulta);
            System.out.println("Encontrado: " + encontrado);
        }
    }
}
