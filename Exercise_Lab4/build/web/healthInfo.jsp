<%-- 
    Document   : healthInfo
    Created on : 21 Apr 2026, 4:12:37 pm
    Author     : haniz
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Health Info</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>

<h1>Health Information</h1>

<div class="result-box">
<table>
    <tr>
        <th>No</th>
        <th>Category</th>
    </tr>

    <tr>
        <td>1</td>
        <td>Underweight (&lt; 18.5)</td>
    </tr>

    <tr>
        <td>2</td>
        <td>Normal (18.5 - 25)</td>
    </tr>

    <tr>
        <td>3</td>
        <td>Overweight (&gt; 25)</td>
    </tr>

</table>
</div>
<button class="btn-back" onclick="history.back()">Back</button>

</body>
</html>