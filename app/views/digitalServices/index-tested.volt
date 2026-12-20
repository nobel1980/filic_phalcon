<main class="main-content">
    <div class="container">
        <div class="row">
            <div class="col-md-3">
                <div class="feature">
                </div>
            </div>
            <div class="col-md-6 policyBox">
                <div class="well">
                    <h2>Policy Statement</h2>
                    <hr class="colorgraph">
                    <div class="feature">
                       {# <?php echo $this->tag->form(array("digitalServices/statement", "method" => "post" ,"name" => "sts" ,"id" => "statement" )) ?>#}
                        <form method="POST" role="form" action = "" autocomplete="off" id="statement">
                            <div class="form-group row">
                                <label for="id" class="col-sm-4 form-control-label">Policy Number</label>
                                <div class="col-sm-4">
                                    <input type="varchar" class="form-control" name ="id" id = "id" placeholder="Policy number">
                                </div>
                            </div> <!--End row -->
                            <div class="form-group row">
                                <label for="dob" class="col-sm-4 form-control-label">Insured amount </label>
                                <div class="col-sm-4">
                                    <input type="varchar" maxlength="10" class="form-control" name="amount" id="amount">
                                </div>
                            </div>  <!--End row -->
                            <div class="form-group row">
                                <label for="" class="col-sm-4 form-control-label"></label>
                                <div class="col-sm-8">
                                    {#<button type="button" value="Submit" class="btn btn-primary">Submit</button>#}
                                    {#<button type="button" onclick="load_statement()" value="Submit" class="btn btn-primary">Submit</button>#}
                                    <input type="Submit"value="Submit" class="btn btn-primary">
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div> <!--End policy box-->
            <div class="col-md-3">
                <div class="feature">
                </div>
            </div>
        </div> <!-- .row -->
        <div class="row">
            <div class ="statement-details "></div>
        </div>
    </div> <!-- .container -->
    </div>
</main>


<script type='text/javascript'>
    $("#statement").submit(function(event) {
        event.preventDefault();
        var $form = $( this ),
                url = $form.attr( 'action' );
        data =  { "id": $('#id').val(), "amount": $('#amount').val() };

        $.ajax({
            url: "http://172.31.99.51/filic_api/policy/statement",
            type: 'POST',
            dataType: 'json',
            data: data,
            crossDomain: true,
            success: function (data, textStatus, xhr) {
                //console.log(data);
               // alert(typeof(data))

                for (i=0; i < data.policy.length; i++){
                    $x = data.policy[i].STATUS;
                    if ($x == 1){$status = 'Inforce';}
                    else if($x == 2){$status = 'Special Revival';}
                    else if($x == 3){$status = 'Ordinary Revival';}
                    else if($x == 4){$status = 'Survival Benefit';}
                    else if($x == 5){$status = 'Paidup';}
                    else if($x == 6){$status = 'Dath claim';}
                    else if($x == 7){$status = 'Suspended';}
                    else if($x == 8){$status = 'Lapse';}
                    else if($x == 9){$status = 'Surrender';}
                    else if($x == 10){$status = 'Refund';}
                    else if($x == 11){$status = 'Transfer';}
                    else if($x == 12){$status = 'Maturity';}


                    if (data.type ==1){
                       if (i==0){
                           $(".statement-details").html(
                                   "<div class='statHead'>" +
                                           "<h4>EKOK BIMA POLICY STATEMENT </h4>" +
                                           "<h5> SUMMARY INFORMATION </h5>" +
                                           "</div>" +
                                           "<table class='table'> " +
                                           "<tbody>" +
                                           "<tr>" +
                                           "<td>POLICY NO: </td>" +
                                           "<td>" + data.policy[i].POLICY_NO + "</td> " +
                                           "<td>PROPOSAL NO: </td>" +
                                           "<td>" + data.policy[i].PROPOSAL_N + "</td>" +
                                           "</tr> " +
                                           "<tr>" +
                                           "<td>POLICY HOLDER NAME: </td>" +
                                           "<td>" + data.policy[i].PROPOSER + "</td>" +
                                           "<td>AGE : </td>" +
                                           "<td>" + data.policy[i].AGE + " Years</td>" +
                                           "</tr> " +
                                           "<tr>" +
                                           "<td>SUM ASSURED: </td>" +
                                           "<td>" + data.policy[i].SUM_INSURE + "</td>" +
                                           "<td>STATUS : </td>" +
                                           "<td>" + $status + "</td>" +
                                           "</tr> " +
                                           "<tr>" +
                                           "<td>COMM. DATE: </td>" +
                                           "<td>" + data.policy[i].RISKDATE + "</td>" +
                                           "<td>MATURITY DATE : </td>" +
                                           "<td>" + data.policy[i].MATURITY + "</td>" +
                                           "</tr> " +
                                           "<tr>" +
                                           "<td>NEXT DUE DATE: </td>" +
                                           "<td>" + data.policy[i].NEXTPREM + "</td>" +
                                           "<td>TOTAL PAID: </td>" +
                                           "<td>" + data.policy[i].TOTPAID + "</td>" +
                                           "</tr> " +
                                           "<tbody> " +
                                           "</table>" +
                                           "<div class='statHead'>" +
                                           "<h5> PREMIUM PAYMENTS PARTICULARS </h5>" +
                                           "</div>" +
                                           "<table class='table'><tbody id = 'premium-detail'>" +
                                           "<tr><td>INSTALL NO.</td><td>DUE DATE</td><td>NEXT DATE</td><td>PR-BM NO.</td><td>PR DATE</td><td>PREMIUM</td></tr>" +
                                           "<tr>" +
                                           "<td>" + data.policy[i].INSTALNO + "</td> " +
                                           "<td>" + data.policy[i].LASTPAID + "</td>" +
                                           "<td>" + data.policy[i].NEXTPREM + "</td> " +
                                           "<td>" + data.policy[i].PRBMNO + "</td>" +
                                           "<td>" + data.policy[i].PRBMDATE + "</td> " +
                                           "<td>" + data.policy[i].AMOUNT + "</td>" +
                                           "</tr> "+
                                           "<tbody></table>"
                           );
                       }else{
                           $("#premium-detail").append(
                                   "<tr>" +
                                           "<td>" + data.policy[i].INSTALNO + "</td> " +
                                           "<td>" + data.policy[i].LASTPAID + "</td>" +
                                           "<td>" + data.policy[i].NEXTPREM + "</td> " +
                                           "<td>" + data.policy[i].PRBMNO + "</td>" +
                                           "<td>" + data.policy[i].PRBMDATE + "</td> " +
                                           "<td>" + data.policy[i].AMOUNT + "</td>" +
                                           "</tr> "
                           );
                       }
                    }
                }
                if (data.type ==0){
                    $(".statement-details").html(
                          "<div class='statHead'>" +
                           "<h4>EKOK BIMA POLICY STATEMENT </h4>" +
                           "<h5> SUMMARY INFORMATION </h5>" +
                           "</div>" +
                                  "<table class='table'> " +
                                    "<tbody>" +
                                  "<tr>" +
                                  "<td>Policy Type: </td>" +
                                  "<td>" + data.type + "</td> " +
                                  "<td>IP: </td>" +
                                  "<td>" + data.ip + "</td>" +
                                  "</tr> " +

                                        "<tr>" +
                                          "<td>POLICY NO: </td>" +
                                          "<td>" + data.policy[0].POLICY_NO + "</td> " +
                                          "<td>PROPOSAL NO: </td>" +
                                          "<td>" + data.PROPOSAL_N + "</td>" +
                                        "</tr> " +
                                        "<tr>" +
                                          "<td>POLICY HOLDER NAME: </td>" +
                                          "<td>" + data.PROPOSER + "</td>" +
                                          "<td>SEX : </td>" +
                                          "<td>" + data.SEX + "</td>" +
                                        "</tr> " +
                                        "<tr>" +
                                          "<td>SUM ASSURED: </td>" +
                                          "<td>" + data.SUM_INSURE + "</td>" +
                                          "<td>STATUS : </td>" +
                                          "<td>" + data.STATUS + "</td>" +
                                        "</tr> " +
                                         "<tr>" +
                                          "<td>COMM. DATE: </td>" +
                                          "<td>" + data.RISKDATE + "</td>" +
                                          "<td>MATURITY DATE : </td>" +
                                          "<td>" + data.MATURITY + "</td>" +
                                         "</tr> " +
                                         "<tr>" +
                                          "<td>NEXT DUE DATE: </td>" +
                                          "<td>" + data.NEXTPREM + "</td>" +
                                          "<td>TOTAL PAID: </td>" +
                                          "<td>" + data.TOTPAID + "</td>" +
                                         "</tr> " +
                                    "<tbody> " +
                                  "</table>"
                    );
                }else if(data.type ==2){
                    $(".statement-details").html(
                            "<div class='statHead'>" +
                                    "<h4>EKOK FDPS POLICY STATEMENT </h4>" +
                                    "<h5> SUMMARY INFORMATION </h5>" +
                                    "</div>" +
                                    "<table class='table'> " +
                                    "<tbody>" +
                                        "<tr>" +
                                            "<td>FDPS NO </td>" +
                                            "<td>" + data.FDPS_NO + "</td> " +
                                            "<td>PROPOSAL NO: </td>" +
                                            "<td>" + data.PRO_NO + "</td>" +
                                        "</tr> " +
                                        "<tr>" +
                                            "<td>FDPS HOLDER NAME </td>" +
                                            "<td>" + data.PROPOSER + "</td> " +
                                            "<td>SEX: </td>" +
                                            "<td>" + data.SEX + "</td>" +
                                        "</tr> " +
                                        "<tr>" +
                                            "<td>SUM ASSURED: </td>" +
                                            "<td> BDT " + data.SUM_INS + "</td> " +
                                            "<td>UNIT: </td>" +
                                            "<td>" + data.UNIT + "</td>" +
                                        "</tr> " +
                                        "<tr>" +
                                            "<td>COMM. DATE: </td>" +
                                            "<td>" + data.RISKDATE + "</td> " +
                                            "<td>MATURITY DATE: </td>" +
                                            "<td>" + data.LAST_INST_DATE + "</td>" +
                                        "</tr> " +
                                        "<tr>" +
                                            "<td>MODE OF PAYMENT: </td>" +
                                            "<td>" + data.INSTMODE + "</td> " +
                                            "<td>BASIC PREMIUM: </td>" +
                                            "<td>" + data.BASIC_PREM + "</td>" +
                                        "</tr> " +
                                    "<tbody> " +
                                    "</table>"
                    );
                }

            },
            error: function (xhr, textStatus, errorThrown) {
                console.log(errorThrown);
            }
        });
    });
</script>
