<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.HangHoa" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Product Management</title>
<link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
<div class="container">

<h1>Product Management</h1>

<div class="nav-links">
    <a href="index">Back to Home</a>
</div>

<c:if test="${not empty message}">
    <p style="color: blue;"><strong>Notification:</strong> ${message}</p>
</c:if>

<table border="1">
    <tr>
        <th>Product ID</th>
        <th>Product Name</th>
        <th>Manufacturer</th>
        <th>Stock Quantity</th>
        <th>Price (đ)</th>
        <th>Action</th>
    </tr>
    <c:forEach var="hh" items="${dsHangHoa}">
        <tr>
            <td>${hh.mso}</td>
            <td>${hh.ten}</td>
            <td>${hh.nsxuat}</td>
            <td>${hh.soLuongTonKho}</td>
            <td>${hh.gia}</td>
            <td>
                <button type="button" class="action-btn" onclick="editProduct('${hh.mso}', '${hh.ten}', '${hh.nsxuat}', '${hh.soLuongTonKho}', '${hh.gia}')">Edit</button> |
                <a href="hanghoa?op=delete&mso=${hh.mso}">Delete</a>
            </td>
        </tr>
    </c:forEach>
</table>

<br>

<h3>Add / Update Product</h3>
<form action="hanghoa" method="get">
    <div class="form-row">
        <label>Product ID (for update):</label> <input type="text" name="mso">
    </div>
    <div class="form-row">
        <label>Product Name:</label> <input type="text" name="ten" required>
    </div>
    <div class="form-row">
        <label>Manufacturer:</label> <input type="text" name="nsx" required>
    </div>
    <div class="form-row">
        <label>Stock Quantity:</label> <input type="number" name="sl" required value="0">
    </div>
    <div class="form-row">
        <label>Price (đ):</label> <input type="number" step="0.01" name="gia" required value="0">
    </div>
    <div class="btn-group">
        <button type="submit" name="op" value="add">Add New</button>
        <button type="submit" name="op" value="update">Update</button>
    </div>
</form>

</div>
<script>
function editProduct(mso, ten, nsx, sl, gia) {
    document.querySelector('input[name="mso"]').value = mso;
    document.querySelector('input[name="ten"]').value = ten;
    document.querySelector('input[name="nsx"]').value = nsx;
    document.querySelector('input[name="sl"]').value = sl;
    document.querySelector('input[name="gia"]').value = gia;
    window.scrollTo({ top: document.body.scrollHeight, behavior: 'smooth' });
}
</script>
</body>
</html>
