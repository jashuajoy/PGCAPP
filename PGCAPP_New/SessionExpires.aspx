<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SessionExpires.aspx.cs" Inherits="PGCAPP_New.SessionExpires" %>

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
                                      <h4>:: PGC Session Timeout ::</h4>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col text-center">
                                      <h6><br /><br />Your PGC session is closed due to inactivity for long time / <br /> Invalid page attempt detected. </h6>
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
