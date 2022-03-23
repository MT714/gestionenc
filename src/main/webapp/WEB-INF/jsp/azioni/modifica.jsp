<!DOCTYPE html>
<html lang="it">

<head>

    <title>Visualliza AC</title>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <jsp:include page="../tiles/head.jsp" />

</head>

<body>
    <div class="container-xxl position-relative bg-white d-flex p-0">
        <!-- Spinner Start -->
        <jsp:include page="../tiles/spinner.jsp" />
        <!-- Spinner End -->


        <!-- Sidebar Start -->
        <jsp:include page="../tiles/sidebar.jsp" />
        <!-- Sidebar End -->


        <!-- Content Start -->
        <div class="content">
            <!-- Navbar Start -->
            <jsp:include page="../tiles/navbar.jsp" />
            <!-- Navbar End -->


            <!-- Table Start -->

            <!-- Table End -->


            <!-- Footer Start -->
            <jsp:include page="../tiles/footer.jsp" />
            <!-- Footer End -->
        </div>
        <!-- Content End -->


        <!-- Back to Top -->
        <a href="#" class="btn btn-lg btn-primary btn-lg-square back-to-top"><i class="bi bi-arrow-up"></i></a>
    </div>


</body>

</html>