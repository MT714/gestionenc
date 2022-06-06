<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

    <jsp:include page="../layout/pre-content.jsp;" />

    <!-- Table Start -->
    <div class="container-fluid pt-4 px-4">
        <h2>Tabella Azioni Assegnate</h2>
        <div class="row g-4">
            <div class="col-12">
                <div class="bg-light rounded h-100 p-4">
                    <div>
                        <table class="table table-responsive">
                            <thead>
                                <tr>
                                    <th>Codice</th>
                                    <th>NC</th>
                                    <th>Data Inizio</th>
                                    <th>Data Fine</th>
                                    <th>Descrizione</th>
                                    <th>Tipo</th>
                                    <th></th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${azioniSvolgimento}" var="a">
                                    <tr>
                                        <td>${a.codice}</td>
                                        <td>${a.nc}</td>
                                        <td style="min-width:100px;">${a.dataInizio}</td>
                                        <td style="min-width:100px;">${a.dataScadenza}</td>
                                        <td>${a.descrizione}</td>
                                        <td>${a.tipo}</td>
                                        <td><a href="${a.codice}/concludiAzione" class="btn btn-info m-2">CHIUDI</a></td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
        <br/>
        <h2>Tabella Azioni Concluse</h2>
        <div class="row g-4">
            <div class="col-12">
                <div class="bg-light rounded h-100 p-4">
                    <div>
                        <table class="table table-responsive">
                            <thead>
                                <tr>
                                    <th>Codice</th>
                                    <th>NC</th>
                                    <th>Data Inizio</th>
                                    <th>Data Fine</th>
                                    <th>Descrizione</th>
                                    <th>Risultato</th>
                                    <th>Tipo</th>
                                    <th></th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${azioniConcluse}" var="a">
                                    <tr>
                                        <td>${a.codice}</td>
                                        <td>${a.nc}</td>
                                        <td style="min-width:100px;">${a.dataInizio}</td>
                                        <td style="min-width:100px;">${a.dataScadenza}</td>
                                        <td>${a.descrizione}</td>
                                        <td>${a.risultato}</td>
                                        <td>${a.tipo}</td>
                                        <td><a href="${a.codice}/concludiAzione class="btn btn-info m-2">CHIUDI</a></td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- Table End -->

    <jsp:include page="../layout/post-content.jsp;" />