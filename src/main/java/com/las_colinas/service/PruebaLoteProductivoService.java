package com.las_colinas.service;

import com.las_colinas.model.LoteProductivo;
import java.sql.SQLException;
import java.util.List;

public class PruebaLoteProductivoService {

    public static void main(String[] args) throws SQLException {
        LoteProductivoService service = new LoteProductivoService();

        System.out.println("=== 1. LISTAR LOTES PRODUCTIVOS (SERVICE) ===");
        List<LoteProductivo> lista = service.listar();
        System.out.println("Total registros: " + lista.size());
        for (LoteProductivo lote : lista) {
            System.out.println(lote);
        }

        if (!lista.isEmpty()) {
            int idConsulta = lista.get(0).getIdLoteProductivo();
            System.out.println("=== 2. BUSCAR POR ID (" + idConsulta + ") (SERVICE) ===");
            LoteProductivo encontrado = service.buscarPorId(idConsulta);
            System.out.println("Encontrado: " + encontrado);
        }
    }
}
