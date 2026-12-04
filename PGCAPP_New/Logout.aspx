<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Logout.aspx.cs" Inherits="PGCAPP_New.Logout" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Session Expires </title>
    <link href="Content/bootstrap.min.css" rel="stylesheet" />
    <link href="css/CustomStylesheet.css" rel="stylesheet" />
    <script src="Scripts/jquery-3.6.0.min.js"></script>
    <script src="Scripts/popper.min.js"></script>
    <script src="Scripts/bootstrap.min.js"></script>
</head>
<body>
    <form id="form1" runat="server">
       <div class="container">
            <div class="row">
                <div class="col-md-6  mx-auto">
                    <br /><br />
                    <div class="card">
                        <div class="card-body">
                            <div class="row">
                                <div class="col text-center">
                                      <br /><img src="Imgs/Alert.png" height="50"/>
                                </div>
                            </div>
                              <div class="row">
                                <div class="col text-center">
                                      <h4>:: Logout ::</h4>
                                    <asp:HiddenField ID="hidCSRF" runat="server" />
                                </div>
                            </div>
                            <div class="row">
                                <div class="col text-center">
                                      <h6><br /><br />Click here to Login Again..!/ ಮತ್ತೆ ಲಾಗಿನ್ ಆಗಲೂ ಇಲ್ಲಿ ಕ್ಲಿಕ್ ಮಾಡಿ <br /> </h6>
                                </div>
                            </div>
                            <br /><br />
                             <div class="row">
                                <div class="col text-center">
                                    <asp:HyperLink ID="HyperLink2" runat="server" CssClass="btn btn-primary btn-block btn-lg"
                                        NavigateUrl="~/Login.aspx">Click here to login Again.</asp:HyperLink>
                                    <br /><br />
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </form>
</body>
</html>

