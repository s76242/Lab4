<%-- 
    Document   : forward
    Created on : 21 Apr 2026, 3:50:28 pm
    Author     : haniz
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Forward Page</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>
<div class="container">
<div class="card">

<h1 class="form-title">Forward Example</h1>

<jsp:forward page="forwardInfo.jsp">
    <jsp:param name="name" value="Nour Hanis Nabilah Binti Muhammad Nazri" />
    <jsp:param name="email" value="haniznabilah@gmail.com" />
    <jsp:param name="nationality" value="Malaysia" />
    <jsp:param name="background" value="Student" />
</jsp:forward>

</div>
</div>
</body>
</html>