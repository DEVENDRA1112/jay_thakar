<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Booking.aspx.cs" Inherits="Form_redirect_session_masterpage.Booking" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8">
    <title>Restoran - Bootstrap Restaurant Template</title>
    <meta content="width=device-width, initial-scale=1.0" name="viewport">
    <meta content="" name="keywords">
    <meta content="" name="description">
    <link href="img/favicon.ico" rel="icon">

    <!-- Google Web Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous">
    <link href="https://fonts.googleapis.com/css2?family=Heebo:wght@400;500;600&family=Nunito:wght@600;700;800&family=Pacifico&display=swap" rel="stylesheet">

    <!-- Icon Font Stylesheet -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.10.0/css/all.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Libraries Stylesheet -->
    <link href="lib/animate/animate.min.css" rel="stylesheet">
    <link href="lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">
    <link href="lib/tempusdominus/css/tempusdominus-bootstrap-4.min.css" rel="stylesheet" />

    <!-- Customized Bootstrap Stylesheet -->
    <link href="css/bootstrap.min.css" rel="stylesheet">

    <!-- Template Stylesheet -->
    <link href="css/style.css" rel="stylesheet">

    <style>
        .table-layout { margin: 20px; }
        .row { display: flex; margin-bottom: 10px; }

        /* Single, consistent table box style */
        .table-box {
            display: inline-block;
            width: 120px;
            height: 120px;
            margin: 10px;
            text-align: center;
            line-height: 120px;
            font-size: 18px;
            font-weight: bold;
            border-radius: 10px;
            cursor: pointer;
            border: 2px solid #333;
            transition: 0.3s;
        }
        .table-box.available { background: #4CAF50; color: #fff; }
        .table-box.available:hover { background: #43a047; color: #fff; }
        .table-box.booked { background: #f44336; color: #fff; cursor: not-allowed; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container-xxl bg-white p-0">
            <div class="container-xxl position-relative p-0">
                <nav class="navbar navbar-expand-lg navbar-dark bg-dark px-4 px-lg-5 py-3 py-lg-0">
                    <a href="index.aspx" class="navbar-brand p-0">
                        <h1 class="text-primary m-0"><i class="fa fa-utensils me-3"></i>Jay Thakar</h1>
                    </a>
                    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarCollapse">
                        <span class="fa fa-bars"></span>
                    </button>
                    <div class="collapse navbar-collapse" id="navbarCollapse">
                        <div class="navbar-nav ms-auto py-0 pe-4">
                            <a href="index.aspx" class="nav-item nav-link">Home</a>
                            <a href="about.aspx" class="nav-item nav-link">About</a>
                            <a href="service.aspx" class="nav-item nav-link">Service</a>
                            <a href="menu.aspx" class="nav-item nav-link">Menu</a>
                            <div class="nav-item dropdown">
                                <a href="#" class="nav-link dropdown-toggle active" data-bs-toggle="dropdown">Pages</a>
                                <div class="dropdown-menu m-0">
                                    <a href="booking.aspx" class="dropdown-item active">Booking</a>
                                    <a href="team.aspx" class="dropdown-item">Our Team</a>
                                    <a href="testimonial.aspx" class="dropdown-item">Testimonial</a>
                                </div>
                            </div>
                            <a href="contact.aspx" class="nav-item nav-link">Contact</a>
                        </div>
                        <!-- Login / Username -->
                        <asp:PlaceHolder ID="phLogin" runat="server">
                            <a href="WebForm3.aspx" class="btn btn-primary py-2 px-4">Login</a>
                        </asp:PlaceHolder>
                        <asp:Literal ID="litUserName" runat="server" Visible="false" Mode="PassThrough"></asp:Literal>
                    </div>
                </nav>

                <div class="container-xxl py-5 bg-dark hero-header mb-5">
                    <div class="container text-center my-5 pt-5 pb-4">
                        <h1 class="display-3 text-white mb-3 animated slideInDown">Booking</h1>
                        <nav aria-label="breadcrumb">
                            <ol class="breadcrumb justify-content-center text-uppercase">
                                <li class="breadcrumb-item"><a href="#">Home</a></li>
                                <li class="breadcrumb-item"><a href="#">Pages</a></li>
                                <li class="breadcrumb-item text-white active" aria-current="page">Booking</li>
                            </ol>
                        </nav>
                    </div>
                </div>
            </div>

            <div class="container mb-5">
                <h1>Restaurant Table Booking</h1>
                <asp:Literal ID="litTables" runat="server" Mode="PassThrough"></asp:Literal>
            </div>
        </div>
    </form>

    <script>
        function bookTable(tableId) {
            if (!Number.isInteger(tableId)) {
                // Try to coerce string numeric ids if needed
                var parsed = parseInt(tableId, 10);
                if (isNaN(parsed)) return;
                tableId = parsed;
            }
            if (confirm("Do you want to book this table?")) {
                // Navigate via querystring; PRG in code-behind will clean it
                window.location.href = "Booking.aspx?bookId=" + encodeURIComponent(tableId);
            }
        }
    </script>

    <!-- Optional: Bootstrap JS (if used elsewhere) -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" defer></script>
</body>
</html>
