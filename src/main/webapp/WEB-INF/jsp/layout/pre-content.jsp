<!DOCTYPE html>
<html lang="it">

<head>
    <meta charset="utf-8">
    <meta content="width=device-width, initial-scale=1.0" name="viewport">
    <meta content="" name="keywords">
    <meta content="" name="description">

    <title>${titoloPagina}</title>

    <!-- Google Web Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Heebo:wght@400;500;600;700&display=swap" rel="stylesheet">

    <!-- Icon Font Stylesheet -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.10.0/css/all.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Libraries Stylesheet -->
    <link href="/lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">
    <link href="/lib/tempusdominus/css/tempusdominus-bootstrap-4.min.css" rel="stylesheet" />

    <!-- Customized Bootstrap Stylesheet -->
    <link href="/css/bootstrap.min.css" rel="stylesheet">

    <!-- Template Stylesheet -->
    <link href="/css/style.css" rel="stylesheet">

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

    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
</head>

<body>
    <div class="container-xxl position-relative bg-white d-flex p-0">
        <!-- Spinner Start -->
        <div id="spinner" class="show bg-white position-fixed translate-middle w-100 vh-100 top-50 start-50 d-flex align-items-center justify-content-center">
            <div class="spinner-border text-primary" style="width: 3rem; height: 3rem;" role="status">
                <span class="sr-only">Loading...</span>
            </div>
        </div>
        <!-- Spinner End -->


        <!-- Sidebar Start -->
        <div class="sidebar pe-4 pb-3">

<<<<<<< HEAD
            <nav class="navbar bg-light navbar-light" aria-label="sidebar">
                <a href="/menu" class="navbar-brand mx-4 mb-3">
                    <h3 class="text-primary">Gestione <br/>Non Conformit&agrave;</h3>
                </a>
                <div class="d-flex align-items-center ms-4 mb-4">
                    <div class="position-relative">
                        <img class="rounded-circle" src="/img/undraw_profile.svg" alt="" style="width: 40px; height: 40px;">
                        <div class="bg-success rounded-circle border border-2 border-white position-absolute end-0 bottom-0 p-1"></div>
                    </div>
                    <div class="ms-3">
                        <h6 class="mb-0">${utente.user}</h6>
                        <span>${utente.autorita}</span>
                    </div>
                </div>
                <div class="navbar-nav w-100">
                    <a href="/menu" class="nav-item nav-link ${selezionato eq 'Dashboard' ? 'active' : ''}"><i class="fa fa-tachometer-alt me-2"></i>Dashboard</a>
                    <div class="nav-item dropdown">
                        <a href="#" class="nav-link dropdown-toggle ${selezionato eq 'Azioni' ? 'active' : ''}" data-bs-toggle="dropdown"><i class="fa fa-th me-2"></i>Azioni</a>
                        <div class="dropdown-menu bg-transparent border-0">
                            <a href="/azioni/listaAssegnate" class="dropdown-item">Visualizza Azioni Assegnate</a>
                            <c:if test="${utente.autorita eq 'SUPERVISORE' or utente.autorita eq 'ADMIN'}">
                                <a href="/azioni/listaReparto" class="dropdown-item">Visualizza Azioni Reparto</a>
                                <a href="/azioni/assegnaAP" class="dropdown-item">Assegna Azione Preventiva</a>
                            </c:if>
=======

            <div class="sidebar pe-4 pb-3">

                <nav class="navbar bg-light navbar-light" aria-label="sidebar">
                    <a href="../menu" class="navbar-brand mx-4 mb-3">
                        <h3 class="text-primary">Gestione <br/>Non Conformit&agrave;</h3>
                    </a>
                    <div class="d-flex align-items-center ms-4 mb-4">
                        <div class="position-relative">
                            <img class="rounded-circle" src="/img/undraw_profile.svg" alt="" style="width: 40px; height: 40px;">
                            <div class="bg-success rounded-circle border border-2 border-white position-absolute end-0 bottom-0 p-1"></div>
                        </div>
                        <div class="ms-3">
                            <h6 class="mb-0">${utente.user}</h6>
                            <span>${utente.autorita}</span>
