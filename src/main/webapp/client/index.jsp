<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.DecimalFormat" %>
<%@ page import="model.bean.client.Product" %>
<%
    DecimalFormat formatter = new DecimalFormat("#,###.###");
%>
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
	    <script>
        // Hàm để hiển thị thông báo trong 5 giây
	        function showCartMessage() {
	            var messageDiv = document.getElementById('cartMessage');
	            messageDiv.style.display = 'block';  // Hiển thị thông báo
	            setTimeout(function() {
	                messageDiv.style.display = 'none'; // Ẩn thông báo sau 5 giây
	            }, 5000); // 5 giây
	        }
	    </script>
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



        <!-- Hero Start -->
        <div class="container-fluid py-5 mb-5 hero-header">
            <div class="container py-5">
                <div class="row g-5 align-items-center">
                    <div class="col-md-12 col-lg-7">
                        <h4 class="mb-3 text-secondary">100% SHOES FAKE</h4>
                        <h1 class="mb-5 display-3 text-primary">SHOES HIGHTLY FAKE</h1>
                        <div class="position-relative mx-auto">
						    <form action="<%= request.getContextPath() %>/searchServlet" method="GET">
						        <input class="form-control border-2 border-secondary w-75 py-3 px-4 rounded-pill" type="text" placeholder="Search" name="query">
						        <button type="submit" class="btn btn-primary border-2 border-secondary py-3 px-4 position-absolute rounded-pill text-white h-100" style="top: 0; right: 25%;">Submit Now</button>
						    </form>
						</div>

                    </div>
                    <div class="col-md-12 col-lg-5">
                        <div id="carouselId" class="carousel slide position-relative" data-bs-ride="carousel">
                            <div class="carousel-inner" role="listbox">
                                <div class="carousel-item active rounded">
                                    <img src="${pageContext.request.contextPath}/images/hero-img-1.jpg" class="img-fluid w-100 h-100 bg-secondary rounded" alt="First slide">
                                    <a href="<%= request.getContextPath() %><%= request.getContextPath() %>/searchServlet?action=adidas" class="btn px-4 py-2 text-white rounded">ADIDAS</a>
                                </div>
                                <div class="carousel-item rounded">
                                    <img src="${pageContext.request.contextPath}/images/hero-img-2.jpg" class="img-fluid w-100 h-100 rounded" alt="Second slide">
                                    <a href="<%= request.getContextPath() %>/searchServlet?action=nike" class="btn px-4 py-2 text-white rounded">NIKE</a>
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
        <!-- Featurs Section End -->

    <!-- Fruits Shop Start-->
    <div class="container-fluid fruite py-5">
        <div class="container py-5">
            <div class="tab-class text-center">
               <div class="row g-4">
				    <div class="col-lg-4 text-start">
				        <h1 class="fw-bold">OUR FAKE SHOES</h1>
				    </div>
				    <div class="col-lg-8 text-end">
				        <div class="d-inline-flex text-center mb-5">
				            <!-- Nút All Products -->
				            <form action="${pageContext.request.contextPath}/productList" method="get" class="m-2">
				                <button type="submit" class="btn btn-light rounded-pill py-2 px-4">
				                    All Products
				                </button>
				            </form>
				            <!-- Nút NIKE -->
				            <form action="${pageContext.request.contextPath}/searchServlet" method="get" class="m-2">
				                <input type="hidden" name="action" value="nike">
				                <button type="submit" class="btn btn-light rounded-pill py-2 px-4">
				                    NIKE
				                </button>
				            </form>
				            <!-- Nút ADIDAS -->
				            <form action="${pageContext.request.contextPath}/searchServlet" method="get" class="m-2">
				                <input type="hidden" name="action" value="adidas">
				                <button type="submit" class="btn btn-light rounded-pill py-2 px-4">
				                    ADIDAS
				                </button>
				            </form>
				        </div>
				    </div>
				</div>


                <div class="tab-content">
                    <div id="tab-1" class="tab-pane fade show p-0 active">
                        <div class="row g-4">
                            <%
                                // Lấy danh sách sản phẩm từ request
                                List<Product> productList = (List<Product>) request.getAttribute("productList");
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
                                                <p class="text-dark fs-5 fw-bold mb-0">$<%=formatter.format(product.getPrice())%></p>
                                                <a href="<%= request.getContextPath() %>/addToCart?id=<%= product.getId() %>" class="btn border border-secondary rounded-pill px-3 text-primary">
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
     <!-- Back to Top -->
        <a href="#" class="btn btn-primary border-3 border-primary rounded-circle back-to-top"><i class="fa fa-arrow-up"></i></a>   
    
    	  <%
        String cartMessage = (String) session.getAttribute("cartMessage");
        if (cartMessage != null) {
    %>
        <div id="cartMessage" class="alert">
            <%= cartMessage %>
        </div>
        <%
            // Sau khi hiển thị thông báo, xóa nó khỏi session để không hiển thị lại trong lần tiếp theo
            session.removeAttribute("cartMessage");
        }
    %>

    <!-- Gọi hàm JavaScript khi có thông báo -->
    <script>
        <% if (cartMessage != null) { %>
            showCartMessage();
        <% } %>
    </script>
    <!-- Fruits Shop End-->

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
