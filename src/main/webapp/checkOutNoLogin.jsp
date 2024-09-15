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
    <!-- Navbar End -->
    <%
        // Formatter để định dạng giá tiền
        DecimalFormat formatter = new DecimalFormat("#,###.###");

        HttpSession sessionCart = request.getSession();
        List<Map<String, Object>> cart = (List<Map<String, Object>>) sessionCart.getAttribute("cart");
        double subtotal = 0;
    %>

    <!-- Header -->
    <div class="container-fluid page-header py-5" style="background-color: #a4ff00;">
        <h1 class="text-center text-white display-6">Checkout</h1>
    </div>
        <!-- Checkout Page Start -->
        <div class="container-fluid py-5">
            <div class="container py-5">
                <h1 class="mb-4">Billing details</h1>
                <form action="PlaceOrderNoLoginServlet" method="post">
                    <div class="row g-5">
                        <div class="col-md-12 col-lg-6 col-xl-7">
                            <div class="row">
                                <div class="col-md-12 col-lg-6">
                                    <div class="mb-3">
								        <label class="form-label">First Name*</label>
								        <input type="text" name="firstName" class="form-control" required>
								    </div>
                                </div>
                                <div class="col-md-12 col-lg-6">
                                     <div class="mb-3">
								        <label class="form-label">Last Name*</label>
								        <input type="text" name="lastName" class="form-control" required>
								    </div>
                                </div>
                            </div>                    
                            <div class="mb-3">
						        <label class="form-label">Address*</label>
						        <input type="text" name="address" class="form-control" required>
						    </div>
                            <div class="form-item">
                              
                            </div>
                            <div class="form-item">
                                
                            </div>
                            <div class="form-item">
                               
                            </div>
                            <div class="mb-3">
						        <label class="form-label">Mobile*</label>
						        <input type="tel" name="mobile" class="form-control" required>
						    </div>
                            <div class="mb-3">
						        <label class="form-label">Email*</label>
						        <input type="email" name="email" class="form-control" required>
						    </div>
                            <div class="form-check my-3">
                               
                            </div>
                            
                            <div class="form-check my-3">
                                
                            </div>
                            <div class="form-item">
                            </div>
                        </div>
                        <div class="col-md-12 col-lg-6 col-xl-5">
                            <div class="table-responsive">
                                <table class="table">
				                    <thead>
				                        <tr>
				                            <th>Product</th>
				                            <th>Price</th>
				                            <th>Quantity</th>
				                            <th>Total</th>
				                        </tr>
				                    </thead>
				                    <tbody>
				                        <%
				                            if (cart != null && !cart.isEmpty()) {
				                                for (Map<String, Object> product : cart) {
				                                    int id = (int) product.get("id");
				                                    String name = (String) product.get("name");
				                                    double price = (double) product.get("price");
				                                    int quantity = (int) product.getOrDefault("quantity", 1);
				                                    double total = price * quantity;
				
				                                    subtotal += total;
				                        %>
				                        <tr>
				                            <td><%= name %></td>
				                            <td>$<%= formatter.format(price) %></td>
				                            <td><%= quantity %></td>
				                            <td>$<%= formatter.format(total) %></td>
				                        </tr>
				                        <%
				                                }
				                            } else {
				                        %>
				                        <tr>
				                            <td colspan="4" class="text-center">Your cart is empty!</td>
				                        </tr>
				                        <%
				                            }
				                        %>
				                    </tbody>
				                    <tfoot>
				                        <tr>
				                            <th colspan="3">Subtotal</th>
				                            <td>$<%= formatter.format(subtotal) %></td>
				                        </tr>
				                        <tr>
				                            <th colspan="3">Shipping</th>
				                            <td>$3</td>
				                        </tr>
				                        <tr>
				                            <th colspan="3">Total</th>
				                            <td>$<%= formatter.format(subtotal + 3) %></td>
				                        </tr>
				                    </tfoot>
				                </table>
                            </div>
                           
                            <div class="row g-4 text-center align-items-center justify-content-center pt-4">
                                <button type="submit" class="btn border-secondary py-3 px-4 text-uppercase w-100 text-primary">Place Order</button>
                            </div>
                        </div>
                    </div>
                </form>
            </div>
        </div>
        <!-- Checkout Page End -->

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
	    <script src="design/js/main.js"></script>

</body>
</html>
