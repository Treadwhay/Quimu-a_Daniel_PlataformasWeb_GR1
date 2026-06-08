<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // CONTROL DE SESIÓN: Si no hay usuario ni invitado, regresa al login
    String usuarioLogueado = (String) session.getAttribute("usuario");
    String rolActual = (String) session.getAttribute("rol");
    boolean esInvitado = session.getAttribute("invitado") != null;

    if (usuarioLogueado == null && !esInvitado) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Definir el nombre que se mostrará en la bienvenida
    String nombreMostrar = esInvitado ? "Invitado Especial 🍿" : usuarioLogueado;
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Menú Principal - CineDivertido</title>
    <style>
        body { 
            background-color: #0f172a; 
            color: white; 
            font-family: 'Comic Sans MS', sans-serif; 
            text-align: center; 
            padding: 20px;
        }
        .header-menu {
            margin-top: 20px;
            margin-bottom: 40px;
        }
        h1 { 
            color: #eab308; 
            text-shadow: 3px 3px #000; 
            font-size: 2.8rem;
            margin-bottom: 10px;
        }
        .welcome-text {
            font-size: 1.3rem;
            color: #94a3b8;
        }
        /* Contenedor principal de opciones */
        .container-menu {
            max-width: 900px;
            margin: 0 auto;
            padding: 10px;
        }
        /* Fila superior para los 3 juegos principales */
        .grid-juegos {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
            margin-bottom: 25px;
        }
        /* Tarjetas estilo cartelera */
        .card {
            color: white;
            text-decoration: none;
            padding: 40px 20px;
            border-radius: 25px;
            font-size: 1.5rem;
            font-weight: bold;
            box-shadow: 0 10px 20px rgba(0,0,0,0.5);
            transition: 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            text-shadow: 2px 2px #000;
            border: 4px solid transparent;
        }
        .card:hover {
            transform: scale(1.06);
            border-color: white;
            box-shadow: 0 15px 30px rgba(0,0,0,0.7);
        }
        /* Fila inferior para centrar botones individuales */
        .center-row {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 20px;
            margin-top: 10px;
        }
        .card-sm {
            width: 100%;
            max-width: 350px;
            border-radius: 25px;
        }
        .btn-logout {
            background-color: #ef4444;
            color: white;
            border: none;
            padding: 10px 25px;
            border-radius: 20px;
            font-weight: bold;
            font-size: 1rem;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            margin-top: 40px;
            transition: 0.3s;
        }
        .btn-logout:hover {
            background-color: #dc2626;
            transform: scale(1.05);
        }
    </style>
</head>
<body>

    <div class="header-menu">
        <h1>🎬 ¡Bienvenidos a CineDivertido! 🎥</h1>
        <p class="welcome-text">Hola, <span style="color: #eab308; font-weight: bold;"><%= nombreMostrar %></span>. ¡Elige tu próxima función!</p>
    </div>

    <div class="container-menu">
        <%-- LOS 3 JUEGOS PRINCIPALES ARRIBA --%>
        <div class="grid-juegos">
            <a href="trivias.jsp" class="card" style="background-color: #b91c1c;">🏆 Desafío Trivia</a>
            <a href="reto-peliculas.jsp" class="card" style="background-color: #0284c7;">🎬 Cazador de Películas</a>
            <a href="aprender.jsp" class="card" style="background-color: #059669;">💡 Escuela de Cine</a>
        </div>
        
        <%-- BOTONES DE CONTROL INFERIORES --%>
        <div class="center-row">
            <%-- El Ranking lo ven todos siempre --%>
            <a href="ranking.jsp" class="card card-sm" style="background-color: #eab308; color: #0f172a; text-shadow: none;">🥇 Cuadro de Honor</a>
            
            <%-- BOTÓN SECRETO: Solo aparece si ingresó el administrador --%>
            <% if ("admin".equals(rolActual)) { %>
                <a href="panel-admin.jsp" class="card card-sm" style="background-color: #475569; border: 4px solid #ef4444;">🛠️ Panel de Control</a>
            <% } %>
        </div>
    </div>

    <br>
    <a href="logout.jsp" class="btn-logout">🚪 Salir de la Sala (Cerrar Sesión)</a>

</body>
</html>