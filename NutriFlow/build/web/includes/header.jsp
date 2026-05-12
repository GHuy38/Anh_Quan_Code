<%@page contentType="text/html" pageEncoding="UTF-8"%>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;800&display=swap" rel="stylesheet">
<style>
    body { font-family: 'Poppins', sans-serif; background-color: #f4f6f9; }
    
    /* Màu thương hiệu: Xanh Neon đậm chất thể thao */
    .text-brand { color: #00e676 !important; font-weight: 800; text-transform: uppercase; letter-spacing: 1px; }
    
    /* Nút bấm góc cạnh, không bo tròn */
    .btn-brand { 
        background-color: #00e676; 
        color: #111; 
        border: none; 
        font-weight: 700; 
        text-transform: uppercase; 
        border-radius: 0; /* GÓC CẠNH: Không bo tròn */
        transition: all 0.3s ease;
    }
    .btn-brand:hover { background-color: #00c853; color: white; transform: translateY(-2px); box-shadow: 0 4px 10px rgba(0, 230, 118, 0.3); }
    
    .card-product:hover { transform: translateY(-5px); transition: 0.3s ease-in-out; box-shadow: 0 10px 20px rgba(0,0,0,0.1); }

    .navbar-custom {
        background-color: #121212 !important; /* Đen nhám hiện đại */
        border-bottom: 3px solid #00e676; /* Đường viền xanh neon ở đáy */
    }
    
    .nav-link {
        text-transform: uppercase;
        font-weight: 600;
        letter-spacing: 0.5px;
        color: #fff !important;
        position: relative;
        padding-bottom: 5px;
    }
    
    /* Hiệu ứng thanh ngang trượt ra khi hover menu */
    .nav-link::after {
        content: '';
        position: absolute;
        width: 0; height: 2px;
        bottom: 0; left: 0;
        background-color: #00e676;
        transition: width 0.3s ease-in-out;
    }
    .nav-link:hover::after { width: 100%; }

    /* Ô search góc cạnh, phong cách Dark Mode */
    .form-control-sharp {
        border-radius: 0;
        background-color: #222;
        border: 1px solid #444;
        color: #fff !important; /* Đảm bảo chữ bạn GÕ VÀO là màu trắng sáng */
    }
    
    .form-control-sharp::placeholder {
        color: #aaaaaa !important; /* Đổi màu chữ gợi ý thành xám nhạt cho dễ đọc */
        opacity: 1; /* Giúp chữ không bị mờ quá */
    }

    .form-control-sharp:focus {
        background-color: #111;
        border-color: #00e676;
        box-shadow: none;
        color: #fff;
    }
    
    .btn-outline-sharp {
        border-radius: 0;
        border: 1px solid #444;
        color: #fff;
    }
    .btn-outline-sharp:hover {
        background-color: #00e676;
        border-color: #00e676;
        color: #111;
    }

    /* Badge thông báo giỏ hàng hình vuông */
    .badge-sharp {
        border-radius: 0;
        background-color: #ff1744 !important; /* Đỏ rực */
        font-weight: bold;
    }
</style>