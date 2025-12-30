<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Thêm mới sản phẩm</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        .required-mark {
            color: red;
        }
    </style>
</head>
<body class="bg-light">

<div class="container mt-4">
    <div class="card">
        <div class="card-header bg-white d-flex justify-content-between align-items-center py-3">
            <h5 class="mb-0 fw-bold"><i class="fas fa-plus-circle me-1"></i> Thêm mới sản phẩm</h5>
            <a href="products" class="btn btn-dark btn-sm">Quay về trang chủ <i class="fas fa-globe"></i></a>
        </div>
        <div class="card-body">
            <p class="mb-4">Các thuộc tính có dấu <span class="required-mark">*</span> là bắt buộc!</p>
            
            <form action="products" method="post" id="addProductForm">
                <div class="mb-3">
                    <label class="form-label fw-bold small">Tên Sản Phẩm <span class="required-mark">*</span></label>
                    <input type="text" name="name" class="form-control ${not empty errorName ? 'is-invalid' : ''}" 
                           placeholder="Nhập tên sản phẩm" value="${name}">
                    <c:if test="${not empty errorName}">
                        <div class="invalid-feedback">${errorName}</div>
                    </c:if>
                </div>

                <div class="mb-3">
                    <label class="form-label fw-bold small">Giá bắt đầu <span class="required-mark">*</span></label>
                    <input type="number" name="price" step="0.01" class="form-control ${not empty errorPrice ? 'is-invalid' : ''}" 
                           placeholder="Nhập giá bắt đầu" value="${price}">
                    <c:if test="${not empty errorPrice}">
                        <div class="invalid-feedback">${errorPrice}</div>
                    </c:if>
                </div>

                <div class="mb-3">
                    <label class="form-label fw-bold small">Loại sản phẩm <span class="required-mark">*</span></label>
                    <select name="type" class="form-select ${not empty errorType ? 'is-invalid' : ''}">
                        <option value="" disabled ${empty typeId ? 'selected' : ''}>--Chọn loại sản phẩm</option>
                        <c:forEach var="type" items="${productTypes}">
                            <option value="${type.id}" ${typeId == type.id ? 'selected' : ''}>${type.name}</option>
                        </c:forEach>
                    </select>
                    <c:if test="${not empty errorType}">
                        <div class="invalid-feedback">${errorType}</div>
                    </c:if>
                </div>

                <button type="submit" class="btn btn-primary"><i class="fas fa-plus-circle me-1"></i> Thêm sản phẩm</button>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Focus logic
    document.addEventListener("DOMContentLoaded", function() {
        var invalidInput = document.querySelector('.is-invalid');
        if (invalidInput) {
            invalidInput.focus();
        }
    });
</script>
</body>
</html>
