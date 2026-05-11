<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
  <title>Космический квест — начало</title>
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
      align-items: center;
      padding: 2rem 1rem;
    }

    .container {
      width: 100%;
      max-width: 620px;
    }

    h1 {
      font-family: 'Orbitron', monospace;
      font-size: 22px;
      font-weight: 700;
      letter-spacing: 3px;
      color: #7ecfff;
      text-align: center;
      text-transform: uppercase;
      margin-bottom: 1.5rem;
    }

    hr {
      height: 1px;
      border: none;
      background: linear-gradient(to right, transparent, #2a3a5a, #7ecfff44, #2a3a5a, transparent);
      margin: 1.2rem 0;
    }

    .prolog {
      padding: 1.2rem 1.5rem;
      border: 1px solid #1a2a4a;
      border-radius: 8px;
      background: rgba(30, 50, 90, 0.3);
      color: #a0b8d0;
      font-size: 15px;
      line-height: 1.8;
      margin-bottom: 1.5rem;
    }

    .prolog-label {
      font-family: 'Orbitron', monospace;
      font-size: 11px;
      letter-spacing: 2px;
      color: #4a7aaa;
      text-transform: uppercase;
      margin-bottom: 0.8rem;
    }

    label {
      display: block;
      font-size: 12px;
      letter-spacing: 1px;
      color: #7a7a9a;
      text-transform: uppercase;
      margin-bottom: 0.5rem;
    }

    input[type="text"] {
      width: 100%;
      padding: 14px 18px;
      background: rgba(20, 35, 65, 0.7);
      border: 1px solid #1e3055;
      border-radius: 8px;
      color: #d0e8ff;
      font-family: 'Exo 2', sans-serif;
      font-size: 16px;
      outline: none;
      transition: border-color 0.2s;
    }
    input[type="text"]:focus { border-color: #7ecfff; }
    input[type="text"]::placeholder { color: #3a4a6a; }

    button[type="submit"] {
      display: block;
      width: 100%;
      padding: 14px;
      margin-top: 1rem;
      background: transparent;
      border: 1px solid #3a6aaa;
      border-radius: 8px;
      color: #7ecfff;
      font-family: 'Orbitron', monospace;
      font-size: 13px;
      letter-spacing: 2px;
      cursor: pointer;
      transition: background 0.2s, border-color 0.2s;
    }
    button[type="submit"]:hover { background: rgba(70, 120, 200, 0.2); border-color: #7ecfff; }
  </style>
</head>
<body>
<div class="container">

  <h1>★ Космический квест ★</h1>

  <div class="prolog">
    <div class="prolog-label">// Пролог</div>
    Текст предистории...
  </div>

  <hr>

  <form action="start" method="post">
    <label for="playerName">// Представьтесь, командир</label>
    <input type="text" id="playerName" name="playerName"
           placeholder="Введите ваше имя" required
           value="${sessionScope.playerName != null ? sessionScope.playerName : ''}">
    <button type="submit">НАЧАТЬ ПРИКЛЮЧЕНИЕ →</button>
  </form>

</div>
</body>
</html>