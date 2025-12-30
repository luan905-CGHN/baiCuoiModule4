<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý sản phẩm</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        .table-header {
            background-color: #3b82f6;
            color: white;
        }
        .btn-action {
            text-decoration: none;
            color: #3b82f6;
        }
    </style>
</head>
<body class="bg-light">

<div class="container mt-4">
    <div class="card">
        <div class="card-header bg-white d-flex justify-content-between align-items-center py-3">
            <h5 class="mb-0 fw-bold">Quản lý sản phẩm</h5>
            <div class="d-flex gap-2">
                <button type="button" id="btnDelete" class="btn btn-danger btn-sm d-none" onclick="confirmDelete()">
                    <i class="fas fa-trash me-1"></i> Xoá
                </button>
                <a href="products?action=add" class="btn btn-dark btn-sm"><i class="fas fa-plus-circle me-1"></i> Thêm Sản Phẩm</a>
            </div>
        </div>
        <div class="card-body">
            <!-- Search Form -->
            <div class="mb-4">
                <h6 class="fw-bold"><i class="fas fa-search me-2"></i>Tìm kiếm sản phẩm</h6>
                <form class="row g-3 align-items-end" action="products" method="get">
                    <div class="col-md-3">
                        <label class="form-label text-muted small">Tên sản phẩm</label>
                        <input type="text" name="searchName" class="form-control form-control-sm" 
                               placeholder="Nhập tên sản phẩm" value="${param.searchName}">
                    </div>
                    <div class="col-md-3">
                        <label class="form-label text-muted small">Giá bắt đầu (>=)</label>
                        <input type="number" step="0.01" name="searchPrice" class="form-control form-control-sm" 
                               placeholder="Nhập giá bắt đầu" value="${param.searchPrice}">
                    </div>
                    <div class="col-md-3">
                        <label class="form-label text-muted small">Loại sản phẩm</label>
                        <select name="searchTypeId" class="form-select form-select-sm">
                            <option value="">--Chọn--</option>
                            <c:forEach var="type" items="${productTypes}">
                                <option value="${type.id}" ${param.searchTypeId == type.id ? 'selected' : ''}>${type.name}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-md-3 d-flex gap-2">
                        <a href="products" class="btn btn-light btn-sm border" title="Xóa tìm kiếm"><i class="fas fa-sync-alt"></i></a>
                        <button type="submit" class="btn btn-primary btn-sm px-4"><i class="fas fa-search me-1"></i> Tìm</button>
                    </div>
                </form>
            </div>

            <!-- Table -->
            <form id="deleteForm" action="products" method="post">
                <input type="hidden" name="action" value="delete">
                <div class="table-responsive">
                    <table class="table table-bordered table-hover align-middle">
                        <thead class="table-header">
                            <tr>
                                <th scope="col" class="text-center" style="width: 50px;">STT</th>
                                <th scope="col" class="text-center" style="width: 50px;">
                                    <input type="checkbox" class="form-check-input" id="checkAll">
                                </th>
                                <th scope="col">Tên Sản Phẩm</th>
                                <th scope="col">Giá bắt đầu</th>
                                <th scope="col">Loại sản phẩm</th>
                                <th scope="col" class="text-center">Tình trạng</th>
                                <th scope="col" class="text-center">Hành động</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="p" items="${products}" varStatus="status">
                                <tr>
                                    <td class="text-center">${status.index + 1}</td>
                                    <td class="text-center">
                                        <input type="checkbox" class="form-check-input check-item" name="ids" value="${p.id}" data-name="${p.name}">
                                    </td>
                                    <td>${p.name}</td>
                                    <td><fmt:formatNumber value="${p.price}" type="currency" currencySymbol="" /> VND</td>
                                    <td>${p.productTypeName}</td>
                                    <td class="text-center">
                                        <span class="badge bg-light text-dark border fw-normal">${p.status}</span>
                                    </td>
                                    <td class="text-center">
                                        <a href="#" class="btn-action"><i class="far fa-edit me-1"></i> Sửa</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    document.addEventListener('DOMContentLoaded', function() {
        const checkAll = document.getElementById('checkAll');
        const checkItems = document.querySelectorAll('.check-item');
        const btnDelete = document.getElementById('btnDelete');

        function updateDeleteButton() {
            const checkedCount = document.querySelectorAll('.check-item:checked').length;
            if (checkedCount > 0) {
                btnDelete.classList.remove('d-none');
                btnDelete.innerHTML = '<i class="fas fa-trash me-1"></i> Xoá (' + checkedCount + ')';
            } else {
                btnDelete.classList.add('d-none');
            }
        }

        checkAll.addEventListener('change', function() {
            checkItems.forEach(item => item.checked = checkAll.checked);
            updateDeleteButton();
        });

        checkItems.forEach(item => {
            item.addEventListener('change', function() {
                checkAll.checked = document.querySelectorAll('.check-item:checked').length === checkItems.length;
                updateDeleteButton();
            });
        });
    });

    function confirmDelete() {
        const checkedItems = document.querySelectorAll('.check-item:checked');
        const names = Array.from(checkedItems).map(item => item.getAttribute('data-name')).join(', ');
        
        if (confirm('Bạn xác nhận xoá sản phẩm: ' + names)) {
            document.getElementById('deleteForm').submit();
        }
    }
</script>
</body>
</html>
