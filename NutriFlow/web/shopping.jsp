<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
    <head>
        <title>NutriOverflow - Gym & Health</title>
        <jsp:include page="includes/header.jsp" />
    </head>
    <body>
        <jsp:include page="includes/navbar.jsp" />

        <!-- Banner -->
        <div class="bg-dark text-white text-center py-5 mb-4" style="background: linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.7)), url('https://images.unsplash.com/photo-1534438327276-14e5300c3a48?q=80&w=1470') center/cover;">
            <div class="container py-5">
                <h1 class="display-4 fw-bold text-brand">NÂNG TẦM THỂ CHẤT</h1>
                <p class="lead">Thực phẩm bổ sung chính hãng dành cho Gymer & Người ăn kiêng Healthy.</p>
            </div>
        </div>

        <div class="container pb-5">
            <h2 class="text-center mb-4 fw-bold">Tất Cả Sản Phẩm</h2>

            <c:if test="${not empty requestScope.MESSAGE}">
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    <i class="fas fa-check-circle"></i> ${requestScope.MESSAGE}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <div class="row g-4">
                <c:choose>
                    <c:when test="${not empty requestScope.LIST_PRODUCT}">
                        <c:forEach var="p" items="${requestScope.LIST_PRODUCT}">

                            <div class="col-6 col-md-4 col-lg-3">

                                <a href="MainController?action=Detail&id=${p.id}" class="text-decoration-none text-dark">
                                    <div class="card h-100 card-product border-0 shadow-sm rounded-4" style="transition: all 0.3s ease;">

                                        <div class="bg-light text-center p-3 rounded-top-4" style="height: 200px; display: flex; align-items: center; justify-content: center; overflow: hidden;">
                                            <i class="fas fa-prescription-bottle-alt fa-4x text-secondary"></i>
                                        </div>

                                        <div class="card-body d-flex flex-column text-center">
                                            <h6 class="card-title fw-bold text-truncate" title="${p.name}">${p.name}</h6>
                                            <h5 class="text-success fw-bold mt-auto mb-0">
                                                ${String.format("%,.0f", p.price)} VNĐ
                                            </h5>
                                        </div>

                                    </div>
                                </a>

                            </div>

                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div class="col-12 text-center text-muted"><h3>Hiện chưa có sản phẩm nào.</h3></div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <style>
            .card-product:hover {
                transform: translateY(-8px);
                box-shadow: 0 15px 25px rgba(0,0,0,0.15) !important;
            }
        </style>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>