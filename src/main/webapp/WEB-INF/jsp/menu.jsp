<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <jsp:include page="layout/pre-content.jsp;" />
    <c:if test="${reparto}">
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
<<<<<<< HEAD
                <a href="/nonConformita/segnala" class="col-sm-6 col-xl-3">
=======
                <a href="../nonConformita/eseguiSegnalazione" class="col-sm-6 col-xl-3">
>>>>>>> 1dc5cdd89b852787a2cfb1ca1af3e20310622e20
                    <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                        <div class="ms-3">
                            <div class="mb-2">Nuova</div>
                            <h5 class="mb-0">Segnalazione</h5>
                        </div>
                    </div>
                </a>

                <c:if test="${utente.autorita eq 'SUPERVISORE'}">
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
                                <p class="mb-2">Azioni In Svolgimento</p>
                                <h5 class="mb-0">${svolgimento}</h5>
                            </div>
                        </div>
                    </div>
                </c:if>
            </div>
        </div>
    </c:if>
    <c:if test="${!reparto and not (utente.autorita eq 'ADMIN')}">
        <div>Utente non assegnato a nessun reparto, contatta un amministratore</div>
    </c:if>
    <c:if test="${utente.autorita eq 'ADMIN'}">
        <div class="container-fluid pt-4 px-4">
            <div class="row g-4">
                <h2>Amministrazione</h2>

                <div class="col-sm-6 col-xl-3">
                    <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                        <div class="ms-3">
                            <p class="mb-2">Utenti</p>
                            <h5 class="mb-0">${utentiTot}</h5>
                        </div>
                    </div>
                </div>
                <div class="col-sm-6 col-xl-3">
                    <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                        <div class="ms-3">
                            <p class="mb-2">Segnalazioni</p>
                            <h5 class="mb-0">${segnalazioniTot}</h5>
                        </div>
                    </div>
                </div>
                <div class="col-sm-6 col-xl-3">
                    <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                        <div class="ms-3">
                            <p class="mb-2">NC Aperte</p>
                            <h5 class="mb-0">${ncAperteTot}</h5>
                        </div>
                    </div>
                </div>
                <div class="col-sm-6 col-xl-3">
                    <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                        <div class="ms-3">
                            <p class="mb-2">Azioni in svolgimento</p>
                            <h5 class="mb-0">${azioniTot}</h5>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </c:if>
    <jsp:include page="layout/post-content.jsp;" />