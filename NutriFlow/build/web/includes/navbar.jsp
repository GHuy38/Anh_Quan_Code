<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<nav class="navbar navbar-expand-lg navbar-custom sticky-top shadow-sm py-3">
    <div class="container">
        <a class="navbar-brand text-brand" href="MainController?action=GoShopping">
            <i class="fas fa-dumbbell"></i> NUTRIOVERFLOW
        </a>
        
        <button class="navbar-toggler rounded-0 border-secondary" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto ps-4">
                <li class="nav-item">
                    <a class="nav-link active" href="MainController?action=GoShopping">Cửa hàng</a>
                </li>
            </ul>
            
            <div class="d-flex align-items-center">
                <form action="MainController" method="POST" class="d-flex me-4">
                    <input type="hidden" name="action" value="GoShopping">
                    <input class="form-control form-control-sharp me-2" type="search" name="txtSearch" value="${param.txtSearch}" placeholder="Tìm whey, vitamin..." aria-label="Search">
                    <button class="btn btn-outline-sharp" type="submit"><i class="fas fa-search"></i></button>
                </form>
                
                <a href="MainController?action=ViewCart" class="btn btn-outline-sharp position-relative me-4 px-3">
                    <i class="fas fa-shopping-cart"></i> Giỏ hàng
                    <c:if test="${not empty sessionScope.CART and sessionScope.CART.cart.size() > 0}">
                        <span class="position-absolute top-0 start-100 translate-middle badge badge-sharp">
                            ${sessionScope.CART.cart.size()}
                        </span>
                    </c:if>
                </a>

                <c:choose>
                    <c:when test="${not empty sessionScope.LOGIN_USER}">
                        <div class="dropdown">
                            <button class="btn btn-brand dropdown-toggle px-4" type="button" data-bs-toggle="dropdown">
                                <i class="fas fa-user-circle me-1"></i> ${sessionScope.LOGIN_USER.fullName}
                            </button>
                            <ul class="dropdown-menu dropdown-menu-end rounded-0 border-0 shadow-lg mt-2">
                                <li><a class="dropdown-item" href="MainController?action=Logout">ĐĂNG XUẤT</a></li>
                            </ul>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <a href="login.jsp" class="btn btn-brand px-4">ĐĂNG NHẬP</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</nav>