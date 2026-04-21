<%-- 
    Document   : processCurrency
    Created on : 21 Apr 2026, 2:42:41 pm
    Author     : haniz
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%!
final double USD = 0.25;
final double EURO = 0.21;
final double JPY = 40;
final double SGD = 0.32;

double calculateRate(String type, int amount){
    if(type.equals("1")) return amount * USD;
    else if(type.equals("2")) return amount * EURO;
    else if(type.equals("3")) return amount * JPY;
    else return amount * SGD;
}
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Conversion Result</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>
<div class="container">
<div class="card">

<h1 class="form-title">Conversion Result</h1>

<%
String type = request.getParameter("currencyType");
int amount = Integer.parseInt(request.getParameter("amount"));

double result = calculateRate(type, amount);

String name = "";
if(type.equals("1")) name = "USD";
else if(type.equals("2")) name = "EURO";
else if(type.equals("3")) name = "JPY";
else name = "SGD";
%>

<div class="result-box">

<div class="result-group-flex">
    <label>Amount (RM)</label>
    <p><%= amount %></p>
</div>

<div class="result-group-flex">
    <label>Converted Currency</label>
    <p><%= name %></p>
</div>

<div class="result-group-flex">
    <label>Result</label>
    <p><%= String.format("%.2f", result) %></p>
</div>
<button class="btn-back" onclick="history.back()">Back to Converter</button>
</div>

</div>
</div>
</body>
</html>