<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="java.text.DecimalFormat" %>

<!DOCTYPE html>
<html lang="en">
<head>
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
    <link href="design/lib/lightbox/css/lightbox.min.css" rel="stylesheet">
    <link href="design/lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">

    <!-- Customized Bootstrap Stylesheet -->
    <link href="design/css/bootstrap.min.css" rel="stylesheet">
    <link href="design/css/style.css" rel="stylesheet">
</head>

<body>
    <!-- Navbar Start -->
    <div class="container px-0">
        <nav class="navbar navbar-light bg-white navbar-expand-xl">
            <a href="index.jsp" class="navbar-brand"><h1 class="text-primary display-6">SHOP GIÀY FAKE</h1></a>
            <button class="navbar-toggler py-2 px-3" type="button" data-bs-toggle="collapse" data-bs-target="#navbarCollapse">
                <span class="fa fa-bars text-primary"></span>
            </button>
            <div class="collapse navbar-collapse bg-white" id="navbarCollapse">
                <div class="navbar-nav mx-auto">
                    
                </div>
                <div class="d-flex m-3 me-0">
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
    <%
        // Formatter để định dạng giá tiền
        DecimalFormat formatter = new DecimalFormat("#,###.###");

        HttpSession sessionCart = request.getSession();
        List<Map<String, Object>> cart = (List<Map<String, Object>>) sessionCart.getAttribute("cart");
        double subtotal = 0;
    %>

    <!-- Header -->
    <div class="container-fluid page-header py-5" style="background-color: #a4ff00;">
        <h1 class="text-center text-white display-6">Cart</h1>
    </div>

    <!-- Cart Table -->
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
                        if (cart != null && !cart.isEmpty()) {
                            for (Map<String, Object> product : cart) {
                                int id = (int) product.get("id");
                                String name = (String) product.get("name");
                                double price = (double) product.get("price");
                                String image = (String) product.get("image");
                                int quantity = (int) product.getOrDefault("quantity", 1);
                                double total = price * quantity;

                                subtotal += total;
                    %>
                    <tr>
                        <td>
                            <img src="<%= image %>" class="img-fluid rounded-circle" style="width: 80px; height: 80px;" alt="">
                        </td>
                        <td><p class="mt-4"><%= name %></p></td>
                        <td><p class="mt-4">$<%= formatter.format(price) %></p></td>
                        <td>
                            <div class="input-group quantity mt-4" style="width: 100px;">
								<input type="text" class="form-control form-control-sm text-center border-0 quantity-input" value="<%= quantity %>" readonly>
                            </div>
                        </td>
                        <td><p class="mt-4">$<%= formatter.format(total) %></p></td>
                        <td>
							<form action="${pageContext.request.contextPath}/RemoveFromCartNoLoginServlet" method="post">
                                <input type="hidden" name="id" value="<%= id %>">
                                <button class="btn btn-md rounded-circle bg-light border mt-4" type="submit">
                                    <i class="fa fa-times text-danger"></i>
                                </button>
                            </form>
                        </td>
                    </tr>
                    <%
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="6" class="text-center">
                            <p class="mt-4">Giỏ hàng của bạn đang trống.</p>
                        </td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
        </div>

        <!-- Cart Total -->
        <div class="row justify-content-end mt-5">
            <div class="col-sm-8 col-md-7 col-lg-6 col-xl-4">
                <div class="bg-light rounded p-4">
                    <h1 class="display-6 mb-4">Cart <span class="fw-normal">Total</span></h1>
                    <div class="d-flex justify-content-between mb-4">
                        <h5 class="mb-0">Subtotal:</h5>
                        <p class="mb-0">$<%= formatter.format(subtotal) %></p>
                    </div>
                    <div class="d-flex justify-content-between">
                        <h5 class="mb-0">Shipping:</h5>
                        <p class="mb-0">$3</p>
                    </div>
                    <div class="py-4 border-top border-bottom d-flex justify-content-between">
                        <h5 class="mb-0">Total:</h5>
                        <p class="mb-0">$<%= formatter.format(subtotal + 3.00) %></p>
                    </div>
                    <a href="checkOutNoLogin.jsp" class="btn border-secondary rounded-pill px-4 py-3 text-primary text-uppercase mt-4">Proceed to Checkout</a>
                </div>
            </div>
        </div>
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
	    <script src="design/lib/easing/easing.min.js"></script>
	    <script src="design/lib/waypoints/waypoints.min.js"></script>
	    <script src="design/lib/lightbox/js/lightbox.min.js"></script>
	    <script src="design/lib/owlcarousel/owl.carousel.min.js"></script>
	
	    <!-- Template Javascript -->
	    <script src="design/js/main.js"></script>
</body>
</html>