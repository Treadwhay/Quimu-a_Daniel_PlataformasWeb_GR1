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
<title>Desafío Trivia - CineDivertido</title>
<style>
    body { background-color: #0f172a; color: white; font-family: 'Comic Sans MS', sans-serif; text-align: center; padding: 30px; }
    h1 { color: #eab308; text-shadow: 2px 2px #000; }
    .trivia-box { max-width: 600px; margin: 20px auto; background: #1e293b; padding: 25px; border-radius: 25px; box-shadow: 0 10px 25px rgba(0,0,0,0.4); border: 2px solid #b91c1c; }
    .btn-ans { background-color: #0f172a; color: white; border: 2px solid #334155; padding: 12px 20px; width: 100%; text-align: left; margin: 8px 0; border-radius: 15px; font-size: 1.1rem; cursor: pointer; transition: 0.2s; }
    .btn-ans:hover { border-color: #eab308; background-color: #1e293b; }
    .score-board { font-size: 2.2rem; color: #eab308; margin: 20px 0; font-weight: bold; }
    .oculto { display: none; }
    .btn-cine { background-color: #ef4444; color: white; padding: 12px 25px; border: none; border-radius: 25px; font-weight: bold; font-size: 1.2rem; cursor: pointer; text-decoration: none; display: inline-block; transition: 0.3s; }
    .btn-cine:hover { background-color: #dc2626; transform: scale(1.05); }
</style>
<script>
    let puntosTrivia = 0;
    let preguntasRespondidas = 0;
    const totalPreguntas = 14; // Expandido oficialmente a 14 preguntas en total

    function verificarRespuesta(esCorrecta, boton, nameGrupo) {
        let opciones = document.getElementsByName(nameGrupo);
        for(let i=0; i<opciones.length; i++) {
            opciones[i].disabled = true;
        }

        if (esCorrecta) {
            puntosTrivia += 10; // +10 estrellas por acierto
            boton.style.backgroundColor = "#059669";
            boton.style.borderColor = "#34d399";
        } else {
            puntosTrivia -= 5; // -5 estrellas por penalización
            boton.style.backgroundColor = "#dc2626";
            boton.style.borderColor = "#f87171";
        }

        document.getElementById("puntosGlobales").innerText = puntosTrivia;
        
        preguntasRespondidas++;
        if(preguntasRespondidas >= totalPreguntas) {
            setTimeout(finalizarTrivia, 800);
        }
    }

    function finalizarTrivia() {
        document.getElementById("zona-trivia").classList.add("oculto");
        document.getElementById("bloque-final-trivia").classList.remove("oculto");
        document.getElementById("puntosAEnviar").value = puntosTrivia;
    }
</script>
</head>
<body>

    <h1>🏆 ¡Gran Maratón Trivia de Cine! 🍿</h1>

    <div id="zona-trivia">
        <div class="score-board">Estrellas: <span id="puntosGlobales">0</span> ⭐</div>

        <div class="trivia-box">
            <p class="fw-bold" style="font-size: 1.2rem;">1. ¿Qué tipo de juguete es el vaquero Woody en Toy Story?</p>
            <button name="p1" class="btn-ans" onclick="verificarRespuesta(true, this, 'p1')">🤠 Un muñeco vaquero de trapo con cuerda</button>
            <button name="p1" class="btn-ans" onclick="verificarRespuesta(false, this, 'p1')">🚀 Un guardián espacial con luces láser</button>
            <button name="p1" class="btn-ans" onclick="verificarRespuesta(false, this, 'p1')">🦖 Un tiranosaurio Rex muy miedoso</button>
        </div>

        <div class="trivia-box">
            <p class="fw-bold" style="font-size: 1.2rem;">2. ¿De qué color es el ogro Shrek?</p>
            <button name="p2" class="btn-ans" onclick="verificarRespuesta(false, this, 'p2')">🔵 Azul brillante</button>
            <button name="p2" class="btn-ans" onclick="verificarRespuesta(true, this, 'p2')">🟢 Verde pantano</button>
            <button name="p2" class="btn-ans" onclick="verificarRespuesta(false, this, 'p2')">🔴 Rojo fuego</button>
        </div>

        <div class="trivia-box">
            <p class="fw-bold" style="font-size: 1.2rem;">3. En la película Frozen, ¿cómo se llama el muñeco de nieve que ama los abrazos cálidos?</p>
            <button name="p3" class="btn-ans" onclick="verificarRespuesta(true, this, 'p3')">⛄ Olaf</button>
            <button name="p3" class="btn-ans" onclick="verificarRespuesta(false, this, 'p3')">🦌 Sven</button>
            <button name="p3" class="btn-ans" onclick="verificarRespuesta(false, this, 'p3')">🏔️ Kristoff</button>
        </div>

        <div class="trivia-box">
            <p class="fw-bold" style="font-size: 1.2rem;">4. ¿Qué animal es Simba en la famosa película de Disney?</p>
            <button name="p4" class="btn-ans" onclick="verificarRespuesta(false, this, 'p4')">🐯 Un tigre de Bengala</button>
            <button name="p4" class="btn-ans" onclick="verificarRespuesta(true, this, 'p4')">🦁 Un león, el futuro rey</button>
            <button name="p4" class="btn-ans" onclick="verificarRespuesta(false, this, 'p4')">🐻 Un oso grande y perezoso</button>
        </div>

        <div class="trivia-box">
            <p class="fw-bold" style="font-size: 1.2rem;">5. ¿Cuál es el superhéroe arácnido que usa telarañas para balancearse entre edificios?</p>
            <button name="p5" class="btn-ans" onclick="verificarRespuesta(false, this, 'p5')">🦇 Batman</button>
            <button name="p5" class="btn-ans" onclick="verificarRespuesta(false, this, 'p5')">🤖 Iron Man</button>
            <button name="p5" class="btn-ans" onclick="verificarRespuesta(true, this, 'p5')">🕷️ Spider-Man</button>
        </div>

        <div class="trivia-box">
            <p class="fw-bold" style="font-size: 1.2rem;">6. En Buscando a Nemo, ¿qué tipo de pez es Nemo?</p>
            <button name="p6" class="btn-ans" onclick="verificarRespuesta(true, this, 'p6')">🐠 Pez Payaso</button>
            <button name="p6" class="btn-ans" onclick="verificarRespuesta(false, this, 'p6')">🦈 Tiburón Blanco</button>
            <button name="p6" class="btn-ans" onclick="verificarRespuesta(false, this, 'p6')">🐟 Cirujano Azul (como Dory)</button>
        </div>

        <div class="trivia-box">
            <p class="fw-bold" style="font-size: 1.2rem;">7. ¿Cómo se llama el rayo de carreras más veloz de la película Cars?</p>
            <button name="p7" class="btn-ans" onclick="verificarRespuesta(false, this, 'p7')">🚜 Mate</button>
            <button name="p7" class="btn-ans" onclick="verificarRespuesta(true, this, 'p7')">⚡ Rayo McQueen</button>
            <button name="p7" class="btn-ans" onclick="verificarRespuesta(false, this, 'p7')">🏎️ Francesco Bernoulli</button>
        </div>

        <div class="trivia-box">
            <p class="fw-bold" style="font-size: 1.2rem;">8. ¿Quiénes son las pequeñas criaturas amarillas que ayudan a Gru en Mi Villano Favorito?</p>
            <button name="p8" class="btn-ans" onclick="verificarRespuesta(true, this, 'p8')">🍌 Los Minions</button>
            <button name="p8" class="btn-ans" onclick="verificarRespuesta(false, this, 'p8')">🧠 Los Pitufos</button>
            <button name="p8" class="btn-ans" onclick="verificarRespuesta(false, this, 'p8')">🐿️ Las Ardillas</button>
        </div>

        <div class="trivia-box">
            <p class="fw-bold" style="font-size: 1.2rem;">9. En la película Coco, ¿qué instrumento musical le encanta tocar a Miguel?</p>
            <button name="p9" class="btn-ans" onclick="verificarRespuesta(false, this, 'p9')">🎺 Una trompeta de plata</button>
            <button name="p9" class="btn-ans" onclick="verificarRespuesta(true, this, 'p9')">🎸 Una guitarra</button>
            <button name="p9" class="btn-ans" onclick="verificarRespuesta(false, this, 'p9')">🥁 Una batería ruidosa</button>
        </div>

        <div class="trivia-box">
            <p class="fw-bold" style="font-size: 1.2rem;">10. En Intensamente, ¿cuál es la emoción de color azul que siempre está llorando?</p>
            <button name="p10" class="btn-ans" onclick="verificarRespuesta(false, this, 'p10')">💚 Desagrado</button>
            <button name="p10" class="btn-ans" onclick="verificarRespuesta(false, this, 'p10')">💜 Temor</button>
            <button name="p10" class="btn-ans" onclick="verificarRespuesta(true, this, 'p10')">💙 Tristeza</button>
        </div>

        <div class="trivia-box">
            <p class="fw-bold" style="font-size: 1.2rem;">11. ¿Cuál es el nombre del semidiós cambiante que acompaña a Moana con su anzuelo mágico?</p>
            <button name="p11" class="btn-ans" onclick="verificarRespuesta(true, this, 'p11')">🌀 Maui</button>
            <button name="p11" class="btn-ans" onclick="verificarRespuesta(false, this, 'p11')">🌋 Tamatoa</button>
            <button name="p11" class="btn-ans" onclick="verificarRespuesta(false, this, 'p11')">🌊 Hércules</button>
        </div>

        <div class="trivia-box">
            <p class="fw-bold" style="font-size: 1.2rem;">12. En Encanto, ¿de quién no se habla ni se debe hablar en la familia Madrigal?</p>
            <button name="p12" class="btn-ans" onclick="verificarRespuesta(false, this, 'p12')">🦋 De Mirabel</button>
            <button name="p12" class="btn-ans" onclick="verificarRespuesta(true, this, 'p12')">⏳ De Bruno</button>
            <button name="p12" class="btn-ans" onclick="verificarRespuesta(false, this, 'p12')">🌹 De Isabela</button>
        </div>

        <div class="trivia-box">
            <p class="fw-bold" style="font-size: 1.2rem;">13. ¿Cómo se llama el dragón Furia Nocturna que es amigo de Hipo en Cómo entrenar a tu dragón?</p>
            <button name="p13" class="btn-ans" onclick="verificarRespuesta(true, this, 'p13')">🖤 Chimuelo (Desdentao)</button>
            <button name="p13" class="btn-ans" onclick="verificarRespuesta(false, this, 'p13')">🔥 Tormenta</button>
            <button name="p13" class="btn-ans" onclick="verificarRespuesta(false, this, 'p13')">🌿 Barrilete</button>
        </div>

        <div class="trivia-box">
            <p class="fw-bold" style="font-size: 1.2rem;">14. ¿Qué tipo de animal es Alex en las divertidas películas de Madagascar?</p>
            <button name="p14" class="btn-ans" onclick="verificarRespuesta(false, this, 'p14')">🦓 Una cebra a rayas</button>
            <button name="p14" class="btn-ans" onclick="verificarRespuesta(false, this, 'p14')">🦛 Un hipopótamo fuerte</button>
            <button name="p14" class="btn-ans" onclick="verificarRespuesta(true, this, 'p14')">🦁 Un león que sabe bailar</button>
        </div>
    </div>

    <div id="bloque-final-trivia" class="oculto">
        <div class="trivia-box" style="border: 4px solid #eab308; max-width: 500px;">
            <h2 style="color: #eab308;">🎬 ¡Trivia Completada! 🎬</h2>
            <p style="font-size: 1.2rem;">Tus respuestas fueron evaluadas por el proyector.</p>
            
            <% if (esInvitado) { %>
                <p class="text-warning fw-bold">⚠️ Los invitados no guardan récord en el ranking.</p>
                <a href="ranking.jsp" class="btn-cine" style="background-color: #eab308; color: black;">Ver Tablero de Líderes 🏆</a>
            <% } else { %>
                <form action="procesarTrivia.jsp" method="POST">
                    <input type="hidden" id="puntosAEnviar" name="puntos" value="0">
                    <input type="hidden" name="juego" value="Desafio Trivia">
                    <button type="submit" class="btn-cine">💾 Guardar mi Puntuación</button>
                </form>
            <% } %>
        </div>
    </div>

    <br><br>
    <a href="menu.jsp" style="color: #eab308; text-decoration: none; font-weight: bold; font-size: 1.2rem;">⬅️ Volver al Menú</a>

</body>
</html>