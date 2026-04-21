<%-- 
    Document   : jspParameter
    Created on : 21 Apr 2026, 3:29:43 pm
    Author     : haniz
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Using JSP Standard Action</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>
<div class="container">
<div class="card">

<h1 class="form-title">Using jsp:include and jsp:param</h1>

<%
String sCode = "CSE3023";
String sSubject = "Web-based Application Development";
String sCredit = "3(2+1)";
%>

<div class="result-box">
    <jsp:include page="subjectInfo.jsp" flush="true">
        <jsp:param name="code" value="<%= sCode %>" />
        <jsp:param name="subject" value="<%= sSubject %>" />
        <jsp:param name="credit" value="<%= sCredit %>" />
    </jsp:include>
</div>

</div>
</div>
</body>
</html>