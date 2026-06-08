<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>CineDivertido - ¡Bienvenidos al Cine!</title>
    <%-- SCRIPT CRÍTICO: Librería de Google para renderizar y manipular objetos 3D (.glb / .gltf) --%>
    <script type="module" src="https://ajax.googleapis.com/ajax/libs/model-viewer/3.4.0/model-viewer.min.js"></script>
    <style>
        body { 
            background-color: #0f172a; 
            color: white; 
            font-family: 'Comic Sans MS', sans-serif; 
            margin: 0; 
            padding: 0; 
            text-align: center; 
        }
        /* Barra de navegación superior */
        .navbar { 
            background-color: #1e293b; 
            padding: 20px; 
            text-align: right; 
            box-shadow: 0 4px 15px rgba(0,0,0,0.5); 
        }
        /* Botones de acción tipo cartelera */
        .btn { 
            color: white; 
            padding: 14px 24px; 
            border: none; 
            border-radius: 25px; 
            cursor: pointer; 
            text-decoration: none; 
            font-weight: bold; 
            font-size: 1.1rem; 
            margin-left: 15px; 
            display: inline-block; 
            transition: 0.3s; 
            box-shadow: 0 4px 6px rgba(0,0,0,0.2); 
        }
        .btn-login { 
            background-color: #ef4444; 
        }
        .btn-login:hover { 
            background-color: #dc2626; 
            transform: scale(1.08); 
        }
        .btn-invitado { 
            background-color: #eab308; 
            color: #0f172a; 
        }
        .btn-invitado:hover { 
            background-color: #ca8a04; 
            transform: scale(1.08); 
        }
        
        /* Contenedor principal para alinear la bienvenida y el objeto 3D */
        .main-container { 
            margin-top: 20px; 
            padding: 20px; 
            display: flex; 
            flex-wrap: wrap; 
            justify-content: center; 
            align-items: center; 
            max-width: 1200px; 
            margin-left: auto; 
            margin-right: auto; 
        }
        h1 { 
            color: #eab308; 
            font-size: 3.5rem; 
            text-shadow: 3px 3px 0px #ef4444, 5px 5px 0px #000; 
            margin-bottom: 5px; 
        }
        
        /* Tarjeta izquierda de bienvenida */
        .marquee-card { 
            background-color: #1e293b; 
            border-radius: 30px; 
            padding: 40px; 
            max-width: 550px; 
            box-shadow: 0 15px 30px rgba(0,0,0,0.6); 
            border: 4px solid #eab308; 
            text-align: left; 
            margin: 15px; 
        }
        
        /* Contenedor derecho del Objeto 3D */
        .contenedor-3d { 
            width: 400px; 
            height: 400px; 
            margin: 15px; 
            background-color: #1e293b; 
            border-radius: 30px; 
            border: 4px dashed #ef4444; 
            box-shadow: 0 15px 30px rgba(0,0,0,0.6); 
            overflow: hidden; 
        }
        model-viewer { 
            width: 100%; 
            height: 100%; 
            --poster-color: transparent; 
        }

        /* NUEVA SECCIÓN: Tarjetas de funciones de abajo */
        .features-section {
            max-width: 1100px;
            margin: 50px auto 30px auto;
            padding: 0 20px;
        }
        .features-title {
            color: #eab308;
            font-size: 2rem;
            margin-bottom: 30px;
            text-shadow: 2px 2px #000;
        }
        .features-grid {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 20px;
        }
        .feature-item {
            background-color: #1e293b;
            border-top: 4px solid #ef4444;
            border-radius: 20px;
            padding: 25px;
            width: 280px;
            box-shadow: 0 8px 16px rgba(0,0,0,0.4);
            transition: 0.3s;
        }
        .feature-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 24px rgba(0,0,0,0.6);
        }
        .feature-icon {
            font-size: 2.5rem;
            margin-bottom: 10px;
        }
        .feature-item h3 {
            margin: 5px 0 10px 0;
            color: #eab308;
            font-size: 1.3rem;
        }
        .feature-item p {
            font-size: 0.95rem;
            color: #94a3b8;
            margin: 0;
            line-height: 1.5;
        }

        /* Pie de página */
        .footer-cine {
            margin-top: 60px;
            padding: 20px;
            background-color: #1e293b;
            color: #64748b;
            font-size: 0.9rem;
            border-top: 2px solid #334155;
        }
    </style>
