<%-- 
    Document   : resultBMI
    Created on : 21 Apr 2026, 4:12:25 pm
    Author     : haniz
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>BMI Result</title>
<link rel="stylesheet" href="style.css">
</head>

<body>

<%@ include file="header.jsp" %>

<div class="result-box">

<div class="result-group-flex">
<label>BMI</label>
<p><%= String.format("%.2f", Double.parseDouble(request.getParameter("bmi"))) %></p>
</div>

<div class="result-group-flex">
<label>Category</label>
<p><%= request.getParameter("category") %></p>
</div>

</div>

<button class="btn-back" onclick="history.back()">Back</button>

<%@ include file="footer.jsp" %>

</body>
</html>