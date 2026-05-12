<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Chi tiết: ${requestScope.PRODUCT.name}</title>
        <jsp:include page="includes/header.jsp" />
    </head>
    <body class="bg-light">
        <jsp:include page="includes/navbar.jsp" />

        <div class="container mt-5 pb-5">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="MainController?action=GoShopping" class="text-decoration-none text-brand">Cửa hàng</a></li>
                    <li class="breadcrumb-item active" aria-current="page">${requestScope.PRODUCT.name}</li>
                </ol>
            </nav>

            <div class="card shadow-lg border-0 rounded-4 overflow-hidden mt-4">
                <div class="row g-0">
                    <div class="col-md-5 bg-white text-center p-5 d-flex align-items-center justify-content-center border-end">
                        <i class="fas fa-prescription-bottle-alt fa-10x text-secondary"></i>
                        </div>
                    
                    <div class="col-md-7">
                        <div class="card-body p-5">
                            <h2 class="fw-bold mb-3">${requestScope.PRODUCT.name}</h2>
                            <h3 class="text-danger fw-bold mb-4">${String.format("%,.0f", requestScope.PRODUCT.price)} VNĐ</h3>
                            
                            <h5 class="fw-bold mt-4">Mô tả sản phẩm:</h5>
                            <p class="text-muted" style="line-height: 1.8;">
                                ${requestScope.PRODUCT.description}
                            </p>
                            
                            <hr class="my-4">
                            
                            <form action="MainController" method="POST" class="mt-4">
                                <div class="row align-items-center">
                                    <div class="col-auto">
                                        <label class="form-label fw-bold">Số lượng:</label>
                                        <input type="number" name="quantity" class="form-control form-control-lg text-center" value="1" min="1" max="${requestScope.PRODUCT.quantity}" style="width: 100px;">
                                        <small class="text-muted d-block mt-1">Còn ${requestScope.PRODUCT.quantity} sản phẩm</small>
                                    </div>
                                    <div class="col">
                                        <label class="form-label d-block">&nbsp;</label>
                                        <input type="hidden" name="product" value="${requestScope.PRODUCT.id}-${requestScope.PRODUCT.name}-${requestScope.PRODUCT.price}"/>
                                        <button type="submit" name="action" value="Add" class="btn btn-brand btn-lg w-100 fw-bold shadow-sm">
                                            <i class="fas fa-cart-plus me-2"></i> THÊM VÀO GIỎ HÀNG
                                        </button>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>