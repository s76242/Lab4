<%-- 
    Document   : processInsuranceQuo
    Created on : 21 Apr 2026, 3:57:15 pm
    Author     : haniz
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
String icno = request.getParameter("icno");
String name = request.getParameter("name");
String coverage = request.getParameter("coverage");
String ncdStr = request.getParameter("ncd");

double price = 0;
double ncd = 0;

try {
    price = Double.parseDouble(request.getParameter("price"));
    ncd = Double.parseDouble(ncdStr);
} catch (Exception e) {
    price = 0;
    ncd = 0;
}

double rate = 0;
String coverageDisplay = "";

if ("comprehensive".equals(coverage)) {
    rate = 0.05;
    coverageDisplay = "Comprehensive";
} else {
    rate = 0.03;
    coverageDisplay = "Third Party";
}

double insurance = price * rate;
double discount = insurance * ncd;
double afterNCD = insurance - discount;
double sst = afterNCD * 0.08;
double finalAmount = afterNCD + sst;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insurance Result</title>
<link rel="stylesheet" href="style.css">
</head>

<body>
<div class="container">
<div class="card">

<h1 class="form-title">Insurance Quotation Result</h1>

<div class="result-box">

<!-- 🔹 USER INFO -->
<div class="result-group">
<label>IC No:</label>
<p><%= icno %></p>
</div>

<div class="result-group">
<label>Name:</label>
<p><%= name %></p>
</div>

<div class="result-group">
<label>Market Price (RM):</label>
<p><%= String.format("%.2f", price) %></p>
</div>

<div class="result-group">
<label>Coverage Type:</label>
<p><%= coverageDisplay %></p>
</div>

<div class="result-group">
<label>NCD:</label>
<p><%= (ncd * 100) %>%</p>
</div>

<hr>

<!-- 🔹 CALCULATION -->
<div class="result-group">
<label>Base Insurance:</label>
<p>RM <%= String.format("%.2f", insurance) %></p>
</div>

<div class="result-group">
<label>NCD Discount:</label>
<p>RM <%= String.format("%.2f", discount) %></p>
</div>

<div class="result-group">
<label>After NCD:</label>
<p>RM <%= String.format("%.2f", afterNCD) %></p>
</div>

<div class="result-group">
<label>SST (8%):</label>
<p>RM <%= String.format("%.2f", sst) %></p>
</div>

<div class="result-group">
<label><strong>Final Insurance Amount:</strong></label>
<p><strong>RM <%= String.format("%.2f", finalAmount) %></strong></p>
</div>

</div>

<button class="btn-back" onclick="history.back()">Back</button>

</div>
</div>
</body>
</html>