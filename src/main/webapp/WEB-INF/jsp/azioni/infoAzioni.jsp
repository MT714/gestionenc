<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <jsp:include page="../layout/pre-title.jsp;" />
    <title>Visualliza Info</title>
    <jsp:include page="../layout/pre-content.jsp;" />

    <!-- Table Start -->
    <div class="container-fluid pt-4 px-4">
        <h2>Tabella Azioni Reparto</h2>
        <div class="row g-4">
            <div class="col-12">
                <div class="bg-light rounded h-100 p-4">
                    <div class="">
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
                                    <th></th>
                                    
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td class="text-center">${azione.codice}</td>
                                    <td class="text-center">${azione.nc}</td>
                                    <td style="min-width:100px;">${azione.dataInizio}</td>
                                    <td style="min-width:100px;">${azione.dataFine}</td>
                                    <td>${azione.descrizione}</td>
                                    <td>${azione.risultato}</td>
                                    <td>${azione.tipo}</td>
                                    <td><a href="assegna" class="dropdown-item">Assegna</a></td>
                                    <td><a href="modifica" class="dropdown-item">Modifica</a></td>
                                </tr>
                               
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- Table End -->

    <jsp:include page="../layout/post-content.jsp;" />