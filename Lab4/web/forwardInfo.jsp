<%-- 
    Document   : forwardInfo
    Created on : 21 Apr 2026, 3:52:28 pm
    Author     : haniz
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
String name = request.getParameter("name");
String email = request.getParameter("email");
String nationality = request.getParameter("nationality");
String background = request.getParameter("background");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Forward Result</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>
<div class="container">
<div class="card">

<h1 class="form-title">User Information</h1>

<div class="result-box">

<div class="result-group-flex">
<label>Name</label>
<p><%= name %></p>
</div>

<div class="result-group-flex">
<label>Email</label>
<p><%= email %></p>
</div>

<div class="result-group-flex">
<label>Nationality</label>
<p><%= nationality %></p>
</div>

<div class="result-group-flex">
<label>Background</label>
<p><%= background %></p>
</div>

</div>

<button class="btn-back" onclick="history.back()">Back</button>

</div>
</div>
</body>
</html>