<%-- 
    Document   : bmiCalculator
    Created on : 21 Apr 2026, 4:12:00 pm
    Author     : haniz
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>BMI Calculator</title>
<link rel="stylesheet" href="style.css">
</head>

<body>

<%@ include file="header.jsp" %>

<form action="processBMI.jsp" method="post">

<div class="form-group">
<label>Weight (kg)</label>
<input type="number" step="any" name="weight" required>
</div>

<div class="form-group">
<label>Height (m)</label>
<input type="number" step="any" name="height" required>
</div>

<div class="button-group">
<input type="submit" class="btn btn-submit" value="Calculate">
<input type="reset" class="btn btn-cancel" value="Reset">
</div>

</form>

<%@ include file="footer.jsp" %>

</body>
</html>
