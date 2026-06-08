<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("usuario") == null && session.getAttribute("invitado") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    boolean esInvitado = session.getAttribute("invitado") != null;
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Cazador de Películas - EXPERTO</title>
<style>
    body { background-color: #0f172a; color: white; font-family: 'Comic Sans MS', sans-serif; text-align: center; padding: 20px; }
    h1 { color: #eab308; text-shadow: 2px 2px #000; margin-bottom: 5px; }
    
    /* Barra de estado del juego */
    .status-bar { display: flex; justify-content: center; gap: 40px; margin: 15px 0; font-size: 1.5rem; font-weight: bold; }
    .timer { color: #f43f5e; text-shadow: 1px 1px #000; }
    .lives { color: #ef4444; }
    .score-board { color: #eab308; text-shadow: 1px 1px #000; }
    
    .game-zone { max-width: 850px; margin: 0 auto; background: #1e293b; padding: 25px; border-radius: 25px; box-shadow: 0 10px 25px rgba(0,0,0,0.4); border: 3px solid #0284c7; }
    
    /* Rejilla para los 12 botones */
    .grid-botones { display: grid; grid-template-columns: repeat(auto-fit, minmax(180px, 1fr)); gap: 15px; margin-top: 15px; }
    
    .btn-game { background-color: #0f172a; color: white; border: 2px solid #334155; padding: 15px 10px; font-size: 1.1rem; border-radius: 15px; cursor: pointer; font-weight: bold; transition: 0.3s; }
    .btn-game:hover { transform: scale(1.05); border-color: #eab308; }
    
    .oculto { display: none; }
    .btn-cine { background-color: #ef4444; color: white; padding: 12px 25px; border: none; border-radius: 25px; font-weight: bold; font-size: 1.2rem; cursor: pointer; text-decoration: none; display: inline-block; transition: 0.3s; box-shadow: 0 4px 6px rgba(0,0,0,0.3); }
    .btn-cine:hover { background-color: #dc2626; transform: scale(1.05); }
</style>
<script>
    let puntuacionActual = 0;
    let peliculasEncontradas = 0;
    let vidas = 3;
    let tiempoRestante = 20; // 20 segundos para ganar
    let idIntervalo;
    const totalPeliculas = 6; // Hay exactamente 6 películas reales escondidas

    // Iniciar el reloj en reversa cuando cargue la página
    window.onload = function() {
        idIntervalo = setInterval(contarTiempo, 1000);
    };

    function contarTiempo() {
        tiempoRestante--;
        document.getElementById("reloj").innerText = tiempoRestante + "s";
        
        if (tiempoRestante <= 0) {
            clearInterval(idIntervalo);
            terminarPartida("⏱️ ¡Se agotó el tiempo de la función!");
        }
    }

    function evaluarSeleccion(esPelicula, clickTarget) {
        if (esPelicula) {
            puntuacionActual += 10;
            clickTarget.style.backgroundColor = "#059669"; // Verde por acierto
            clickTarget.style.borderColor = "#34d399";
            peliculasEncontradas++;
        } else {
            puntuacionActual -= 5;
            vidas--;
            clickTarget.style.backgroundColor = "#dc2626"; // Rojo por error
            clickTarget.style.borderColor = "#f87171";
            
            // Actualizar corazones en pantalla
            document.getElementById("corazones").innerText = "❤️".repeat(vidas) + "🖤".repeat(3 - vidas);
        }
        
        clickTarget.disabled = true; 
        document.getElementById("puntosGlobales").innerText = puntuacionActual;
        
        // CONDICIÓN VICTORIA: Encontró todas las películas
        if (peliculasEncontradas >= totalPeliculas) {
            clearInterval(idIntervalo);
            setTimeout(() => terminarPartida("🎉 ¡Victoria! Encontraste todas las películas 🎉"), 500);
        }
        
        // CONDICIÓN DERROTA: Se quedó sin vidas
        if (vidas <= 0) {
            clearInterval(idIntervalo);
            setTimeout(() => terminarPartida("💥 ¡Game Over! Rompiste demasiadas cintas de cine 💥"), 500);
        }
    }

    function terminarPartida(mensajeFinal) {
        document.getElementById("bloque-juego").classList.add("oculto");
        document.getElementById("bloque-final").classList.remove("oculto");
        document.getElementById("titulo-final").innerText = mensajeFinal;
        
        // Guardamos los puntos finales en el formulario (si es menor a 0, guardamos 0)
        document.getElementById("puntosAEnviar").value = puntuacionActual < 0 ? 0 : puntuacionActual;
    }
</script>
</head>
<body>

    <h1>🎬 ¡Cazador de Películas: Nivel Experto! 🍿</h1>
    
    <%-- PANEL INTERACTIVO DE JUEGO --%>
    <div id="bloque-juego">
        <p style="font-size: 1.1rem; color: #94a3b8; margin: 5px 0;">¡Atrapa las <b>6 películas</b> antes de que el tiempo expire! Cuidado con los 3 fallos.</p>
        
        <%-- CONTADORES EN TIEMPO REAL --%>
        <div class="status-bar">
            <div class="timer">⏰ Tiempo: <span id="reloj">20s</span></div>
            <div class="lives">Vidas: <span id="corazones">❤️❤️❤️</span></div>
            <div class="score-board">Estrellas: <span id="puntosGlobales">0</span> ⭐</div>
        </div>

        <div class="game-zone">
            <div class="grid-botones">
                <button class="btn-game" onclick="evaluarSeleccion(true, this)">Toy Story 🧸</button>
                <button class="btn-game" onclick="evaluarSeleccion(false, this)">Minecraft ⛏️</button>
                <button class="btn-game" onclick="evaluarSeleccion(true, this)">Shrek 🧌</button>
                <button class="btn-game" onclick="evaluarSeleccion(false, this)">Super Mario 🍄</button>
                
                <button class="btn-game" onclick="evaluarSeleccion(false, this)">Roblox 🟥</button>
                <button class="btn-game" onclick="evaluarSeleccion(true, this)">El Rey León 🦁</button>
                <button class="btn-game" onclick="evaluarSeleccion(false, this)">Fortnite 🔫</button>
                <button class="btn-game" onclick="evaluarSeleccion(true, this)">Frozen ❄️</button>
                
                <button class="btn-game" onclick="evaluarSeleccion(true, this)">Cars ⚡</button>
                <button class="btn-game" onclick="evaluarSeleccion(false, this)">FIFA 26 ⚽</button>
                <button class="btn-game" onclick="evaluarSeleccion(true, this)">Coco 🎸</button>
                <button class="btn-game" onclick="evaluarSeleccion(false, this)">Zelda 🗡️</button>
            </div>
        </div>
    </div>

    <%-- PANTALLA DE RESULTADOS FINAL --%>
    <div id="bloque-final" class="oculto">
        <div class="game-zone" style="border: 4px solid #eab308; max-width: 550px; margin-top: 20px;">
            <h2 id="titulo-final" style="color: #eab308; font-size: 1.8rem;"></h2>
            <p style="font-size: 1.2rem; margin-bottom: 25px;">Tu puntaje ha sido registrado en las bobinas del servidor.</p>
            
            <% if (esInvitado) { %>
                <p class="text-warning fw-bold">⚠️ Modo Invitado activo. Regístrate para figurar en la cartelera.</p>
                <a href="ranking.jsp" class="btn-cine" style="background-color: #eab308; color: #0f172a;">Ver Tabla de Posiciones 🏆</a>
            <% } else { %>
                <form action="procesarPuntuacion.jsp" method="POST">
                    <input type="hidden" id="puntosAEnviar" name="puntos" value="0">
                    <input type="hidden" name="juego" value="Cazador Pelis">
                    <button type="submit" class="btn-cine">💾 Guardar mi Puntuación</button>
                </form>
            <% } %>
        </div>
    </div>

    <br><br>
    <a href="menu.jsp" style="color: #eab308; text-decoration: none; font-weight: bold; font-size: 1.2rem;">⬅️ Volver al Menú</a>

</body>
</html>