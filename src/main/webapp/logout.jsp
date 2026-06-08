<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // 1. Limpiar y destruir por completo la sesión del servidor (borra el usuario y el rol)
    session.removeAttribute("usuario");
    session.removeAttribute("rol");
    session.removeAttribute("invitado");
    session.invalidate();

    // 2. Redirigir de inmediato a la pantalla de bienvenida principal (index.jsp)
    response.sendRedirect("index.jsp");
%>