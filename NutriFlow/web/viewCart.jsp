<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Giỏ hàng của bạn</title>
        <jsp:include page="includes/header.jsp" />
    </head>
    <body>
        <jsp:include page="includes/navbar.jsp" />

        <div class="container mt-5 pb-5">
            <h2 class="mb-4 fw-bold"><i class="fas fa-shopping-bag text-brand"></i> Giỏ hàng của bạn</h2>

            <c:if test="${not empty requestScope.ERROR_MESSAGE}">
                <div class="alert alert-danger"><i class="fas fa-exclamation-triangle"></i> ${requestScope.ERROR_MESSAGE}</div>
            </c:if>

            <c:choose>
                <c:when test="${not empty sessionScope.CART and not empty sessionScope.CART.cart}">
                    <div class="card shadow-sm border-0 rounded-4 overflow-hidden">
                        <table class="table table-hover align-middle mb-0">
                            <thead class="table-dark">
                                <tr>
                                    <th>STT</th>
                                    <th>Sản phẩm</th>
                                    <th>Đơn giá</th>
                                    <th>Số lượng</th>
                                    <th>Thành tiền</th>
                                    <th class="text-center">Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:set var="totalMoney" value="0" />
                                <c:forEach var="item" items="${sessionScope.CART.cart.values()}" varStatus="counter">
                                    <c:set var="subTotal" value="${item.price * item.quantity}" />
                                    <c:set var="totalMoney" value="${totalMoney + subTotal}" />
                                    
                                    <tr>
                                        <td>${counter.count}</td>
                                        <td class="fw-bold">${item.name}</td>
                                        <td class="text-muted">${String.format("%,.0f", item.price)} ₫</td>
                                        <form action="MainController" method="POST">
                                            <td style="width: 150px;">
                                                <input type="hidden" name="id" value="${item.id}"/>
                                                <input type="number" name="quantity" class="form-control text-center" value="${item.quantity}" min="1"/>
                                            </td>
                                            <td class="text-brand fw-bold">${String.format("%,.0f", subTotal)} ₫</td>
                                            <td class="text-center">
                                                <button type="submit" name="action" value="Edit" class="btn btn-sm btn-info text-white"><i class="fas fa-sync-alt"></i></button>
                                                <button type="submit" name="action" value="Remove" class="btn btn-sm btn-danger" onclick="return confirm('Bỏ sản phẩm này?')"><i class="fas fa-trash"></i></button>
                                            </td>
                                        </form>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>

                    <div class="row mt-4">
                        <div class="col-md-6 text-md-start">
                            <a href="MainController?action=GoShopping" class="btn btn-outline-secondary"><i class="fas fa-arrow-left"></i> Tiếp tục mua hàng</a>
                        </div>
                        <div class="col-md-6 text-md-end">
                            <h4 class="mb-3">Tổng cộng: <span class="text-danger fw-bold">${String.format("%,.0f", totalMoney)} ₫</span></h4>
                            
                            <form action="MainController" method="POST">
                                <!-- NẾU CHƯA ĐĂNG NHẬP, ĐỔI NÚT THÀNH "ĐĂNG NHẬP ĐỂ THANH TOÁN" -->
                                <c:choose>
                                    <c:when test="${empty sessionScope.LOGIN_USER}">
                                        <a href="login.jsp" class="btn btn-warning btn-lg fw-bold"><i class="fas fa-sign-in-alt"></i> Đăng nhập để Thanh toán</a>
                                    </c:when>
                                    <c:otherwise>
                                        <button type="submit" name="action" value="Checkout" class="btn btn-brand btn-lg fw-bold px-5">
                                            <i class="fas fa-check-circle"></i> Xác nhận Đặt hàng
                                        </button>
                                    </c:otherwise>
                                </c:choose>
                            </form>
                        </div>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="text-center py-5">
                        <i class="fas fa-box-open fa-5x text-muted mb-3"></i>
                        <h4>Giỏ hàng đang trống!</h4>
                        <p class="text-muted">Cơ bắp đang vẫy gọi, hãy nạp thêm dinh dưỡng nhé.</p>
                        <a href="MainController?action=GoShopping" class="btn btn-brand mt-2">Đến Cửa Hàng</a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>