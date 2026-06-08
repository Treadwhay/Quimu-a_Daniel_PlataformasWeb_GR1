<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="com.cinedivertido.conexion.ConexionDB" %>
<%
    // 1. Control de seguridad en el procesador
    String rolActual = (String) session.getAttribute("rol");
    if (!"admin".equals(rolActual)) {
        response.sendRedirect("menu.jsp");
        return;
    }

    // 2. Capturar los datos del formulario del panel
    String operacion = request.getParameter("operacion");
    String idParam = request.getParameter("id");
    String nombre = request.getParameter("nombre");
    String usuario = request.getParameter("usuario");
    String clave = request.getParameter("clave");
    String rolFormulario = request.getParameter("role"); // Captura 'user' o 'admin'

    Connection conexion = null;
    PreparedStatement ps = null;

    try {
        conexion = ConexionDB.obtenerConexion();

        // CASO A: ELIMINAR UN USUARIO
        if ("eliminar".equals(operacion)) {
            String sql = "DELETE FROM usuarios WHERE id = ?";
            ps = conexion.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(idParam));
            ps.executeUpdate();
        } 
        
        // CASO B: GUARDAR (REGISTRAR NUEVO O ACTUALIZAR EXISTENTE)
        else if ("guardar".equals(operacion)) {
            
            // Si el campo ID tiene un número, significa que queremos ACTUALIZAR
            if (idParam != null && !idParam.trim().isEmpty()) {
                int id = Integer.parseInt(idParam);
                
                // Si escribieron una nueva clave, la actualizamos también
                if (clave != null && !clave.trim().isEmpty()) {
                    String sql = "UPDATE usuarios SET nombre = ?, usuario = ?, clave = ?, rol = ? WHERE id = ?";
                    ps = conexion.prepareStatement(sql);
                    ps.setString(1, nombre);
                    ps.setString(2, usuario);
                    ps.setString(3, clave);
                    ps.setString(4, rolFormulario);
                    ps.setInt(5, id);
                } else {
                    // Si dejaron la clave vacía, no la tocamos para no borrarla
                    String sql = "UPDATE usuarios SET nombre = ?, usuario = ?, rol = ? WHERE id = ?";
                    ps = conexion.prepareStatement(sql);
                    ps.setString(1, nombre);
                    ps.setString(2, usuario);
                    ps.setString(3, rolFormulario);
                    ps.setInt(4, id);
                }
                ps.executeUpdate();
            } 
            
            // Si el campo ID está vacío, significa que es un NUEVO REGISTRO
            else {
                String sql = "INSERT INTO usuarios (nombre, usuario, clave, rol) VALUES (?, ?, ?, ?)";
                ps = conexion.prepareStatement(sql);
                ps.setString(1, nombre);
                ps.setString(2, usuario);
                ps.setString(3, clave);
                ps.setString(4, rolFormulario);
                ps.executeUpdate();
            }
        }

        // Si todo sale bien, regresa al panel con una alerta de éxito (accion=ok)
        response.sendRedirect("panel-admin.jsp?accion=ok");

    } catch (Exception e) {
        e.printStackTrace();
        // En caso de error, regresa al panel mostrando el fallo en la consola
        response.sendRedirect("panel-admin.jsp?error=true");
    } finally {
        try { if (ps != null) ps.close(); } catch(Exception e){}
        try { if (conexion != null) conexion.close(); } catch(Exception e){}
    }
%>