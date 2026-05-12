<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Đăng ký Tài khoản - NutriOverflow</title>
        <jsp:include page="includes/header.jsp" />
    </head>
    <body class="bg-light d-flex align-items-center" style="height: 100vh;">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-md-5">
                    <div class="card shadow-lg border-0 rounded-4 p-4">
                        <div class="text-center mb-4">
                            <h2 class="fw-bold text-brand"><i class="fas fa-user-plus"></i> Đăng Ký</h2>
                            <p class="text-muted">Tạo tài khoản để bắt đầu mua sắm</p>
                        </div>
                        
                        <form action="MainController" method="POST">
                            <div class="mb-3">
                                <label class="form-label fw-bold">Tên đăng nhập (ID)</label>
                                <input type="text" name="userID" class="form-control" required placeholder="Nhập ID (ví dụ: khachhang03)" value="${param.userID}">
                            </div>
                            <div class="mb-3">
                                <label class="form-label fw-bold">Họ và tên</label>
                                <input type="text" name="fullName" class="form-control" required placeholder="Nhập họ tên của bạn" value="${param.fullName}">
                            </div>
                            <div class="mb-3">
                                <label class="form-label fw-bold">Mật khẩu</label>
                                <input type="password" name="password" class="form-control" required placeholder="Tạo mật khẩu">
                            </div>
                            <div class="mb-4">
                                <label class="form-label fw-bold">Xác nhận mật khẩu</label>
                                <input type="password" name="confirm" class="form-control" required placeholder="Nhập lại mật khẩu">
                            </div>
                            
                            <button type="submit" name="action" value="Register" class="btn btn-brand w-100 fw-bold">Đăng Ký Ngay</button>
                        </form>
                        
                        <p class="text-danger mt-3 text-center fw-bold">${requestScope.ERROR_MESSAGE}</p>
                        
                        <div class="text-center mt-3">
                            <span class="text-muted">Đã có tài khoản?</span> 
                            <a href="login.jsp" class="text-decoration-none fw-bold text-brand">Đăng nhập ngay</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </body>
</html>