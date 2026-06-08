<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CineDivertido - Iniciar Sesión</title>
<style>
    body { background-color: #0f172a; color: white; font-family: 'Comic Sans MS', sans-serif; text-align: center; padding-top: 50px; }
    .login-box { background-color: #1e293b; border-radius: 20px; padding: 40px; display: inline-block; width: 340px; box-shadow: 0 10px 25px rgba(0,0,0,0.5); border: 3px solid #ef4444; }
    h2 { color: #eab308; margin-bottom: 25px; text-shadow: 1px 1px #000; }
    input[type="text"], input[type="password"] { width: 90%; padding: 12px; margin: 10px 0; border-radius: 12px; border: 2px solid #334155; font-size: 1rem; background-color: #0f172a; color: white; }
    input[type="text"]:focus, input[type="password"]:focus { border-color: #eab308; outline: none; }
    .btn-submit { background-color: #ef4444; color: white; border: none; padding: 12px 20px; border-radius: 25px; font-weight: bold; cursor: pointer; font-size: 1.1rem; width: 98%; margin-top: 15px; transition: 0.3s; }
    .btn-submit:hover { background-color: #dc2626; transform: scale(1.03); }
    .error-msg { background-color: #7f1d1d; color: #f87171; padding: 10px; border-radius: 10px; font-weight: bold; margin-bottom: 15px; border: 1px solid #dc2626; }
</style>
</head>
<body>

    <div class="login-box">
        <h2>🎬 Taquilla de Entrada</h2>
        
        <% if ("true".equals(request.getParameter("error"))) { %>
            <div class="error-msg">❌ ¡Usuario o clave incorrectos!</div>
        <% } %>
        <% if ("db".equals(request.getParameter("error"))) { %>
            <div class="error-msg">❌ Error de conexión con el servidor.</div>
        <% } %>

        <form action="procesarLogin.jsp" method="POST">
            <input type="text" name="usuario" placeholder="👤 Tu Usuario" required><br>
            <input type="password" name="clave" placeholder="🔑 Tu Contraseña" required><br>
            <button type="submit" class="btn-submit">🍿 Entrar al Cine</button>
        </form>
        
        <p style="margin-top: 20px; font-size: 0.9rem;">¿No tienes cuenta? <a href="registro.jsp" style="color: #eab308; text-decoration: none; font-weight: bold;">Regístrate aquí</a></p>
        <a href="index.jsp" style="color: #94a3b8; text-decoration: none; display: block; margin-top: 15px; font-size: 0.9rem;">⬅️ Volver al Inicio</a>
    </div>

</body>
</html>