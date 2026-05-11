<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>Космический квест</title>
  <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@400;700&family=Exo+2:wght@300;400;500&display=swap" rel="stylesheet">
  <style>
    * { box-sizing: border-box; margin: 0; padding: 0; }

    body {
      background: #0a0a12;
      color: #e8e8f0;
      font-family: 'Exo 2', sans-serif;
      min-height: 100vh;
      display: flex;
      justify-content: center;
      align-items: flex-start;
      padding: 2rem 1rem;
    }

    .container {
      width: 100%;
      max-width: 680px;
    }

    h1 {
      font-family: 'Orbitron', monospace;
      font-size: 22px;
      font-weight: 700;
      letter-spacing: 3px;
      color: #7ecfff;
      text-align: center;
      text-transform: uppercase;
      margin-bottom: 1rem;
    }

    .player-info {
      display: flex;
      justify-content: center;
      gap: 2rem;
      font-size: 13px;
      color: #7a7a9a;
      margin-bottom: 1rem;
    }
    .player-info span { color: #a0c8ff; }

    hr {
      height: 1px;
      border: none;
      background: linear-gradient(to right, transparent, #2a3a5a, #7ecfff44, #2a3a5a, transparent);
      margin: 1.2rem 0;
    }

    h2 {
      font-size: 18px;
      font-weight: 500;
      text-align: center;
      color: #d0e8ff;
      margin: 1.5rem 0;
      line-height: 1.6;
      padding: 1rem 1.5rem;
      border: 1px solid #1a2a4a;
      border-radius: 8px;
      background: rgba(30, 50, 90, 0.3);
    }

    form { display: flex; flex-direction: column; gap: 12px; }

    form p {
      display: flex;
      align-items: center;
      gap: 12px;
      padding: 14px 18px;
      border: 1px solid #1e3055;
      border-radius: 8px;
      background: rgba(20, 35, 65, 0.5);
      color: #c0d8f0;
      font-size: 15px;
      cursor: pointer;
      transition: border-color 0.2s, background 0.2s;
    }
    form p:hover { border-color: #4a90cc; background: rgba(40, 70, 110, 0.5); }

    input[type="radio"] { accent-color: #7ecfff; width: 18px; height: 18px; flex-shrink: 0; }

    button[type="submit"] {
      margin-top: 1rem;
      padding: 14px;
      background: transparent;
      border: 1px solid #3a6aaa;
      border-radius: 8px;
      color: #7ecfff;
      font-family: 'Orbitron', monospace;
      font-size: 13px;
      letter-spacing: 2px;
      cursor: pointer;
      transition: background 0.2s, border-color 0.2s;
      width: 100%;
    }
    button[type="submit"]:hover { background: rgba(70, 120, 200, 0.2); border-color: #7ecfff; }

    .end-links { text-align: center; margin-top: 1.5rem; }
    .end-links a {
      display: inline-block;
      margin: 0 8px;
      padding: 10px 20px;
      border: 1px solid #2a4a7a;
      border-radius: 8px;
      color: #7ecfff;
      text-decoration: none;
      font-size: 14px;
      transition: background 0.2s;
    }
    .end-links a:hover { background: rgba(70, 120, 200, 0.2); }

    .debug {
      margin-top: 1.5rem;
      font-size: 11px;
      color: #3a4a6a;
      text-align: center;
      font-family: monospace;
      letter-spacing: 1px;
    }
  </style>
</head>
<body>
<div class="container">

  <h1>★ Космический квест ★</h1>

  <div class="player-info">
    <div>Игрок: <span>${sessionScope.playerName}</span></div>
    <div>Сыграно игр: <span>${sessionScope.gamesPlayed != null ? sessionScope.gamesPlayed : 0}</span></div>
  </div>

  <hr>

  <h2>${step.text}</h2>

  <c:choose>
    <c:when test="${not empty step.option1}">
      <form action="game" method="post">
        <input type="hidden" name="currentStep" value="${step.id}">
        <p>
          <input type="radio" name="answer" value="1" required>
          ${step.option1}
        </p>
        <p>
          <input type="radio" name="answer" value="2" required>
          ${step.option2}
        </p>
        <button type="submit">ПОДТВЕРДИТЬ ВЫБОР →</button>
      </form>
    </c:when>
    <c:otherwise>
      <div class="end-links">
        <a href="game?step=start">Играть снова</a>
        <a href="start">Начать сначала</a>
      </div>
    </c:otherwise>
  </c:choose>

  <hr>

  <div class="debug">
    SESSION: ${pageContext.session.id} &nbsp;|&nbsp; ШАГ: ${step.id}
  </div>

</div>
</body>
</html>