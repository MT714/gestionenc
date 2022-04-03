<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
        <jsp:include page="../layout/pre-title.jsp;" />
        <title>Assegna Azioni</title>
        <jsp:include page="../layout/pre-content.jsp;" />
        <!-- Form Start-->
        <div class="col-sm-12 col-xl-6">
            <div class="bg-light rounded h-100 p-4">
                <form:form method="POST" modelAttribute="azione">
                    <form:input type="hidden" path="id" id="id"/>
                    <table>
                        <tr>
                            <td><label for="nc">Non Conformita: </label> </td>
                            <td><form:input path="nc" id="nc"/></td>
                        </tr>
                    
                
                        <tr>
                            <td><label for="dataInizio">data inizio: </label> </td>
                            <td><form:input path="dataInizio" id="dataInizio"/></td>
                        </tr>
                        <tr>
                            <td><label for="descrizione">descrizione: </label> </td>
                            <td><form:input path="descrizione" id="descrizione"/></td>
                        </tr>
                        <tr>
                            <td><label for="tipo">tipo: </label> </td>
                            <td><form:input path="tipo" id="tipo"/></td>
                        </tr>
                        <tr>
                            <td><label for="utenti">utenti: </label> </td>
                            <td><form:input path="utenti" id="utenti"/></td>
                        </tr>
                
                        <tr>
                            <td colspan="2">
                                <input type="submit" value="Register"/>
                            </td>
                        </tr>
                    </table>
                </form:form>
            </div>
        </div>
        <!-- Form End -->
        <jsp:include page="../layout/post-content.jsp;" />