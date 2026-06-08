package com.cinedivertido.conexion;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConexionDB {

    private static final String URL     = "jdbc:postgresql://172.17.42.121:5432/BD_CINE";
    private static final String USUARIO = "postgres";
    private static final String CLAVE   = "1234";

    public static Connection obtenerConexion() {
        Connection conexion = null;
        try {
            Class.forName("org.postgresql.Driver");
            conexion = DriverManager.getConnection(URL, USUARIO, CLAVE);
            System.out.println("✅ Conexión exitosa a BD_CINE");
        } catch (ClassNotFoundException e) {
            System.out.println("❌ Driver PostgreSQL no encontrado.");
            e.printStackTrace();
        } catch (SQLException e) {
            System.out.println("❌ No se pudo conectar a la base de datos.");
            e.printStackTrace();
        }
        return conexion;
    }
}
