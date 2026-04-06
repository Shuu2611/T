<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Invoice Details - ${idhd}</title>
<link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
<div class="container">

<div class="invoice-wrapper">
    <div class="nav-links" style="border:none; background:transparent; padding:0; margin-bottom: 20px;">
        <a href="hoadon">&larr; Back to Invoice List</a>
    </div>

    <c:if test="${not empty message}">
        <p style="color: blue;"><strong>Notification:</strong> ${message}</p>
    </c:if>

    <div class="invoice-header">
        <div class="invoice-title">
            <h1>INVOICE</h1>
            <h3>#${idhd}</h3>
        </div>
        <div class="invoice-details">
            <div><strong>Date:</strong>
                <c:choose>
                    <c:when test="${not empty currentHd.tdeString}">${currentHd.tdeString}</c:when>
                    <c:otherwise>(System Generated)</c:otherwise>
                </c:choose>
            </div>
            <div><strong>Employee:</strong> ${not empty currentHd.nvien ? currentHd.nvien : 'N/A'}</div>
        </div>
    </div>

    <div class="invoice-bill-to">
        <h4>Billed To</h4>
        <div style="margin-bottom: 4px;"><strong>Customer ID:</strong> ${not empty currentHd.khachHang ? currentHd.khachHang : 'N/A'}</div>
        <c:if test="${not empty customerName}">
            <div><strong>Name:</strong> ${customerName}</div>
        </c:if>
        <c:if test="${not empty vipDiscount}">
            <div style="color: green; margin-top: 4px;">
                <strong>&#11088; VIP Customer</strong> &mdash; Discount: ${vipDiscount}%
            </div>
        </c:if>
    </div>

<table border="1">
    <tr>
        <th>Product ID</th>
        <th>Product Name</th>
        <th>Manufacturer</th>
        <th>Quantity</th>
        <th>Unit Price (đ)</th>
        <th>Subtotal (đ)</th>
        <th>Action</th>
    </tr>
    <c:forEach var="ct" items="${chiTietList}">
        <tr>
            <td>${ct.mso}</td>
            <td>${ct.ten}</td>
            <td>${ct.nsxuat}</td>
            <td>${ct.sluong}</td>
            <td><fmt:formatNumber value="${ct.dgia}" type="number" maxFractionDigits="0"/></td>
            <td><fmt:formatNumber value="${ct.sluong * ct.dgia}" type="number" maxFractionDigits="0"/></td>
            <td>
                <button type="button" class="action-btn" onclick="editItem('${ct.mso}', '${ct.sluong}', '${ct.dgia}')">Edit</button> |
                <a href="hoadon?op=removeitem&idhd=${idhd}&idhh=${ct.mso}" style="color:var(--danger-color); text-decoration:underline;">Remove</a>
            </td>
        </tr>
    </c:forEach>
</table>

    <div class="invoice-summary">
        <div class="invoice-summary-row">
            <span>Subtotal:</span>
            <span><fmt:formatNumber value="${tong}" type="number" maxFractionDigits="0"/> đ</span>
        </div>
        <c:choose>
            <c:when test="${not empty vipDiscount}">
                <div class="invoice-summary-row" style="color: green;">
                    <span>VIP Discount (${vipDiscount}%):</span>
                    <span>- <fmt:formatNumber value="${tong * vipDiscount / 100}" type="number" maxFractionDigits="0"/> đ</span>
                </div>
                <div class="invoice-summary-row total">
                    <span>Total After Discount:</span>
                    <span><fmt:formatNumber value="${tongSauGiam}" type="number" maxFractionDigits="0"/> đ</span>
                </div>
            </c:when>
            <c:otherwise>
                <div class="invoice-summary-row total">
                    <span>Total:</span>
                    <span><fmt:formatNumber value="${tong}" type="number" maxFractionDigits="0"/> đ</span>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<br>

<h3>Add / Update Product in Invoice</h3>
<form action="hoadon" method="get">
    <input type="hidden" name="idhd" value="${idhd}">
    <div class="form-row">
        <label>Product:</label>
        <select name="idhh" required onchange="fillPrice(this)">
            <option value="">-- Choose Product --</option>
            <c:forEach var="hh" items="${dsHangHoa}">
                <option value="${hh.mso}" data-gia="${hh.gia}">
                    ${hh.ten} (${hh.mso}) [Stock: ${hh.soLuongTonKho}] - <fmt:formatNumber value="${hh.gia}" type="number" maxFractionDigits="0"/>đ
                </option>
            </c:forEach>
        </select>
    </div>
    <div class="form-row">
        <label>Quantity:</label> <input type="number" name="sl" min="1" required>
    </div>
    <div class="form-row">
        <label>Unit Price (đ):</label> <input type="number" step="1" name="gia" required>
    </div>
    <div class="btn-group">
        <button type="submit" name="op" value="additem">Add</button>
        <button type="submit" name="op" value="updateitem">Update</button>
    </div>
</form>

</div>

<script>
function fillPrice(select) {
    let gia = select.options[select.selectedIndex].getAttribute('data-gia');
    if (gia) document.querySelector('input[name="gia"]').value = gia;
}

function editItem(idhh, sl, gia) {
    let selectEl = document.querySelector('select[name="idhh"]');
    if (selectEl) selectEl.value = idhh;
    document.querySelector('input[name="sl"]').value = sl;
    document.querySelector('input[name="gia"]').value = gia;
    window.scrollTo({ top: document.body.scrollHeight, behavior: 'smooth' });
}
</script>
</body>
</html>
