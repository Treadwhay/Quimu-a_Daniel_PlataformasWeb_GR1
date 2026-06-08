<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CineDivertido - Registro</title>
<style>
    body { background-color: #0f172a; color: white; font-family: 'Comic Sans MS', sans-serif; text-align: center; padding-top: 50px; }
    .reg-box { background-color: #1e293b; border-radius: 20px; padding: 40px; display: inline-block; width: 340px; box-shadow: 0 10px 25px rgba(0,0,0,0.5); border: 3px solid #eab308; }
    h2 { color: #ef4444; margin-bottom: 25px; text-shadow: 1px 1px #000; }
    input[type="text"], input[type="password"] { width: 90%; padding: 12px; margin: 10px 0; border-radius: 12px; border: 2px solid #334155; font-size: 1rem; background-color: #0f172a; color: white; }
    input[type="text"]:focus, input[type="password"]:focus { border-color: #ef4444; outline: none; }
    .btn-reg { background-color: #eab308; color: #0f172a; border: none; padding: 12px 20px; border-radius: 25px; font-weight: bold; cursor: pointer; font-size: 1.1rem; width: 98%; margin-top: 15px; transition: 0.3s; }
    .btn-reg:hover { background-color: #ca8a04; transform: scale(1.03); }
    .error-msg { background-color: #7f1d1d; color: #f87171; padding: 10px; border-radius: 10px; font-weight: bold; margin-bottom: 15px; border: 1px solid #dc2626; }
</style>
</head>
<body>

    <div class="reg-box">
        <h2>🎟️ Crea tu Pase de Cine</h2>
        
        <%-- Validamos si el nombre de usuario ya existe en PostgreSQL --%>
        <% if ("exist".equals(request.getParameter("error"))) { %>
            <div class="error-msg">❌ El nombre de usuario ya está tomado.</div>
        <% } %>
        
        <%-- Validamos si ocurrió un error general al procesar la inserción --%>
        <% if ("true".equals(request.getParameter("error"))) { %>
            <div class="error-msg">❌ No se pudo crear la cuenta. Inténtalo de nuevo.</div>
        <% } %>

        <%-- Enviamos los datos explícitamente a la raíz con ./ --%>
        <form action="./procesarRegistro.jsp" method="POST">
            <input type="text" name="nombre" placeholder="⭐ Tu Nombre Completo" required><br>
            <input type="text" name="usuario" placeholder="👤 Nombre de Usuario" required><br>
            <input type="password" name="clave" placeholder="🔑 Crea tu Contraseña" required><br>
            <button type="submit" class="btn-reg">🚀 Registrarme y Entrar</button>
        </form>
        
        <p style="margin-top: 20px; font-size: 0.9rem;">¿Ya tienes cuenta? <a href="login.jsp" style="color: #ef4444; text-decoration: none; font-weight: bold;">Inicia sesión aquí</a></p>
    </div>

</body>
</html>