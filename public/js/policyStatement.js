$("#statement").submit(function(event) {
    event.preventDefault();
    var $form = $( this ),
        url = $form.attr( 'action' );
    data =  { "id": $('#policyid').val(), "amount": $('#amount').val() };

    $.ajax({
        url: "http://172.17.11.90/filic_api/policy/statement",
        type: 'POST',
        dataType: 'json',
        data: data,
        crossDomain: true,
        success: function (data, textStatus, xhr) {
            //console.log(data);
            //alert(typeof(data))

            if (data.policy == false){
                $(".statement-details").html("<h5 class ='text-center'> Policy number not found. </h5>")
            }else{
                for (i=0; i < data.policy.length; i++){
                    if (data.type ==1){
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

                        if (i==0){
                            $(".statement-details").html(
                                "<div>" +
                                    "<h4 class ='text-center'>FAREAST ISLAMI LIFE INSURANCE CO. LTD. </h4>" +
                                    "<h4 class ='text-center'>EKOK BIMA POLICY STATEMENT </h4>" +
                                    "<h5 class ='text-center'> SUMMARY INFORMATION </h5>" +
                                    "</div>" +
                                    "<div class = 'row inline-block'> <div class ='col-md-1'></div><div class ='col-md-10'>" +
                                    "<div class='col-xs-6 col-md-2'>POLICY NO : </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].POLICY_NO +"</div>" +
                                    "<div class='col-xs-6 col-md-2'>PROPOSAL NO : </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].PROPOSAL_N +"</div>" +
                                    "<div class='col-xs-6 col-md-2'>HOLDER NAME : </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].PROPOSER +"</div>" +
                                    "<div class='col-xs-6 col-md-2'>AGE: </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].AGE +" Years</div>" +
                                    "<div class='col-xs-6 col-md-2'>SUM ASSURED : </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].SUM_INSURE.toString().replace(/(\d)(?=(\d\d\d)+(?!\d))/g, "$1,") +" TK</div>" +
                                    "<div class='col-xs-6 col-md-2'>TOTAL PAID : </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].TOTPAID.toString().replace(/(\d)(?=(\d\d\d)+(?!\d))/g, "$1,") +" TK</div>" +
                                    "<div class='col-xs-6 col-md-2'>COMM. DATE : </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].RISKDATE +"</div>" +
                                    "<div class='col-xs-6 col-md-2'>MATURITY DATE : </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].MATURITY +"</div>" +
                                    "<div class='col-xs-6 col-md-2'>STATUS:</div>" +
                                    "<div class='col-xs-6 col-md-4'>" + $status +"</div>" +
                                    "</div><div class ='col-md-1'></div></div>" +

                                    "<div>" +
                                    "<h5 class ='text-center'> PREMIUM PAYMENTS PARTICULARS </h5>" +
                                    "</div>" +
                                    "<div id ='premium-details' class ='row'><div class ='col-md-1'></div><div class ='col-md-10'><table class='table col-md-12 table-bordered table-striped table-condensed cf'><thead class='cf'><tr><th>INSTALL NO.</th><th>DUE DATE</th><th>NEXT DATE</th><th>PR-BM NO.</th><th>PR DATE</th><th>PREMIUM</th></tr></thead><tbody id = 'premium-detail'>" +
                                    "<tr>" +
                                    "<td data-title='INSTALL NO.'>" + data.policy[i].INSTALNO + "</td> " +
                                    "<td data-title='DUE DATE'>" + data.policy[i].LASTPAID + "</td>" +
                                    "<td data-title='NEXT DATE'>" + data.policy[i].NEXTPREM + "</td> " +
                                    "<td data-title='PR-BM NO.'>" + data.policy[i].PRBMNO + "</td>" +
                                    "<td data-title='PR DATE'>" + data.policy[i].PRBMDATE + "</td> " +
                                    "<td data-title='PREMIUM'>" + data.policy[i].AMOUNT.toString().replace(/(\d)(?=(\d\d\d)+(?!\d))/g, "$1,") + " TK</td>" +
                                    "</tr> "+
                                    "<tbody></table> </div><div class ='col-md-1'></div></div>"
                            );
                        }else{
                            $("#premium-detail").append(
                                "<tr>" +
                                    "<td data-title='INSTALL NO.'>" + data.policy[i].INSTALNO + "</td> " +
                                    "<td data-title='DUE DATE'>" + data.policy[i].LASTPAID + "</td>" +
                                    "<td data-title='NEXT DATE'>" + data.policy[i].NEXTPREM + "</td> " +
                                    "<td data-title='PR-BM NO.'>" + data.policy[i].PRBMNO + "</td>" +
                                    "<td data-title='PR DATE'>" + data.policy[i].PRBMDATE + "</td> " +
                                    "<td data-title='PREMIUM'>" + data.policy[i].AMOUNT.toString().replace(/(\d)(?=(\d\d\d)+(?!\d))/g, "$1,") + " TK</td>" +
                                    "</tr> "
                            );
                        }
                    }else if(data.type ==2){
                        $i = i + 1;
                        //$totalPaid = $totalPaid + data.policy[i].PR_AMT;
                        $mode = data.policy[i].INSTMODE;
                        if ($mode == 1){$mode = 'Yearly';}
                        else if($mode == 2){$mode = 'Half Yearly';}
                        else if($mode == 3){$mode = 'Quarterly';}
                        else if($mode == 4){$mode = 'Single';}
                        else if($mode == 5){$mode = 'Monthly';}
                        if (i==0){
                            $(".statement-details").html(
                                "<div>" +
                                    "<h4 class ='text-center'>FAREAST ISLAMI LIFE INSURANCE CO. LTD. </h4>" +
                                    "<h4 class ='text-center'>EKOK FDPS POLICY STATEMENT </h4>" +
                                    "<h5 class ='text-center'> SUMMARY INFORMATION </h5>" +
                                    "</div>" +
                                    "<div class = 'row inline-block'> <div class ='col-md-1'></div><div class ='col-md-10'>" +
                                    "<div class='col-xs-6 col-md-2'>FDPS NO : </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].FDPS_NO +"</div>" +
                                    "<div class='col-xs-6 col-md-2'>PROPOSAL NO : </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].PRO_NO +"</div>" +
                                    "<div class='col-xs-6 col-md-2'>HOLDER NAME : </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].PROPOSER +"</div>" +
                                    "<div class='col-xs-6 col-md-2'>AGE: </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].AGE +" Years</div>" +
                                    "<div class='col-xs-6 col-md-2'>SUM ASSURED : </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].SUM_INS.toString().replace(/(\d)(?=(\d\d\d)+(?!\d))/g, "$1,") +" TK</div>" +
                                    "<div class='col-xs-6 col-md-2'>TOTAL PAID: </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].PR_AMT.toString().replace(/(\d)(?=(\d\d\d)+(?!\d))/g, "$1,") +" TK</div>" +
                                    "<div class='col-xs-6 col-md-2'>COMM. DATE : </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].RISKDATE +"</div>" +
                                    "<div class='col-xs-6 col-md-2'>MATURITY DATE : </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].LAST_INST_DATE +"</div>" +
                                    "<div class='col-xs-6 col-md-2'>UNIT:</div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].UNIT +" Units</div>" +
                                    "<div class='col-xs-6 col-md-2'>RATE:</div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].RATE +" Tk/Unit</div>" +
                                    "<div class='col-xs-6 col-md-2'>MODE OF PAYMENT:</div>" +
                                    "<div class='col-xs-6 col-md-4'>" + $mode +"</div>" +
                                    "</div><div class ='col-md-1'></div></div>" +

                                    "<div>" +
                                    "<h5 class ='text-center'> PREMIUM PAYMENTS PARTICULARS </h5>" +
                                    "</div>" +
                                    "<div id ='premium-details' class ='row'><div class ='col-md-1'></div><div class ='col-md-10'><table class='table col-md-12 table-bordered table-striped table-condensed cf'><thead class='cf'><tr><th>SL NO.</th><th>DUE DATE</th><th>OR NO</th><th>OR DATE</th><th>PR NO.</th><th>PR DATE</th><th>PREMIUM</th></tr></thead><tbody id = 'premium-detail'>" +
                                    "<tr>" +
                                    "<td data-title='INSTALL NO.'>" + $i + "</td> " +
                                    "<td data-title='DUE DATE'>" + data.policy[i].LAST_PAY_DATE + "</td>" +
                                    "<td data-title='OR NO'>" + data.policy[i].ORNO + "</td> " +
                                    "<td data-title='OR DATE'>" + data.policy[i].OR_DATE + "</td>" +
                                    "<td data-title='PR NO'>" + data.policy[i].PR_NO + "</td> " +
                                    "<td data-title='PR DATE'>" + data.policy[i].PR_DATE + "</td>" +
                                    "<td data-title='PREMIUM'>" + data.policy[i].PR_AMT + "</td>" +
                                    "</tr> "+
                                    "<tbody></table> </div><div class ='col-md-1'></div></div>"
                            );
                        }else{
                            $("#premium-detail").append(
                                "<tr>" +
                                    "<td data-title='INSTALL NO.'>" + $i + "</td> " +
                                    "<td data-title='DUE DATE'>" + data.policy[i].LAST_PAY_DATE + "</td>" +
                                    "<td data-title='OR NO'>" + data.policy[i].ORNO + "</td> " +
                                    "<td data-title='OR DATE'>" + data.policy[i].OR_DATE + "</td>" +
                                    "<td data-title='PR NO'>" + data.policy[i].PR_NO + "</td> " +
                                    "<td data-title='PR DATE'>" + data.policy[i].PR_DATE + "</td>" +
                                    "<td data-title='PREMIUM'>" + data.policy[i].PR_AMT + "</td>" +
                                    "</tr> "
                            );
                        }
                    }else if(data.type ==3){
                        $i = i + 1;
                        $mode = data.policy[i].INSTMODE;
                        if ($mode == 1){$mode = 'Yearly';}
                        else if($mode == 2){$mode = 'Half Yearly';}
                        else if($mode == 3){$mode = 'Quarterly';}
                        else if($mode == 4){$mode = 'Single';}
                        else if($mode == 5){$mode = 'Monthly';}
                        if (i==0){
                            $(".statement-details").html(
                                "<div>" +
                                    "<h4 class ='text-center'>FAREAST ISLAMI LIFE INSURANCE CO. LTD. </h4>" +
                                    "<h4 class ='text-center'>SARBOJONIN EKOK BIMA POLICY STATEMENT </h4>" +
                                    "<h5 class ='text-center'> SUMMARY INFORMATION </h5>" +
                                    "</div>" +
                                    "<div class = 'row inline-block'> <div class ='col-md-1'></div><div class ='col-md-10'>" +
                                    "<div class='col-xs-6 col-md-2'>POLICY NO : </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].POLICY_NO +"</div>" +
                                    "<div class='col-xs-6 col-md-2'>PROPOSAL NO : </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].PROPOSAL_N +"</div>" +
                                    "<div class='col-xs-6 col-md-2'>HOLDER NAME : </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].PROPOSER +"</div>" +
                                    "<div class='col-xs-6 col-md-2'>AGE: </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].AGE +" Years</div>" +
                                    "<div class='col-xs-6 col-md-2'>SUM ASSURED : </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].SUM_INSURE.toString().replace(/(\d)(?=(\d\d\d)+(?!\d))/g, "$1,") +" TK</div>" +
                                    "<div class='col-xs-6 col-md-2'>COMM. DATE : </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].RISKDATE +"</div>" +
                                    "<div class='col-xs-6 col-md-2'>MATURITY DATE : </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].MATURITY +"</div>" +
                                    "</div><div class ='col-md-1'></div></div>" +

                                    "<div>" +
                                    "<h5 class ='text-center'> PREMIUM PAYMENTS PARTICULARS </h5>" +
                                    "</div>" +
                                    "<div id ='premium-details' class ='row'><div class ='col-md-1'></div><div class ='col-md-10'><table class='table col-md-12 table-bordered table-striped table-condensed cf'><thead class='cf'><tr><th>SL NO.</th><th>DUE DATE</th><th>OR NO</th><th>OR DATE</th><th>PR DATE</th><th>PREMIUM</th></tr></thead><tbody id = 'premium-detail'>" +
                                    "<tr>" +
                                    "<td data-title='INSTALL NO.'>" + $i + "</td> " +
                                    "<td data-title='DUE DATE'>" + data.policy[i].NEXTPREM + "</td>" +
                                    "<td data-title='NEXT DATE'>" + data.policy[i].DATE_ + "</td> " +
                                    "<td data-title='PR DATE'>" + data.policy[i].PRBMDATE + "</td> " +
                                    "<td data-title='PREMIUM'>" + data.policy[i].AMOUNT.toString().replace(/(\d)(?=(\d\d\d)+(?!\d))/g, "$1,") + " TK</td>" +
                                    "</tr> "+
                                    "<tbody></table> </div><div class ='col-md-1'></div></div>"
                            );
                        }else{
                            $("#premium-detail").append(
                                "<tr>" +
                                    "<td data-title='INSTALL NO.'>" + $i + "</td> " +
                                    "<td data-title='DUE DATE'>" + data.policy[i].NEXTPREM + "</td>" +
                                    "<td data-title='NEXT DATE'>" + data.policy[i].DATE_ + "</td> " +
                                    "<td data-title='PR DATE'>" + data.policy[i].PRBMDATE + "</td> " +
                                    "<td data-title='PREMIUM'>" + data.policy[i].AMOUNT.toString().replace(/(\d)(?=(\d\d\d)+(?!\d))/g, "$1,") + " TK</td>" +
                                    "</tr> "
                            );
                        }
                    }else if(data.type ==4){
                        $i = i + 1;
                        //$totalPaid = $totalPaid + data.policy[i].PR_AMT;
                        $mode = data.policy[i].INSTMODE;
                        if ($mode == 1){$mode = 'Yearly';}
                        else if($mode == 2){$mode = 'Half Yearly';}
                        else if($mode == 3){$mode = 'Quarterly';}
                        else if($mode == 4){$mode = 'Single';}
                        else if($mode == 5){$mode = 'Monthly';}
                        if (i==0){
                            $(".statement-details").html(
                                "<div>" +
                                    "<h4 class ='text-center'>FAREAST ISLAMI LIFE INSURANCE CO. LTD. </h4>" +
                                    "<h4 class ='text-center'>SARBOJONIN FDPS/MSP POLICY STATEMENT </h4>" +
                                    "<h5 class ='text-center'> SUMMARY INFORMATION </h5>" +
                                    "</div>" +
                                    "<div class = 'row inline-block'> <div class ='col-md-1'></div><div class ='col-md-10'>" +
                                    "<div class='col-xs-6 col-md-2'>POLICY NO : </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].POLICY_NO +"</div>" +
                                    "<div class='col-xs-6 col-md-2'>PROPOSAL NO : </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].PROPOSAL_N +"</div>" +
                                    "<div class='col-xs-6 col-md-2'>HOLDER NAME : </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].PROPOSER +"</div>" +
                                    "<div class='col-xs-6 col-md-2'>AGE: </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].AGE +" Years</div>" +
                                    "<div class='col-xs-6 col-md-2'>SUM ASSURED : </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].SUM_INSURE.toString().replace(/(\d)(?=(\d\d\d)+(?!\d))/g, "$1,") +" TK</div>" +
                                    "<div class='col-xs-6 col-md-2'>LIFE PREMIUM : </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].LIFEPREM.toString().replace(/(\d)(?=(\d\d\d)+(?!\d))/g, "$1,") +" TK</div>" +
                                    "<div class='col-xs-6 col-md-2'>COMM. DATE : </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].DATCOM +"</div>" +
                                    "<div class='col-xs-6 col-md-2'>MATURITY DATE : </div>" +
                                    "<div class='col-xs-6 col-md-4'>" + data.policy[i].MATURITY +"</div>" +
                                    "<div class='col-xs-6 col-md-2'>MODE OF PAYMENT :</div>" +
                                    "<div class='col-xs-6 col-md-4'>" + $mode +"</div>" +
                                    "</div><div class ='col-md-1'></div></div>" +

                                    "<div>" +
                                    "<h5 class ='text-center'> PREMIUM PAYMENTS PARTICULARS </h5>" +
                                    "</div>" +
                                    "<div id ='premium-details' class ='row'><div class ='col-md-1'></div><div class ='col-md-10'><table class='table col-md-12 table-bordered table-striped table-condensed cf'><thead class='cf'><tr><th>SL NO.</th><th>DUE DATE</th><th>OR NO</th><th>OR DATE</th><th>PR NO.</th><th>PR DATE</th><th>PREMIUM</th></tr></thead><tbody id = 'premium-detail'>" +
                                    "<tr>" +
                                    "<td data-title='INSTALL NO.'>" + $i + "</td> " +
                                    "<td data-title='DUE DATE'>" + data.policy[i].NEXTPREM + "</td>" +
                                    "<td data-title='OR NO'>" + data.policy[i].ORNO + "</td> " +
                                    "<td data-title='OR DATE'>" + data.policy[i].OR_DATE + "</td>" +
                                    "<td data-title='PR NO'>" + data.policy[i].PR_NO + "</td> " +
                                    "<td data-title='PR DATE'>" + data.policy[i].PR_DATE + "</td>" +
                                    "<td data-title='PREMIUM'>" + data.policy[i].PR_AMT + "</td>" +
                                    "</tr> "+
                                    "<tbody></table> </div><div class ='col-md-1'></div></div>"
                            );
                        }else{
                            $("#premium-detail").append(
                                "<tr>" +
                                    "<td data-title='INSTALL NO.'>" + $i + "</td> " +
                                    "<td data-title='DUE DATE'>" + data.policy[i].NEXTPREM + "</td>" +
                                    "<td data-title='OR NO'>" + data.policy[i].ORNO + "</td> " +
                                    "<td data-title='OR DATE'>" + data.policy[i].OR_DATE + "</td>" +
                                    "<td data-title='PR NO'>" + data.policy[i].PR_NO + "</td> " +
                                    "<td data-title='PR DATE'>" + data.policy[i].PR_DATE + "</td>" +
                                    "<td data-title='PREMIUM'>" + data.policy[i].PR_AMT + "</td>" +
                                    "</tr> "
                            );
                        }
                    }
                }
            }
        },
        error: function (xhr, textStatus, errorThrown) {
            console.log(errorThrown);
        }
    });
});
