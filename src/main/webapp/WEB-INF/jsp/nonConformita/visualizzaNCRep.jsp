<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<<<<<<< HEAD

=======
    <jsp:include page="../layout/pre-title.jsp;" />
    <title>Visualliza NC Reparto</title>
>>>>>>> 1dc5cdd89b852787a2cfb1ca1af3e20310622e20
    <jsp:include page="../layout/pre-content.jsp;" />

    <!-- Table Start -->
    <div class="container-fluid pt-4 px-4">
        <div class="row g-4">
            <div class="col-12">
                <div class="bg-light rounded h-100 p-4">
                    <h6 class="mb-4">Tabella Non Conformita Reparto</h6>
                    <div>
                        <table class="table table-responsive">
                            <thead>
                                <tr>
                                    <th>NC</th>
                                    <th>Descrizione</th>
                                    <th>Stato</th>
                                    <th>Data Segnalazione</th>
                                    <th>Data Fine Analisi</th>
                                    <th>risultatoAnalisi</th>
<<<<<<< HEAD
=======
                                    <th>lotto</th>
>>>>>>> 1dc5cdd89b852787a2cfb1ca1af3e20310622e20
                                    <th>cliente</th>
                                    <th>utente</th>
                                    <th>reparto</th>
                                    <th>azioni</th>
                                    <c:forEach items="${nc}" var="a">
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td class="text-center">${a.codice}</td>
                                    <td>${a.descrizione}</td>
                                    <td>${a.stato}</td>
                                    <td style="min-width:100px;">${a.dataSegnalazione}</td>
                                    <td style="min-width:100px;">${a.dataFineAnalisi}</td>
                                    <td>${a.risultatoAnalisi}</td>
<<<<<<< HEAD
=======
                                    <td>${a.lotto}</td>
>>>>>>> 1dc5cdd89b852787a2cfb1ca1af3e20310622e20
                                    <td>${a.cliente}</td>
                                    <td>${a.utente}</td>
                                    <td>${a.reparto}</td>
                                    <td class="text-center">${a.azioni}</td>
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