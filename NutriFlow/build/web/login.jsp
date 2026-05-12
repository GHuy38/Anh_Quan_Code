<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Đăng nhập Khách Hàng</title>
        <jsp:include page="includes/header.jsp" />
    </head>
    <body class="bg-light d-flex align-items-center" style="height: 100vh;">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-md-5">
                    <div class="card shadow-lg border-0 rounded-4 p-4">
                        <div class="text-center mb-4">
                            <h2 class="fw-bold text-brand"><i class="fas fa-dumbbell"></i> NutriOverflow</h2>
                            <p class="text-muted">Đăng nhập để mua hàng</p>
                        </div>
                        <form action="MainController" method="POST">
                            <div class="mb-3">
                                <label class="form-label fw-bold">Tài khoản (User ID)</label>
                                <input type="text" name="userID" class="form-control" required placeholder="Nhập ID của bạn" value="${param.userID}">                            </div>
                            <div class="mb-4">
                                <label class="form-label fw-bold">Mật khẩu</label>
                                <input type="password" name="password" class="form-control" required placeholder="Nhập mật khẩu">
                            </div>
                            <!-- Thêm thẻ hidden để Controller phân biệt luồng Khách hàng -->
                            <input type="hidden" name="loginType" value="CUSTOMER">

                            <button type="submit" name="action" value="Login" class="btn btn-brand w-100 fw-bold">Đăng Nhập</button>
                        </form>
                        <p class="text-danger mt-3 text-center fw-bold">${requestScope.ERROR_MESSAGE}</p>

                        <div class="text-center mt-3">
                            <a href="MainController?action=GoShopping" class="text-decoration-none text-muted"><i class="fas fa-arrow-left"></i> Quay lại cửa hàng</a>
                        </div>
                        <div class="text-center mt-3">
                            <span class="text-muted">Chưa có tài khoản?</span> 
                            <a href="register.jsp" class="text-decoration-none fw-bold text-brand">Đăng ký tại đây</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </body>
</html>