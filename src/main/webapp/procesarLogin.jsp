<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.cinedivertido.conexion.ConexionDB" %>
<%
    String userIn = request.getParameter("usuario");
    String claveIn = request.getParameter("clave");

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        conn = ConexionDB.obtenerConexion();
        
        // Buscamos el usuario en tu base local BD_CINE
        String query = "SELECT usuario, rol FROM usuarios WHERE usuario = ? AND clave = ?";
        ps = conn.prepareStatement(query);
        ps.setString(1, userIn);
        ps.setString(2, claveIn);
        
        rs = ps.executeQuery();

        if (rs.next()) {
            // CORREGIDO: Ahora sí guarda 'admin' o 'user' dinámicamente de la tabla
            session.setAttribute("usuario", rs.getString("usuario"));
            session.setAttribute("rol", rs.getString("rol")); 
            
            session.removeAttribute("invitado");
            response.sendRedirect("menu.jsp");
        } else {
            // Datos incorrectos
            response.sendRedirect("login.jsp?error=true");
        }
        
    } catch (Exception e) {
        e.printStackTrace();
        response.sendRedirect("login.jsp?error=db");
    } finally {
        if (rs != null) rs.close();
        if (ps != null) ps.close();
        if (conn != null) conn.close();
    }
%>