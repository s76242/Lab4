<%-- 
    Document   : subjectInfo
    Created on : 21 Apr 2026, 3:32:49 pm
    Author     : haniz
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<link rel="stylesheet" href="style.css">
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Subject Information</title>
</head>
<body>
<h1>Subject Information</h1>
</body>
</html>

<p>Code: <%= request.getParameter("code") %></p>
<p>Subject: <%= request.getParameter("subject") %></p>
<p>Credit: <%= request.getParameter("credit") %></p>

