<!DOCTYPE html>
<html lang="it">

<head>
    <title>Menu</title>
    <jsp:include page="tiles/head.jsp" />
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
</head>

<body>
    <div class="container-xxl position-relative bg-white d-flex p-0">
        <!-- Spinner Start -->
        <jsp:include page="tiles/spinner.jsp" />
        <!-- Spinner End -->


        <!-- Sidebar Start -->
        <jsp:include page="tiles/sidebar.jsp" />
        <!-- Sidebar End -->


        <!-- Content Start -->
        <div class="content">
            <!-- Navbar Start -->
            <jsp:include page="tiles/navbar.jsp" />
            <!-- Navbar End -->


            <!-- Sale & Revenue Start -->
            <div class="container-fluid pt-4 px-4">
                <div class="row g-4">
                    <h2>Utente</h2>
                    <div class="col-sm-6 col-xl-3">
                        <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                            <div class="ms-3">
                                <p class="mb-2">Segnalazioni Effettuate</p>
                                <h5 class="mb-0">${segnalazioni}</h5>
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-6 col-xl-3">
                        <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                            <div class="ms-3">
                                <p class="mb-2">Azioni Da Svolgere</p>
                                <h5 class="mb-0">${assegnate}</h5>
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-6 col-xl-3">
                        <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                            <div class="ms-3">
                                <p class="mb-2">Azioni Concluse</p>
                                <h5 class="mb-0">${chiuse}</h5>
                            </div>
                        </div>
                    </div>
                    <c:if test="${autorita eq 'SUPERVISORE' or autorita eq 'ADMIN'}">
                        <h2>Reparto</h2>

                        <div class="col-sm-6 col-xl-3">
                            <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                                <div class="ms-3">
                                    <p class="mb-2">Segnalazioni</p>
                                    <h5 class="mb-0">${chiuse}</h5>
                                </div>
                            </div>
                        </div>
                        <div class="col-sm-6 col-xl-3">
                            <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                                <div class="ms-3">
                                    <p class="mb-2">NC Aperte</p>
                                    <h5 class="mb-0">${ncAperte}</h5>
                                </div>
                            </div>
                        </div>

                        <div class="col-sm-6 col-xl-3">
                            <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                                <div class="ms-3">
                                    <p class="mb-2">NC In Verifica</p>
                                    <h5 class="mb-0">${ncVerifica}</h5>
                                </div>
                            </div>
                        </div>
                        <div class="col-sm-6 col-xl-3">
                            <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                                <div class="ms-3">
                                    <p class="mb-2">NC Chiuse</p>
                                    <h5 class="mb-0">${ncChiuse}</h5>
                                </div>
                            </div>
                        </div>
                        <div class="col-sm-6 col-xl-3">
                            <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                                <div class="ms-3">
                                    <p class="mb-2">Azioni Da Svolgere</p>
                                    <h5 class="mb-0">${aperteRep}</h5>
                                </div>
                            </div>
                        </div>
                        <div class="col-sm-6 col-xl-3">
                            <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                                <div class="ms-3">
                                    <p class="mb-2">Azioni Chiuse</p>
                                    <h5 class="mb-0">${chiuseRep}</h5>
                                </div>
                            </div>
                        </div>
                        <div class="col-sm-6 col-xl-3">
                            <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                                <div class="ms-3">
                                    <p class="mb-2">Reclami Effettuati</p>
                                    <h5 class="mb-0">${segnalazioni}</h5>
                                </div>
                            </div>
                        </div>
                    </c:if>
                </div>
            </div>

            <!-- Footer Start -->
            <jsp:include page="tiles/footer.jsp" />
            <!-- Footer End -->
        </div>
        <!-- Content End -->


        <!-- Back to Top -->
        <a href="#" class="btn btn-lg btn-primary btn-lg-square back-to-top"><i class="bi bi-arrow-up"></i></a>
    </div>

    <!-- JavaScript Libraries -->
    <script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="/lib/chart/chart.min.js"></script>
    <script src="/lib/easing/easing.min.js"></script>
    <script src="/lib/waypoints/waypoints.min.js"></script>
    <script src="/lib/owlcarousel/owl.carousel.min.js"></script>
    <script src="/lib/tempusdominus/js/moment.min.js"></script>
    <script src="/lib/tempusdominus/js/moment-timezone.min.js"></script>
    <script src="/lib/tempusdominus/js/tempusdominus-bootstrap-4.min.js"></script>

    <!-- Template Javascript -->
    <script src="/js/main.js"></script>
</body>

</html>