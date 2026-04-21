<%-- 
    Document   : insuranceQuotation
    Created on : 21 Apr 2026, 3:56:35 pm
    Author     : haniz
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insurance Quotation</title>
<link rel="stylesheet" href="style.css">
</head>

<body>
<div class="container">
<div class="card">

<h1 class="form-title">Insurance Quotation</h1>

<form action="processInsuranceQuo.jsp">

<!-- IC NUMBER -->
<div class="form-group">
<label>IC Number</label>
<input type="text" name="icno" required>
</div>

<!-- NAME -->
<div class="form-group">
<label>Name</label>
<input type="text" name="name" required>
</div>

<!-- CAR PRICE -->
<div class="form-group">
<label>Car Price (RM)</label>
<input type="number" name="price" required>
</div>

<!-- COVERAGE TYPE -->
<div class="form-group">
<label>Coverage Type</label>
<select name="coverage">
    <option value="comprehensive">Comprehensive</option>
    <option value="third">Third Party</option>
</select>
</div>

<!-- NCD -->
<div class="form-group">
<label>NCD (e.g. 0.1 = 10%)</label>
<input type="number" step="0.01" name="ncd" required>
</div>

<!-- BUTTON -->
<div class="button-group">
<input type="submit" class="btn btn-submit" value="Calculate">
<input type="reset" class="btn btn-cancel" value="Reset">
</div>

</form>

</div>
</div>
</body>
</html>