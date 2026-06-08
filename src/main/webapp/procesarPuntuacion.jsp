<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.cinedivertido.conexion.ConexionDB" %>
<%
    String usuario = (String) session.getAttribute("usuario");
    String juego = request.getParameter("juego");
    String puntosStr = request.getParameter("puntos");

    if (usuario == null || puntosStr == null) {
        response.sendRedirect("menu.jsp");
        return;
    }

    Connection conn = null;
    PreparedStatement psBusqueda = null;
    PreparedStatement psInsertar = null;
    ResultSet rs = null;

    try {
        conn = ConexionDB.obtenerConexion();
        
        // 1. Buscamos el ID numérico del usuario usando su nombre de sesión
        String sqlBusqueda = "SELECT id FROM usuarios WHERE usuario = ?";
        psBusqueda = conn.prepareStatement(sqlBusqueda);
        psBusqueda.setString(1, usuario);
        rs = psBusqueda.executeQuery();
        
        if (rs.next()) {
            int usuarioId = rs.getInt("id");
            int puntos = Integer.parseInt(puntosStr);
            
            // 2. Insertamos la puntuación en la tabla
            String sqlInsertar = "INSERT INTO puntuaciones (usuario_id, juego, puntos) VALUES (?, ?, ?)";
            psInsertar = conn.prepareStatement(sqlInsertar);
            psInsertar.setInt(1, usuarioId);
            psInsertar.setString(2, juego);
            psInsertar.setInt(3, puntos);
            psInsertar.executeUpdate();
        }
        
        // Al terminar, mandamos al niño directo a ver el Ranking de Líderes
        response.sendRedirect("ranking.jsp");

    } catch (Exception e) {
        e.printStackTrace();
        response.sendRedirect("menu.jsp");
    } finally {
        if (rs != null) rs.close();
        if (psBusqueda != null) psBusqueda.close();
        if (psInsertar != null) psInsertar.close();
        if (conn != null) conn.close();
    }
%>