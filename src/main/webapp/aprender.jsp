<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("usuario") == null && session.getAttribute("invitado") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Escuela de Cine - CineDivertido</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #0f172a; color: white; font-family: 'Comic Sans MS', sans-serif; padding: 30px; }
        h1 { color: #eab308; text-shadow: 2px 2px #000; font-size: 2.8rem; }
        .box-info { background-color: #1e293b; border-radius: 20px; padding: 25px; box-shadow: 0 10px 25px rgba(0,0,0,0.4); border-left: 6px solid #059669; height: 100%; transition: 0.3s; }
        .box-info:hover { transform: translateY(-5px); box-shadow: 0 12px 30px rgba(5, 150, 105, 0.2); }
        h3 { color: #ef4444; font-size: 1.4rem; margin-top: 5px; font-weight: bold; }
        p { font-size: 1.05rem; line-height: 1.6; color: #cbd5e1; }
        .btn-audio { background-color: #0f172a; color: #eab308; border: 1px solid #eab308; border-radius: 15px; padding: 4px 12px; font-size: 0.9rem; cursor: pointer; margin-bottom: 10px; transition: 0.2s; }
        .btn-audio:hover { background-color: #eab308; color: #0f172a; }
        .btn-cine { background-color: #eab308; color: #0f172a; padding: 12px 30px; border: none; border-radius: 25px; font-weight: bold; font-size: 1.2rem; cursor: pointer; text-decoration: none; display: inline-block; transition: 0.3s; box-shadow: 0 5px 15px rgba(0,0,0,0.3); }
        .btn-cine:hover { background-color: #ca8a04; transform: scale(1.05); }
    </style>
    <script>
        // Función de JavaScript para leer el texto usando la voz del sistema
        function leerTexto(idTexto) {
            // Cancelar cualquier lectura previa que esté sonando
            window.speechSynthesis.cancel();
            
            let texto = document.getElementById(idTexto).innerText;
            let lectura = new SpeechSynthesisUtterance(texto);
            lectura.lang = 'es-ES'; // Configurar idioma español
            lectura.rate = 1.0;     // Velocidad normal de lectura
            
            window.speechSynthesis.speak(lectura);
        }
    </script>
</head>
<body>

    <div class="container text-center">
        <h1 class="my-4">💡 La Gran Escuela de Cine 🎞️</h1>
        <p class="text-white-50 mb-5" style="font-size: 1.2rem;">¡Presiona el botón de audio para escuchar la lección en voz alta!</p>
        
        <div class="row g-4 text-start">
            
            <div class="col-12 col-md-6">
                <div class="box-info">
                    <button class="btn-audio" onclick="leerTexto('txt1')">🔊 Escuchar Lección</button>
                    <div id="txt1">
                        <h3>1. ¿Qué hace un Director de Cine? 🎬</h3>
                        <p>El director es el capitán del barco. Es la persona encargada de guiar a los actores en el set, decidir en qué lugar se colocan las cámaras de filmación y asegurarse de que la historia se transmita con la emoción correcta.</p>
                    </div>
                </div>
            </div>

            <div class="col-12 col-md-6">
                <div class="box-info" style="border-left-color: #0284c7;">
                    <button class="btn-audio" onclick="leerTexto('txt2')">🔊 Escuchar Lección</button>
                    <div id="txt2">
                        <h3 style="color: #eab308;">2. El Guion Gráfico (Storyboard) 📝</h3>
                        <p>Antes de encender las cámaras, los artistas dibujan la película entera en pequeños cuadros de papel, como si fuera un cómic gigante. De esta manera, todo el equipo técnico sabe exactamente qué escena van a filmar al día siguiente.</p>
                    </div>
                </div>
            </div>

            <div class="col-12 col-md-6">
                <div class="box-info" style="border-left-color: #7c3aed;">
                    <button class="btn-audio" onclick="leerTexto('txt3')">🔊 Escuchar Lección</button>
                    <div id="txt3">
                        <h3 style="color: #a78bfa;">3. La Magia del Sonido (Efectos Foley) 🔊</h3>
                        <p>¿Sabías que muchos sonidos no se graban en el set? Los artistas de sonido usan objetos raros en estudios cerrados: por ejemplo, arrugan hojas secas para simular pasos en el bosque o golpean cáscaras de coco para imitar el galope de caballos.</p>
                    </div>
                </div>
            </div>

            <div class="col-12 col-md-6">
                <div class="box-info" style="border-left-color: #f43f5e;">
                    <button class="btn-audio" onclick="leerTexto('txt4')">🔊 Escuchar Lección</button>
                    <div id="txt4">
                        <h3 style="color: #f43f5e;">4. El Secreto de la Pantalla Verde (Croma) 🟢</h3>
                        <p>Para hacer volar a superhéroes o viajar a planetas lejanos, los actores graban frente a una pared verde brillante. Luego, por computadora, los ingenieros borran ese color verde y colocan fondos en 3D llenos de acción y efectos especiales.</p>
                    </div>
                </div>
            </div>

        </div>

        <div class="my-5">
            <a href="menu.jsp" class="btn-cine">🍿 Volver al Menú Principal</a>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>