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
                        <p class="mb-2">Azioni Preventive</p>
                        <h5 class="mb-0">${preventive}</h5>
                    </div>
                </div>
            </div>
            <div class="col-sm-6 col-xl-3">
                <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                    <div class="ms-3">
                        <p class="mb-2">Azioni Correttive</p>
                        <h5 class="mb-0">${correttive}</h5>
                    </div>
                </div>
            </div>
            <div class="col-sm-6 col-xl-3">
                <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                    <div class="ms-3">
                        <p class="mb-2">Verifica Azioni</p>
                        <h5 class="mb-0">${verifica}</h5>
                    </div>
                </div>
            </div>
            <div class="col-sm-6 col-xl-3">
                <div>
                    <div class="ms-3">
                        <button class="btn btn-primary m-2" >Nuova NC</button>
                        <button class="btn btn-primary m-2" >Nuova NC</button>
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
                            <p class="mb-2">Azioni In Svolgimento</p>
                            <h5 class="mb-0">${azioniSvolgimento}</h5>
                        </div>
                    </div>
                </div>
                <div class="col-sm-6 col-xl-3">
                    <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                        <div class="ms-3">
                            <p class="mb-2">Azioni Concluse</p>
                            <h5 class="mb-0">${azioniConcluse}</h5>
                        </div>
                    </div>
                </div>
                <div class="col-sm-6 col-xl-3">
                    <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                        <div class="ms-3">
                            <p class="mb-2">Reclami Effettuati</p>
                            <h5 class="mb-0">${reclami}</h5>
                        </div>
                    </div>
                </div>
            </c:if>
        </div>
    </div>

    <jsp:include page="layout/post-content.jsp;" />