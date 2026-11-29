package com.las_colinas.service;

import com.las_colinas.dao.TipoUnidadProductivaDAO;
import com.las_colinas.dao.impl.TipoUnidadProductivaDAOImpl;
import com.las_colinas.model.TipoUnidadProductiva;
import java.sql.SQLException;
import java.util.List;

public class PruebaTipoUnidadProductivaDAO {

    public static void main(String[] args) throws SQLException {
        TipoUnidadProductivaDAO dao = new TipoUnidadProductivaDAOImpl();

        System.out.println("=== 1. LISTAR TIPOS DE UNIDAD PRODUCTIVA (DAO) ===");
        List<TipoUnidadProductiva> lista = dao.listar();
        System.out.println("Total registros: " + lista.size());
        lista.forEach(System.out::println);

        System.out.println("=== 2. GUARDAR NUEVO TIPO (DAO) ===");
        TipoUnidadProductiva nuevo = new TipoUnidadProductiva();
        nuevo.setNombreTipoUnidadProductiva("Ganadería");
        dao.guardar(nuevo);
        System.out.println("Operación guardar ejecutada.");

        System.out.println("=== 3. LISTAR DESPUÉS DE GUARDAR (DAO) ===");
        dao.listar().forEach(System.out::println);
    }
}
