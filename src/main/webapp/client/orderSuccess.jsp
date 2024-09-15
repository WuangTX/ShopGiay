<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="java.text.DecimalFormat" %>

<!DOCTYPE html>
<html lang="en">
<head>
	<style>
		/* Class container để bố trí các phần tử */
			.nav-icons {
			    display: flex;
			    justify-content: space-around; /* Cách đều nhau */
			    align-items: center;           /* Căn giữa theo chiều dọc */
			    padding: 10px 0;               /* Tạo khoảng cách trên và dưới */
			}
			
			/* Class cho từng thẻ <a> */
			.nav-icon {
			    text-decoration: none; /* Loại bỏ gạch chân */
			    color: inherit;        /* Giữ màu mặc định */
			    margin: 0 10px;        /* Khoảng cách giữa các icon nếu cần thêm */
			}
			
			.nav-icon i {
			    font-size: 2rem; /* Kích thước icon */
			    color: #81c408;
			}
			.nav-icon i:hover {
			    color: #48810f; 
			}
	</style>
    <meta charset="utf-8">
    <title>Cart</title>
    <meta content="width=device-width, initial-scale=1.0" name="viewport">
    <meta content="" name="keywords">
    <meta content="" name="description">

    <!-- Google Web Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Open+Sans:wght@400;600&family=Raleway:wght@600;800&display=swap" rel="stylesheet">

    <!-- Icon Font Stylesheet -->
    <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.15.4/css/all.css"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Libraries Stylesheet -->
    <link href="${pageContext.request.contextPath}/design/lib/lightbox/css/lightbox.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/design/lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">

    <!-- Customized Bootstrap Stylesheet -->
    <link href="${pageContext.request.contextPath}/design/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/design/css/style.css" rel="stylesheet">
</head>