>>>>>>> 1dc5cdd89b852787a2cfb1ca1af3e20310622e20
                        </div>
                    </div>
                    <div class="nav-item dropdown">
                        <a href="#" class="nav-link dropdown-toggle" data-bs-toggle="dropdown"><i class="fa fa-th me-2"></i>Non Conformit&agrave;</a>
                        <div class="dropdown-menu bg-transparent border-0">
                            <a href="/nonConformita/segnala" class="dropdown-item">Segnala</a>
                            <a href="/nonConformita/visualizzaSegnalazione" class="dropdown-item">Segnalazioni Effettuate</a>
                            <c:if test="${utente.autorita eq 'SUPERVISORE' or utente.autorita eq 'ADMIN'}">
                                <a href="/nonConformita/eseguiSegnalazioneRep" class="dropdown-item">Esegui NC Reparto</a>
                                <a href="/nonConformita/modificaNonConformita" class="dropdown-item">Modifica</a>
                                <a href="/nonConformita/visualizzaSegnalazioneRep" class="dropdown-item">Visualizza NC Reparto</a>
                            </c:if>
                        </div>
                    </div>
                    <c:if test="${utente.autorita eq 'SUPERVISORE' or utente.autorita eq 'ADMIN'}">
                        <div class="nav-item dropdown">
                            <a href="#" class="nav-link dropdown-toggle ${selezionato eq 'Utenti' ? 'active' : ''}" data-bs-toggle="dropdown"><i class="fa fa-th me-2"></i>Utenti</a>
                            <div class="dropdown-menu bg-transparent border-0">
<<<<<<< HEAD
                                <a href="/utenti/lista" class="dropdown-item">Visualizza</a>
                            </div>
                        </div>
                    </c:if>
                </div>
            </nav>
        </div>
        <!-- Sidebar End -->
=======
                                <a href="../azioni/visualizzaAssegnate" class="dropdown-item">Visualizza Azioni Assegnate</a>
                                <c:if test="${utente.autorita eq 'SUPERVISORE' or utente.autorita eq 'ADMIN'}">
                                    <a href="../azioni/visualizzaReparto" class="dropdown-item">Visualizza Azioni Reparto</a>
                                </c:if>
                            </div>
                        </div>
                        <div class="nav-item dropdown">
                            <a href="#" class="nav-link dropdown-toggle ${selezionato eq 'NonConformita' ? 'active' : ''}" data-bs-toggle="dropdown"><i class="fa fa-th me-2"></i>Non Conformit&agrave;</a>
                            <div class="dropdown-menu bg-transparent border-0">
                                <a href="../nonConformita/eseguiSegnalazione" class="dropdown-item">Esegui Segnalazione</a>
                                <a href="../nonConformita/visualizzaSegnalazioni" class="dropdown-item">Visualizza Segnalazione</a>
                                <c:if test="${utente.autorita eq 'SUPERVISORE' or utente.autorita eq 'ADMIN'}">
                                    <a href="../nonConformita/eseguiSegnalazioneRep" class="dropdown-item">Esegui NC Reparto</a>
                                    <a href="../nonConformita/visualizzaNCRep" class="dropdown-item">Visualizza NC Reparto</a>
                                </c:if>
                            </div>
                        </div>
                        <c:if test="${utente.autorita eq 'SUPERVISORE' or utente.autorita eq 'ADMIN'}">
                            <div class="nav-item dropdown">
                                <a href="#" class="nav-link dropdown-toggle ${selezionato eq 'utente' ? 'active' : ''}" data-bs-toggle="dropdown"><i class="fa fa-th me-2"></i>Utenti</a>
                                <div class="dropdown-menu bg-transparent border-0">
                                    <a href="../utenti/visualizza" class="dropdown-item">Visualizza</a>
                                </div>
                            </div>
                        </c:if>
                    </div>
                </nav>
            </div>
            <!-- Sidebar End -->
>>>>>>> 1dc5cdd89b852787a2cfb1ca1af3e20310622e20


        <!-- Content Start -->
        <div class="content">
            <!-- Navbar Start -->
            <nav class="navbar navbar-expand bg-light navbar-light sticky-top px-4 py-0" aria-label="topNav">
                <a href="/menu" class="navbar-brand d-flex d-lg-none me-4">
                    <h2 class="text-primary mb-0"><em class="fa fa-hashtag"></em></h2>
                </a>
                <a href="#" class="sidebar-toggler flex-shrink-0">
                    <em class="fa fa-bars"></em>
                </a>
                <div class="navbar-nav align-items-center ms-auto">
                    <div class="nav-item dropdown">
                        <a href="#" class="nav-link dropdown-toggle" data-bs-toggle="dropdown">
                            <img class="rounded-circle me-lg-2" src="/img/undraw_profile.svg" alt="" style="width: 40px; height: 40px;">
                            <span class="d-none d-lg-inline-flex">${utente.user}</span>
                        </a>
                        <div class="dropdown-menu dropdown-menu-end bg-light border-0 rounded-0 rounded-bottom m-0">
                            <a href="/profilo" class="dropdown-item">Profilo</a>
                            <a href="/logout" class="dropdown-item">Log Out</a>
                        </div>
                    </div>
                </div>
            </nav>
            <!-- Navbar End -->