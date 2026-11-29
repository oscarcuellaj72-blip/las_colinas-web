package com.las_colinas.service;

import com.las_colinas.dao.LoteProductivoDAO;
import com.las_colinas.dao.impl.LoteProductivoDAOImpl;
import com.las_colinas.model.LoteProductivo;
import java.sql.SQLException;
import java.util.List;

public class PruebaLoteProductivoDAO {

    public static void main(String[] args) throws SQLException {
        LoteProductivoDAO dao = new LoteProductivoDAOImpl();

        System.out.println("=== 1. LISTAR LOTES PRODUCTIVOS (DAO) ===");
        List<LoteProductivo> lista = dao.listar();
        System.out.println("Total registros: " + lista.size());
        lista.forEach(System.out::println);
    }
}
