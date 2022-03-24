<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

    <jsp:include page="layout/pre-title.jsp;" />
    <title>Menu</title>
    <jsp:include page="layout/pre-content.jsp;" />

    <div class="container-fluid pt-4 px-4">
        <div class="row g-4">
            <h2>Utente</h2>
            <div class="col-sm-6 col-xl-3">
                <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                    <div class="ms-3">
                        <p class="mb-2">Segnalazioni Effettuate</p>
                        <h5 class="mb-0">${effettuate}</h5>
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
                        <h5 class="mb-0">${concluse}</h5>
                    </div>
                </div>
            </div>
            <c:if test="${autorita eq 'SUPERVISORE' or autorita eq 'ADMIN'}">
                <h2>Reparto</h2>

                <div class="col-sm-6 col-xl-3">
                    <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                        <div class="ms-3">
                            <p class="mb-2">Segnalazioni</p>
                            <h5 class="mb-0">${segnalazioni}</h5>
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
                            <h5 class="mb-0">${azioniAperte}</h5>
                        </div>
                    </div>
                </div>
                <div class="col-sm-6 col-xl-3">
                    <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                        <div class="ms-3">
                            <p class="mb-2">Azioni Chiuse</p>
                            <h5 class="mb-0">${azioniChiuse}</h5>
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

    <jsp:include page="layout/post-content.jsp;" />