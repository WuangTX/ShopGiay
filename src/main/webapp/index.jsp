<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="model.bean.guests.Product" %>
<%@ page import="model.dao.guests.DBConnection" %>
<%@ page import="java.text.DecimalFormat" %>
<%
    DecimalFormat formatter = new DecimalFormat("#,###.###");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <title>SHOP GIÀY FAKE</title>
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
    <link href="design/lib/lightbox/css/lightbox.min.css" rel="stylesheet">
    <link href="design/lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">

    <!-- Customized Bootstrap Stylesheet -->
    <link href="design/css/bootstrap.min.css" rel="stylesheet">

    <!-- Template Stylesheet -->
    <link href="design/css/style.css" rel="stylesheet">
</head>

<body>
    <div class="container px-0 ">
        <nav class="navbar navbar-light bg-white navbar-expand-xl">
            <a href="index.jsp" class="navbar-brand"><h1 class="text-primary display-6">SHOP GIÀY FAKE</h1></a>
            <button class="navbar-toggler py-2 px-3" type="button" data-bs-toggle="collapse" data-bs-target="#navbarCollapse">
                <span class="fa fa-bars text-primary"></span>
            </button>
            <div class="collapse navbar-collapse bg-white" id="navbarCollapse">
                <div class="navbar-nav mx-auto">	
                </div>
                <div class="d-flex m-3 me-0">
                    <button class="btn-search btn border border-secondary btn-md-square rounded-circle bg-white me-4" data-bs-toggle="modal" data-bs-target="#searchModal"><i class="fas fa-search text-primary"></i></button>
                    <a href="cartNoLogin.jsp" class="position-relative me-4 my-auto">
                        <i class="fa fa-shopping-bag fa-2x"></i>
                    </a>
                    <a href="login.jsp" class="my-auto">
                        <i class="fas fa-user fa-2x"></i>
                    </a>
                </div>
            </div>
        </nav>
    </div>

	<!-- Hero Start -->
	        <div class="container-fluid py-5 mb-5 hero-header">
	            <div class="container py-5">
	                <div class="row g-5 align-items-center">
	                    <div class="col-md-12 col-lg-7">
	                        <h4 class="mb-3 text-secondary">100% GIÀY FAKE</h4>
	                        <h1 class="mb-5 display-3 text-primary">Welcome to SHOPGIAYFAKE</h1>                        
	                    </div>
	                    <div class="col-md-12 col-lg-5">
	                        <div id="carouselId" class="carousel slide position-relative" data-bs-ride="carousel">
	                            <div class="carousel-inner" role="listbox">
	                                <div class="carousel-item active rounded">
	                                    <img src="images/hero-img-1.jpg" class="img-fluid w-100 h-100 bg-secondary rounded" alt="First slide">
	                                    <a href="#" class="btn px-4 py-2 text-white rounded">Adidas</a>
	                                </div>
	                                <div class="carousel-item rounded">
	                                    <img src="images/hero-img-2.jpg" class="img-fluid w-100 h-100 rounded" alt="Second slide">
	                                    <a href="#" class="btn px-4 py-2 text-white rounded">Nike</a>
	                                </div>
	                            </div>
	                            <button class="carousel-control-prev" type="button" data-bs-target="#carouselId" data-bs-slide="prev">
								    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
								    <span class="visually-hidden">Previous</span>
								</button>
								<button class="carousel-control-next" type="button" data-bs-target="#carouselId" data-bs-slide="next">
								    <span class="carousel-control-next-icon" aria-hidden="true"></span>
								    <span class="visually-hidden">Next</span>
								</button>
	                        </div>
	                    </div>
	                </div>
	            </div>
	        </div>
	        <!-- Hero End -->
	
	<!-- Featurs Section Start -->
        <div class="container-fluid featurs py-5">
            <div class="container py-5">
                <div class="row g-4">
                    <div class="col-md-6 col-lg-3">
                        <div class="featurs-item text-center rounded bg-light p-4">
                            <div class="featurs-icon btn-square rounded-circle bg-secondary mb-5 mx-auto">
                                <i class="fas fa-car-side fa-3x text-white"></i>
                            </div>
                            <div class="featurs-content text-center">
                                <h5>Free Shipping</h5>
                                <p class="mb-0">Free on order over $500</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6 col-lg-3">
                        <div class="featurs-item text-center rounded bg-light p-4">
                            <div class="featurs-icon btn-square rounded-circle bg-secondary mb-5 mx-auto">
                                <i class="fas fa-user-shield fa-3x text-white"></i>
                            </div>
                            <div class="featurs-content text-center">
                                <h5>Security Payment</h5>
                                <p class="mb-0">100% security payment</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6 col-lg-3">
                        <div class="featurs-item text-center rounded bg-light p-4">
                            <div class="featurs-icon btn-square rounded-circle bg-secondary mb-5 mx-auto">
                                <i class="fas fa-exchange-alt fa-3x text-white"></i>
                            </div>
                            <div class="featurs-content text-center">
                                <h5>30 Day Return</h5>
                                <p class="mb-0">30 day money guarantee</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6 col-lg-3">
                        <div class="featurs-item text-center rounded bg-light p-4">
                            <div class="featurs-icon btn-square rounded-circle bg-secondary mb-5 mx-auto">
                                <i class="fa fa-phone-alt fa-3x text-white"></i>
                            </div>
                            <div class="featurs-content text-center">
                                <h5>24/7 Support</h5>
                                <p class="mb-0">Support every time fast</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Featurs Section End -->
	
    <!-- Fruits Shop Start -->
    <div class="container-fluid fruite py-5">
        <div class="container py-5">
            <div class="tab-class text-center">
                <div class="row g-4">
                    <div class="col-lg-4 text-start">
                        <h1>OUR FAKE SHOES</h1>
                    </div>               
                    <div class="col-lg-8 text-end">
                            <ul class="nav nav-pills d-inline-flex text-center mb-5">
                                <li class="nav-item">
                                    <a class="d-flex m-2 py-2 bg-light rounded-pill active" data-bs-toggle="pill" href="#tab-1">
                                        <span class="text-dark" style="width: 130px;">All Products</span>
                                    </a>
                                </li>
                                <li class="nav-item">
                                    <a class="d-flex py-2 m-2 bg-light rounded-pill" data-bs-toggle="pill" href="#tab-2">
                                        <span class="text-dark" style="width: 130px;">NIKE</span>
                                    </a>
                                </li>
                                <li class="nav-item">
                                    <a class="d-flex m-2 py-2 bg-light rounded-pill" data-bs-toggle="pill" href="#tab-3">
                                        <span class="text-dark" style="width: 130px;">ADIDAS</span>
                                    </a>
                                </li>
                            </ul>
                        </div>
                    </div>
                <div class="tab-content">
                    <div id="tab-1" class="tab-pane fade show p-0 active">
                        <div class="row g-4">
                            <%
                                // Kết nối database và lấy danh sách sản phẩm
                                List<Product> productList = new ArrayList<>();
                                try (Connection conn = DBConnection.getConnection()) {
                                    String sql = "SELECT p.id, p.name, p.price, p.image, p.describe, c.name AS category " +
                                                 "FROM tbproduct p JOIN tbcategory c ON p.id_category = c.id";
                                    try (PreparedStatement ps = conn.prepareStatement(sql);
                                         ResultSet rs = ps.executeQuery()) {
                                        while (rs.next()) {
                                            Product product = new Product(
                                                rs.getInt("id"),
                                                rs.getString("name"),
                                                rs.getDouble("price"),
                                                rs.getString("image"),
                                                rs.getString("describe"),
                                                rs.getString("category")
                                            );
                                            productList.add(product);
                                        }
                                    }
                                } catch (Exception e) {
                                    e.printStackTrace();
                                }

                                // Hiển thị danh sách sản phẩm
                                if (productList != null && !productList.isEmpty()) {
                                    for (Product product : productList) {
                            %>
                            <div class="col-md-6 col-lg-4 col-xl-3">
                                <div class="rounded position-relative fruite-item">
                                    <div class="fruite-img">
                                        <img src="<%= product.getImage() %>" class="img-fluid w-100 rounded-top" alt="<%= product.getName() %>">
                                    </div>
                                    <div class="text-white bg-secondary px-3 py-1 rounded position-absolute" style="top: 10px; left: 10px;">
                                        <%= product.getCategory() %>
                                    </div>
                                    <div class="p-4 border border-secondary border-top-0 rounded-bottom">
                                        <h4><%= product.getName() %></h4>
                                        <p><%= product.getDescribe() %></p>
                                        <div class="d-flex justify-content-between flex-lg-wrap">
										    <p class="text-dark fs-5 fw-bold mb-0">
										       $ <%= formatter.format(product.getPrice()) %>
										    </p>
										    <a href="javascript:void(0);" class="btn border border-secondary rounded-pill px-3 text-primary add-to-cart"
											   data-id="<%= product.getId() %>"
											   data-name="<%= product.getName() %>"
											   data-price="<%= product.getPrice() %>"
											   data-image="<%= product.getImage() %>">
											    <i class="fa fa-shopping-bag me-2 text-primary"></i> Add to cart
											</a>
										</div>
                                    </div>
                                </div>
                            </div>
                            <%
                                    }
                                } else {
                            %>
                            <p>Không có sản phẩm nào để hiển thị.</p>
                            <%
                                }
                            %>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- Fruits Shop End -->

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
	<!-- Toast Notification -->
		<div class="position-fixed bottom-0 end-0 p-3" style="z-index: 11">
		    <div id="cartToast" class="toast hide align-items-center text-white bg-success border-0" role="alert" aria-live="assertive" aria-atomic="true">
		        <div class="d-flex">
		            <div class="toast-body">
		                Sản phẩm đã được thêm vào giỏ hàng!
		            </div>
		            <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
		        </div>
		    </div>
		</div>
	
	<!-- JavaScript Libraries -->
	    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.4/jquery.min.js"></script>
	    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>
	    <script src="design/lib/easing/easing.min.js"></script>
	    <script src="design/lib/waypoints/waypoints.min.js"></script>
	    <script src="design/lightbox/js/lightbox.min.js"></script>
	    <script src="design/lib/owlcarousel/owl.carousel.min.js"></script>
	
	    <!-- Template Javascript -->
	    <script src="design/js/main.js"></script>
	    
	    <script>
		    $(document).ready(function () {
		        // Khi nhấn nút NIKE
		        $('[data-bs-toggle="pill"][href="#tab-2"]').click(function () {
		            loadProductsByCategory(1); // Category id của Nike
		        });
		
		        // Khi nhấn nút ADIDAS
		        $('[data-bs-toggle="pill"][href="#tab-3"]').click(function () {
		            loadProductsByCategory(2); // Category id của Adidas
		        });
		
		        // Khi nhấn nút All Products
		        $('[data-bs-toggle="pill"][href="#tab-1"]').click(function () {
		            loadProductsByCategory(null); // Hiển thị tất cả sản phẩm
		        });
		
		        function loadProductsByCategory(categoryId) {
		            $.ajax({
		                url: "LoadProductsServlet", // URL servlet xử lý yêu cầu
		                method: "GET",
		                data: { id_category: categoryId }, // Gửi id_category (nếu null thì lấy tất cả)
		                success: function (response) {
		                    // Cập nhật nội dung tab sản phẩm
		                    $('#tab-1 .row.g-4').html(response);
		                },
		                error: function () {
		                    alert("Không thể tải danh sách sản phẩm. Vui lòng thử lại sau.");
		                }
		            });
		        }
		    });
		</script>	  
		
	<script>
	$(document).ready(function () {
	    $(".add-to-cart").click(function () {
	        var productId = $(this).data("id");
	        var productName = $(this).data("name");
	        var productPrice = $(this).data("price");
	        var productImage = $(this).data("image");

	        $.ajax({
	            url: "AddToCartNoLoginServlet", // URL servlet mới
	            method: "POST",
	            data: {
	                id: productId,
	                name: productName,
	                price: productPrice,
	                image: productImage
	            },
	            success: function (response) {
	                // Hiển thị Toast Notification
	                var toast = new bootstrap.Toast(document.getElementById("cartToast"));
	                toast.show();
	            },
	            error: function () {
	                alert("Thêm sản phẩm vào giỏ hàng thất bại!");
	            }
	        });
	    });
	});
	</script>
		  
</body>
</html>