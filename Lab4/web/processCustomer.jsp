<%-- 
    Document   : processCustomer
    Created on : 21 Apr 2026, 2:21:03 pm
    Author     : haniz
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="style.css">
        <title>JSP Page</title>
    </head>
    <body>
    <div class="container">
    <div class="card">


    <h1>Customer Result</h1>

<%
final double price = 10.0;

String cust_no = request.getParameter("customerCode");
String cust_type = request.getParameter("customerType");

int quantity = 0;

try {
    quantity = Integer.parseInt(request.getParameter("quantity"));
} catch(Exception e){
    quantity = 0;
}

double total = 0;
String message = "";
if (cust_type.equals("1") && quantity > 100) {
message = "You're entitled to 10% discount";
total = quantity * price * 0.9;
} else if (cust_type.equals("2") && quantity > 100) {
message = "You're entitled to 25% discount";
total = quantity * price * 0.75;
} else {
message = "You're not entitled to any discount";
total = quantity * price;
}
// Display customer type
String custTypeDisplay = cust_type.equals("1") ?
"Normal Customer" : "Privilege Customer";
%>

<div class="result">
<p>Customer Code: <%= cust_no %></p>
<p>Customer Type: <%= custTypeDisplay %></p>
<p>Quantity: <%= quantity %></p>
<p>Status: <%= message %></p>
<p>Total: RM <%= total %></p>

    </div>
    </div>
    </div>

</body>
</html>
