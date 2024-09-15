<%@page import="model.bean.client.Item_Cart"%>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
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
			    color: #48810f; /* Màu xanh ngọc khi hover */
			}
	    </style>
        <meta charset="utf-8">
        <title>SHOE STORE FAKE</title>
        <meta content="width=device-width, initial-scale=1.0" name="viewport">
        <meta content="" name="keywords">
        <meta content="" name="description">

        <!-- Google Web Fonts -->
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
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

        <!-- Template Stylesheet -->
        <link href="${pageContext.request.contextPath}/design/css/style.css" rel="stylesheet">
    </head>

    <body>

        <!-- Spinner Start -->
        <div id="spinner" class="show w-100 vh-100 bg-white position-fixed translate-middle top-50 start-50  d-flex align-items-center justify-content-center">
            <div class="spinner-grow text-primary" role="status"></div>
        </div>
        <!-- Spinner End -->


        <!-- Navbar start -->
        <div class="container-fluid fixed-top">
            <div class="container topbar bg-primary d-none d-lg-block">
                <div class="d-flex justify-content-between">
                    <div class="top-info ps-2">
                        <small class="me-3"><i class="fas fa-map-marker-alt me-2 text-secondary"></i> <a href="#" class="text-white">123 Street, New York</a></small>
                        <small class="me-3"><i class="fas fa-envelope me-2 text-secondary"></i><a href="#" class="text-white">Email@Example.com</a></small>
                    </div>
                    <div class="top-link pe-2">
                        <a href="#" class="text-white"><small class="text-white mx-2">Privacy Policy</small>/</a>
                        <a href="#" class="text-white"><small class="text-white mx-2">Terms of Use</small>/</a>
                        <a href="#" class="text-white"><small class="text-white ms-2">Sales and Refunds</small></a>
                    </div>
                </div>
            </div>
            <div class="container px-0">
                <nav class="navbar navbar-light bg-white navbar-expand-xl">
                    <a href="<%= request.getContextPath() %>/productList" class="navbar-brand"><h1 class="text-primary display-6">SHOE STORE FAKE</h1></a>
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
							<script>
							    function confirmLogout(event) {
							        // Ngăn chặn hành động mặc định (chuyển trang)
							        event.preventDefault();
							        
							        // Hiển thị thông báo xác nhận
							        const confirmed = confirm("Bạn có chắc chắn muốn đăng xuất?");
							        
							        // Nếu người dùng chọn "OK", chuyển hướng đến trang logout
							        if (confirmed) {
							            window.location.href = "<%= request.getContextPath() %>/logout";
							        }
							        // Nếu chọn "Cancel", không làm gì cả
							    }
							</script>
                        </div>
                    </div>
                </nav>
            </div>
        </div>
        <!-- Navbar End -->


        <!-- Modal Search Start -->
        <div class="modal fade" id="searchModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-fullscreen">
                <div class="modal-content rounded-0">
                    <div class="modal-header">
                        <h5 class="modal-title" id="exampleModalLabel">Search by keyword</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body d-flex align-items-center">
                        <div class="input-group w-75 mx-auto d-flex">
                            <input type="search" class="form-control p-3" placeholder="keywords" aria-describedby="search-icon-1">
                            <span id="search-icon-1" class="input-group-text p-3"><i class="fa fa-search"></i></span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Modal Search End -->


        <!-- Single Page Header start -->
        <div class="container-fluid page-header py-5">
            <h1 class="text-center text-white display-6">Cart</h1>
            <ol class="breadcrumb justify-content-center mb-0">
                <li class="breadcrumb-item"><a href="#">Home</a></li>
                <li class="breadcrumb-item"><a href="#">Pages</a></li>
                <li class="breadcrumb-item active text-white">Cart</li>
            </ol>
        </div>
        <!-- Single Page Header End -->


       <!-- Cart Page Start -->
		<div class="container-fluid py-5">
		    <div class="container py-5">
		        <div class="table-responsive">
		            <table class="table">
		                <thead>
		                    <tr>
		                        <th scope="col">Products</th>
		                        <th scope="col">Name</th>
		                        <th scope="col">Price</th>
		                        <th scope="col">Quantity</th>
		                        <th scope="col">Total</th>
		                        <th scope="col">Handle</th>
		                    </tr>
		                </thead>
		                <tbody>
		                    <%
		                    // Lấy danh sách sản phẩm từ request
		                    List<Item_Cart> cartItems = (List<Item_Cart>) request.getAttribute("cartItems");
		                    double cartTotal = 0; // Biến để tính tổng giá trị giỏ hàng
		                    if (cartItems != null && !cartItems.isEmpty()) {
		                        for (Item_Cart itemCart : cartItems) {
		                            cartTotal += itemCart.getTotal(); // Cộng dồn giá trị của từng sản phẩm
		                    %>
		                    <tr>
		                        <th scope="row">
		                            <div class="d-flex align-items-center">
		                                <img src="<%= itemCart.getImage() %>" class="img-fluid me-5 rounded-circle" style="width: 80px; height: 80px;" alt="">
		                            </div>
		                        </th>
		                        <td>
		                            <p class="mb-0 mt-4"><%= itemCart.getName() %></p>
		                        </td>
		                        <td>
		                            <p class="mb-0 mt-4"><%= String.format("%.0f", itemCart.getPrice()) %> VNĐ</p>
		                        </td>
		                        <td>
		                            <div class="input-group quantity mt-4" style="width: 100px;">
		                                
		                                <p><%=itemCart.getQuantity() %><p/>
		                                
		                            </div>
		                        </td>
		                        <td>
		                            <p class="mb-0 mt-4"><%= String.format("%.0f", itemCart.getTotal()) %> VNĐ</p>
		                        </td>
		                        <td>
		                            <a href="<%= request.getContextPath() %>/cart/remove?id=<%= itemCart.getId() %>" 
		                               class="btn btn-md rounded-circle bg-light border mt-4 remove-product">
		                                <i class="fa fa-times text-danger"></i>
		                            </a>
		                        </td>
		                    </tr>
		                    <%
		                        }
		                    } else {
		                    %>
		                    <tr>
		                        <td colspan="6" class="text-center">Không có sản phẩm nào trong giỏ hàng.</td>
		                    </tr>
		                    <%
		                    }
		                    %>
		                </tbody>
		            </table>
		        </div>
		        <!-- Phần Coupon và Cart Total -->
		        <div class="mt-5">
		            <input type="text" class="border-0 border-bottom rounded me-5 py-3 mb-4" placeholder="Coupon Code">
		            <button class="btn border-secondary rounded-pill px-4 py-3 text-primary" type="button">Apply Coupon</button>
		        </div>
		        <div class="row g-4 justify-content-end">
		            <div class="col-8"></div>
		            <div class="col-sm-8 col-md-7 col-lg-6 col-xl-4">
		                <div class="bg-light rounded">
		                    <div class="p-4">
		                        <h1 class="display-6 mb-4">Cart <span class="fw-normal">Total</span></h1>
		                        <div class="d-flex justify-content-between mb-4">
		                            <h5 class="mb-0 me-4">Subtotal:</h5>
		                            <p class="mb-0"><%= String.format("%.0f", cartTotal) %> VNĐ</p>
		                        </div>
		                        <div class="d-flex justify-content-between">
		                            <h5 class="mb-0 me-4">Shipping</h5>
		                            <div class="">
		                                <p class="mb-0">Flat rate:$3</p>
		                            </div>
		                        </div>	
		                        <p class="mb-0 text-end">Shipping to your address.</p>
		                    </div>
		                    <div class="py-4 mb-4 border-top border-bottom d-flex justify-content-between">
		                        <h5 class="mb-0 ps-4 me-4">Total</h5>
		                        <p class="mb-0 pe-4">$<%= String.format("%.0f", cartTotal + 3) %></p>
		                    </div>
		                     <%
		                    // Lấy danh sách sản phẩm từ request
		                    
		                    if (cartItems != null && !cartItems.isEmpty()) {
		                      %><form action="<%= request.getContextPath() %>/Checkout" method="GET">
		                    	<button class="btn border-secondary rounded-pill px-4 py-3 text-primary text-uppercase mb-4 ms-4" type="submit">Proceed Checkout</button>
		                	</form>
		                    <%
		                    } else {
		                    
		                    	 %><form action="<%= request.getContextPath() %>/productList" method="GET">
			                    	<button class="btn border-secondary rounded-pill px-4 py-3 text-primary text-uppercase mb-4 ms-4" type="submit">Back Home</button>
			                	</form>
			                    <%
		                    }
		                    %>
		                    
		                </div>
		            </div>
		        </div>
		    </div>
		</div>
		<!-- Cart Page End -->



        <!-- Footer Start -->
        <div class="container-fluid bg-dark text-white-50 footer pt-5 mt-5">
            <div class="container py-5">
                <div class="pb-4 mb-4" style="border-bottom: 1px solid rgba(226, 175, 24, 0.5) ;">
                    <div class="row g-4">
                        <div class="col-lg-3">
                            <a href="#">
                                <h1 class="text-primary mb-0">SHOES</h1>
                                <p class="text-secondary mb-0">Products</p>
                            </a>
                        </div>
                        <div class="col-lg-6">
                            <div class="position-relative mx-auto">
                                <input class="form-control border-0 w-100 py-3 px-4 rounded-pill" type="number" placeholder="Your Email">
                                <button type="submit" class="btn btn-primary border-0 border-secondary py-3 px-4 position-absolute rounded-pill text-white" style="top: 0; right: 0;">Subscribe Now</button>
                            </div>
                        </div>
                        <div class="col-lg-3">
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
                            <p>Address: 1429 Netus Rd, NY 48247</p>
                            <p>Email: Example@gmail.com</p>
                            <p>Phone: +0123 4567 8910</p>
                            <p>Payment Accepted</p>
                            <img src="img/payment.png" class="img-fluid" alt="">
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Footer End -->

        <!-- Copyright Start -->
        <div class="container-fluid copyright bg-dark py-4">
            <div class="container">
                <div class="row">
                    <div class="col-md-6 text-center text-md-start mb-3 mb-md-0">
                        <span class="text-light"><a href="#"><i class="fas fa-copyright text-light me-2"></i>Your Site Name</a>, All right reserved.</span>
                    </div>
                    <div class="col-md-6 my-auto text-center text-md-end text-white">
                        <!--/*** This template is free as long as you keep the below author’s credit link/attribution link/backlink. ***/-->
                        <!--/*** If you'd like to use the template without the below author’s credit link/attribution link/backlink, ***/-->
                        <!--/*** you can purchase the Credit Removal License from "https://htmlcodex.com/credit-removal". ***/-->
                        Designed By <a class="border-bottom" href="https://htmlcodex.com">HTML Codex</a> Distributed By <a class="border-bottom" href="https://themewagon.com">ThemeWagon</a>
                    </div>
                </div>
            </div>
        </div>
        <!-- Copyright End -->



        <!-- Back to Top -->
        <a href="#" class="btn btn-primary border-3 border-primary rounded-circle back-to-top"><i class="fa fa-arrow-up"></i></a>   

        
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