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
        <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>


            <div class="sidebar pe-4 pb-3">

                <nav class="navbar bg-light navbar-light" aria-label="sidebar">
                    <a href="menu" class="navbar-brand mx-4 mb-3">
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
                        <a href="../menu" class="nav-item nav-link ${selezionato eq 'Dashboard' ? 'active' : ''}"><i class="fa fa-tachometer-alt me-2"></i>Dashboard</a>
                        <div class="nav-item dropdown">
                            <a href="#" class="nav-link dropdown-toggle ${selezionato eq 'Azioni' ? 'active' : ''}" data-bs-toggle="dropdown"><i class="fa fa-th me-2"></i>Azioni</a>
                            <div class="dropdown-menu bg-transparent border-0">
                                <a href="../azioni/visualizzaAssegnate" class="dropdown-item">Visualizza Azioni Assegnate</a>
                                <c:if test="${utente.autorita eq 'SUPERVISORE' or utente.autorita eq 'ADMIN'}">
                                    <a href="../azioni/visualizzaTutte" class="dropdown-item">Visualizza Azioni Reparto</a>
                                    <a href="../azioni/assegnaAP" class="dropdown-item">Assegna Azione Preventiva</a>
                                </c:if>
                            </div>
                        </div>
                        <div class="nav-item dropdown">
                            <a href="#" class="nav-link dropdown-toggle" data-bs-toggle="dropdown"><i class="fa fa-th me-2"></i>Non Conformit&agrave;</a>
                            <div class="dropdown-menu bg-transparent border-0">
                                <a href="../nonConformita/esegui" class="dropdown-item">Esegui</a>
                                <a href="../nonConformita/visualizzaSegnalazione" class="dropdown-item">Visualizza</a>
                                <c:if test="${utente.autorita eq 'SUPERVISORE' or utente.autorita eq 'ADMIN'}">
                                    <a href="../nonConformita/eseguiSegnalazioneRep" class="dropdown-item">Esegui NC Reparto</a>
                                    <a href="../nonConformita/modificaNonConformita" class="dropdown-item">Modifica</a>
                                    <a href="../nonConformita/visualizzaSegnalazioneRep" class="dropdown-item">Visualizza NC Reparto</a>
                                </c:if>
                            </div>
                        </div>
                        <c:if test="${utente.autorita eq 'SUPERVISORE' or utente.autorita eq 'ADMIN'}">
                            <div class="nav-item dropdown">
                                <a href="#" class="nav-link dropdown-toggle" data-bs-toggle="dropdown"><i class="fa fa-th me-2"></i>Utenti</a>
                                <div class="dropdown-menu bg-transparent border-0">
                                    <a href="../utenti/visualizzaUtenti" class="dropdown-item">Visualizza</a>
                                </div>
                            </div>
                        </c:if>
                    </div>
                </nav>
            </div>
            <!-- Sidebar End -->


            <!-- Content Start -->
            <div class="content">
                <!-- Navbar Start -->
                <nav class="navbar navbar-expand bg-light navbar-light sticky-top px-4 py-0" aria-label="topNav">
                    <a href="menu" class="navbar-brand d-flex d-lg-none me-4">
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
                                <a href="../utenti/profilo" class="dropdown-item">Profilo</a>
                                <a href="../logout" class="dropdown-item">Log Out</a>
                            </div>
                        </div>
                    </div>
                </nav>
                <!-- Navbar End -->