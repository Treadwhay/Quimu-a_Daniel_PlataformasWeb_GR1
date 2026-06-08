<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // 1. Activamos la bandera de invitado en la sesión del servidor
    session.setAttribute("invitado", "true");
    
    // 2. Nos aseguramos de limpiar cualquier rastro de usuario real anterior
    session.removeAttribute("usuario");

    // 3. Saltamos limpiamente al menú principal ya autorizados
    response.sendRedirect("menu.jsp");
%>