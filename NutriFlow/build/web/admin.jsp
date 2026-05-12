<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Admin CPanel - NutriOverflow</title>
        <jsp:include page="includes/header.jsp" />
    </head>
    <body class="bg-light">
        <nav class="navbar navbar-expand-lg navbar-dark mb-4 shadow-sm" style="background-color: #8b0000;">
            <div class="container-fluid px-4">
                <span class="navbar-brand mb-0 h1"><i class="fas fa-user-shield me-2"></i>NutriOverflow CPanel</span>
                <div class="d-flex align-items-center">
                    <span class="text-white me-3">Xin chào, <strong>${sessionScope.LOGIN_USER.fullName}</strong></span>
                    <a href="MainController?action=Logout" class="btn btn-outline-light btn-sm"><i class="fas fa-sign-out-alt"></i> Đăng xuất</a>
                </div>
            </div>
        </nav>

        <div class="container-fluid px-4 pb-5">
            <h3 class="mb-4 fw-bold">Quản lý Người dùng</h3>
            
            <div class="row mb-4">
                <div class="col-md-6">
                    <form action="MainController" method="POST" class="d-flex shadow-sm rounded">
                        <input type="text" name="search" class="form-control me-2 border-0" value="${param.search}" placeholder="Tìm kiếm người dùng theo tên...">
                        <button class="btn btn-dark px-4" type="submit" name="action" value="Search"><i class="fas fa-search"></i> Tìm</button>
                    </form>
                </div>
                <div class="col-md-6 text-end">
                    <a href="createUser.jsp?search=${param.search}" class="btn btn-success shadow-sm"><i class="fas fa-user-plus"></i> Tạo Tài Khoản Mới</a>
                </div>
            </div>

            <c:if test="${not empty requestScope.ERROR}">
                <div class="alert alert-danger alert-dismissible fade show shadow-sm">
                    <i class="fas fa-exclamation-triangle"></i> ${requestScope.ERROR}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <div class="card border-0 shadow-sm rounded-4 p-4">
                <c:choose>
                    <c:when test="${not empty requestScope.LIST_USER}">
                        <div class="table-responsive">
                            <table class="table table-hover align-middle mb-0">
                                <thead class="table-dark">
                                    <tr>
                                        <th>STT</th>
                                        <th>Tên đăng nhập (ID)</th>
                                        <th>Họ và Tên</th>
                                        <th>Phân Quyền</th>
                                        <th class="text-center">Thao tác</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="user" items="${requestScope.LIST_USER}" varStatus="counter">
                                        <form action="MainController" method="POST">
                                            <tr>
                                                <td>${counter.count}</td>
                                                <td>
                                                    <input type="text" name="userID" class="form-control-plaintext fw-bold text-primary" value="${user.userID}" readonly>
                                                </td>
                                                <td>
                                                    <input type="text" name="fullName" class="form-control border-secondary" value="${user.fullName}" required>
                                                </td>
                                                <td>
                                                    <select name="roleID" class="form-select border-secondary">
                                                        <option value="AD" ${user.roleID eq 'AD' ? 'selected' : ''}>Admin (Quản trị)</option>
                                                        <option value="US" ${user.roleID eq 'US' ? 'selected' : ''}>Customer (Khách hàng)</option>
                                                    </select>
                                                </td>
                                                <td class="text-center">
                                                    <input type="hidden" name="search" value="${param.search}"/>
                                                    <button type="submit" name="action" value="Update" class="btn btn-sm btn-primary shadow-sm"><i class="fas fa-save"></i> Cập nhật</button>
                                                    
                                                    <c:url var="deleteLink" value="MainController">
                                                        <c:param name="action" value="Delete" />
                                                        <c:param name="userID" value="${user.userID}" />
                                                        <c:param name="search" value="${param.search}" />
                                                    </c:url>
                                                    <a href="${deleteLink}" class="btn btn-sm btn-danger shadow-sm" onclick="return confirm('Bạn có chắc chắn muốn xóa tài khoản [${user.userID}] này?')"><i class="fas fa-trash"></i> Xóa</a>
                                                </td>
                                            </tr>
                                        </form>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="text-center py-4">
                            <i class="fas fa-users-slash fa-3x text-muted mb-3"></i>
                            <h5 class="text-muted">${requestScope.EMPTY_MESSAGE != null ? requestScope.EMPTY_MESSAGE : "Vui lòng nhập tên và bấm Tìm để hiển thị danh sách người dùng."}</h5>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>