</head>
<body>

    <%-- BARRA DE NAVEGACIÓN SUPERIOR CON RUTAS CORREGIDAS --%>
    <div class="navbar">
        <a href="login.jsp" class="btn btn-login">🎬 Iniciar Sesión</a>
        <%-- Apunta al nuevo intermediario para autorizar la sesión del invitado --%>
        <a href="procesarInvitado.jsp" class="btn btn-invitado">🍿 Jugar como Invitado</a>
    </div>

    <div style="font-size: 3rem; margin-top: 30px;">🌟 🎬 🌟</div>
    <h1>¡Bienvenidos a CineDivertido!</h1>
    <p style="font-size: 1.4rem; color: #94a3b8;">La sala de cine virtual interactiva</p>

    <div class="main-container">
        
        <%-- SECCIÓN IZQUIERDA: MENSAJE INFORMATIVO --%>
        <div class="marquee-card">
            <p style="font-size: 1.25rem; line-height: 1.8; margin: 0;">
                ¡Luces, cámara y acción! ✨<br><br>
                En <b>CineDivertido</b> podrás desafiar tus conocimientos en nuestra gran Maratón de Trivia, convertirte en un súper <b>Cazador de Películas</b> interactivo, o descubrir los secretos de los efectos especiales en la Escuela de Cine.<br><br>
                <span style="color: #eab308; font-weight: bold;">➡️ ¡Prueba interactuar con el visor 3D de la derecha arrastrándolo con el mouse y selecciona una de las opciones superiores para ingresar a la sala!</span>
            </p>
        </div>

        <%-- SECCIÓN DERECHA: VISOR 3D REAL --%>
        <div class="contenedor-3d">
            <%-- Muestra un modelo interactivo que rota solo (auto-rotate) y permite control del usuario (camera-controls) --%>
            <model-viewer 
                src="https://modelviewer.dev/shared-assets/models/Astronaut.glb" 
                alt="Modelo 3D Interactivo de la feria" 
                camera-controls 
                auto-rotate 
                shadow-intensity="1">
            </model-viewer>
        </div>

    </div>

    <%-- NUEVA SECCIÓN DE ATRACCIONES DE ABAJO --%>
    <div class="features-section">
        <div class="features-title">🍿 ¿Qué vas a descubrir hoy en el cine? 🎟️</div>
        <div class="features-grid">
            
            <div class="feature-item">
                <div class="feature-icon">🏆</div>
                <h3>Grandes Trivias</h3>
                <p>Responde preguntas animadas sobre tus películas favoritas, acumula estrellas y sube al podio del Cuadro de Honor.</p>
            </div>
            
            <div class="feature-item" style="border-top-color: #0284c7;">
                <div class="feature-icon">🎯</div>
                <h3>Cazador Experto</h3>
                <p>Pon a prueba tus reflejos seleccionando únicamente películas reales y evitando las astutas trampas de videojuegos.</p>
            </div>
            
            <div class="feature-item" style="border-top-color: #059669;">
                <div class="feature-icon">💡</div>
                <h3>Aprende Leyendo</h3>
                <p>Escucha cómo los estudios graban el sonido, usan las pantallas verdes y crean animaciones digitales en 3D.</p>
            </div>
            
        </div>
    </div>

    <%-- PIE DE PÁGINA DECORATIVO --%>
    <div class="footer-cine">
        <p>🍿 Proyecto Escolar CineDivertido © 2026 | Desarrollado con Java Web y Servidor Apache Tomcat 🎥</p>
    </div>

</body>
</html>