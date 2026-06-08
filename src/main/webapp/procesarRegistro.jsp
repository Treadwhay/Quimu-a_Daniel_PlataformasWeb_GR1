<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.cinedivertido.conexion.ConexionDB" %>
<%
    String nombre = request.getParameter("nombre");
    String usuario = request.getParameter("usuario");
    String clave = request.getParameter("clave");

    Connection conn = null;
    PreparedStatement ps = null;

    try {
        conn = ConexionDB.obtenerConexion();
        // Registro por defecto con el rol 'user'
        String query = "INSERT INTO usuarios (nombre, usuario, clave, rol) VALUES (?, ?, ?, 'user')";
        ps = conn.prepareStatement(query);
        ps.setString(1, nombre);
        ps.setString(2, usuario);
        ps.setString(3, clave);
        
        int filasAfiliadas = ps.executeUpdate();
        if (filasAfiliadas > 0) {
            // Guardamos el estado en la sesión actual
            session.setAttribute("usuario", usuario);
            session.setAttribute("rol", "user");
            response.sendRedirect("menu.jsp");
        } else {
            response.sendRedirect("registro.jsp?error=true");
        }
    } catch (SQLException e) {
        e.printStackTrace();
        // Captura si el nombre de usuario viola el parámetro UNIQUE
        response.sendRedirect("registro.jsp?error=exist");
    } finally {
        if (ps != null) ps.close();
        if (conn != null) conn.close();
    }
%>