<body>
    <!-- Navbar Start -->
    <div class="container px-0">
        <nav class="navbar navbar-light bg-white navbar-expand-xl">
            <a href="<%= request.getContextPath() %>/productList" class="navbar-brand"><h1 class="text-primary display-6">SHOP GIÀY FAKE</h1></a>
            <button class="navbar-toggler py-2 px-3" type="button" data-bs-toggle="collapse" data-bs-target="#navbarCollapse">
                <span class="fa fa-bars text-primary"></span>
            </button>
            <div class="collapse navbar-collapse bg-white" id="navbarCollapse">
                <div class="navbar-nav mx-auto">
                    
                </div>
                <div class="d-flex m-3 me-0">
                    <div class="nav-icons d-flex justify-content-around align-items-center">
							    <a href="<%= request.getContextPath() %>/checkorder?action=viewAll" class="nav-icon">
							        <i class="fa-solid fa-truck-fast fa-flip-horizontal fa-2xl"></i>
							    </a>
							    <a href="<%= request.getContextPath() %>/ShowCart" class="nav-icon position-relative">
							        <i class="fa fa-shopping-bag fa-2x"></i>
							        <span class="position-absolute bg-secondary rounded-circle d-flex align-items-center justify-content-center text-dark px-1" style="top: -5px; left: 15px; height: 20px; min-width: 20px;">3</span>
							    </a>
							    <a href="<%= request.getContextPath() %>/profile" class="nav-icon">
							        <i class="fas fa-user fa-2x"></i>
							    </a>
							    <a href="<%= request.getContextPath() %>/logout" class="nav-icon" onclick="confirmLogout(event)">
							        <i class="fa-solid fa-right-from-bracket fa-2xl"></i>
							    </a>
							</div>
                </div>
            </div>
        </nav>
    </div>
    <%
        // Formatter để định dạng giá tiền
        DecimalFormat formatter = new DecimalFormat("#,###.###");

        HttpSession sessionCart = request.getSession();
        List<Map<String, Object>> cart = (List<Map<String, Object>>) sessionCart.getAttribute("cart");
        double subtotal = 0;
    %>

    <!-- Header -->
    <div class="container-fluid page-header py-5" style="background-color: #a4ff00;">
        <h1 class="text-center text-white display-6">Đặt hàng thành công!</h1>
    </div>

    <!-- Footer Start -->
	        <div class="container-fluid bg-dark text-white-50 footer pt-5 mt-5">
	            <div class="container py-5">
	                <div class="pb-4 mb-4" style="border-bottom: 1px solid rgba(226, 175, 24, 0.5) ;">
	                    <div class="row g-4">
	                        <div class="col-lg-3">
	                            <a href="#">
	                                <h1 class="text-primary mb-0">SHOPGIAYFAKE</h1>
	                                <p class="text-secondary mb-0">100% giày fake</p>
	                            </a>
	                        </div>
	                        	
	                        <div style="margin-left: 655px" class="col-lg-3">
	                            <div class="d-flex justify-content-end pt-3">
	                                <a class="btn  btn-outline-secondary me-2 btn-md-square rounded-circle" href=""><i class="fab fa-twitter"></i></a>
	                                <a class="btn btn-outline-secondary me-2 btn-md-square rounded-circle" href=""><i class="fab fa-facebook-f"></i></a>
	                                <a class="btn btn-outline-secondary me-2 btn-md-square rounded-circle" href=""><i class="fab fa-youtube"></i></a>
	                                <a class="btn btn-outline-secondary btn-md-square rounded-circle" href=""><i class="fab fa-linkedin-in"></i></a>
	                            </div>
	                        </div>
	                    </div>
	                </div>
	                <div class="row g-5">
	                    <div class="col-lg-3 col-md-6">
	                        <div class="footer-item">
	                            <h4 class="text-light mb-3">Why People Like us!</h4>
	                            <p class="mb-4">typesetting, remaining essentially unchanged. It was 
	                                popularised in the 1960s with the like Aldus PageMaker including of Lorem Ipsum.</p>
	                            <a href="" class="btn border-secondary py-2 px-4 rounded-pill text-primary">Read More</a>
	                        </div>
	                    </div>
	                    <div class="col-lg-3 col-md-6">
	                        <div class="d-flex flex-column text-start footer-item">
	                            <h4 class="text-light mb-3">Shop Info</h4>
	                            <a class="btn-link" href="">About Us</a>
	                            <a class="btn-link" href="">Contact Us</a>
	                            <a class="btn-link" href="">Privacy Policy</a>
	                            <a class="btn-link" href="">Terms & Condition</a>
	                            <a class="btn-link" href="">Return Policy</a>
	                            <a class="btn-link" href="">FAQs & Help</a>
	                        </div>
	                    </div>
	                    <div class="col-lg-3 col-md-6">
	                        <div class="d-flex flex-column text-start footer-item">
	                            <h4 class="text-light mb-3">Account</h4>
	                            <a class="btn-link" href="">My Account</a>
	                            <a class="btn-link" href="">Shop details</a>
	                            <a class="btn-link" href="">Shopping Cart</a>
	                            <a class="btn-link" href="">Wishlist</a>
	                            <a class="btn-link" href="">Order History</a>
	                            <a class="btn-link" href="">International Orders</a>
	                        </div>
	                    </div>
	                    <div class="col-lg-3 col-md-6">
	                        <div class="footer-item">
	                            <h4 class="text-light mb-3">Contact</h4>
	                            <p>Address: Da Nang, Viet Nam</p>
	                            <p>Email: shopgiayfake@gmail.com</p>
	                            <p>Phone: +0123 4567 8910</p>
	                            <p>Payment Accepted</p>
	                            <img src="img/payment.png" class="img-fluid" alt="">
	                        </div>
	                    </div>
	                </div>
	            </div>
	        </div>
	        <!-- Footer End -->

	<!-- JavaScript Libraries -->
	    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.4/jquery.min.js"></script>
	    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>
	    <script src="${pageContext.request.contextPath}/design/lib/easing/easing.min.js"></script>
	    <script src="${pageContext.request.contextPath}/design/lib/waypoints/waypoints.min.js"></script>
	    <script src="${pageContext.request.contextPath}/design/lib/lightbox/js/lightbox.min.js"></script>
	    <script src="${pageContext.request.contextPath}/design/lib/owlcarousel/owl.carousel.min.js"></script>
	
	    <!-- Template Javascript -->
	    <script src="${pageContext.request.contextPath}/design/js/main.js"></script>
</body>
</html>