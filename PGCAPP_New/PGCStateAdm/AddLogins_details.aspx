<%@ Page Title="" Language="C#" MasterPageFile="~/PGCStateAdm/StateAdmSite.Master" AutoEventWireup="true" CodeBehind="AddLogins_details.aspx.cs" Inherits="PGCAPP_New.PGCStateAdm.AddLogins_details" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script src="../javascripts/SHA.js" type="text/javascript"></script>
    <script type="text/javascript">
        const CheckSpecialChar = new RegExp("[@='!$%&*_;:<>?{}~|\\`]");
        const CheckAlphaNumeric = new RegExp("^[a-zA-Z0-9/_,-. ]+$");
        const checkNumerics = new RegExp("[0-9]+$");
        const checkEmail = new RegExp("^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$");
        const checkMobile = new RegExp("^([0-9]{10})$");

        function IsValidPwd(pwd) {
             var expr = /^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[#?!@$%^&*-]).{8,}$/;
             return expr.test(pwd);
        }
       
        function ConfirmToSave() {
            if (document.getElementById("<%=DDL_State.ClientID%>").value == 0) {
                alert("Select State  ..!");
                document.getElementById("<%=DDL_State.ClientID%>").focus();
                return false;
            }
            if (document.getElementById("<%=DDL_District.ClientID%>").value == 0) {
                alert("Select District ..!");
                document.getElementById("<%=DDL_District.ClientID%>").focus();
                return false;
            }

            if (document.getElementById("<%=DDL_Department.ClientID%>").value == 0) {
                alert("Select Department ..!");
                document.getElementById("<%=DDL_Department.ClientID%>").focus();
                return false;
            }
            if (document.getElementById("<%=DDL_Office.ClientID%>").value == 0) {
                alert("Select Office ..!");
                document.getElementById("<%=DDL_Office.ClientID%>").focus();
                return false;
            }
            
            if (document.getElementById("<%=txt_LoginID.ClientID%>").value == "") {
                alert("Enter Login ID. ..!");
                document.getElementById("<%=txt_LoginID.ClientID%>").focus();
                return false;
            }
            if (CheckAlphaNumeric.test(document.getElementById("<%=txt_LoginID.ClientID%>").value) == false) {
                alert("Special Characters are not allowed in Login ID Field. ..!");
                document.getElementById("<%=txt_LoginID.ClientID%>").focus();
                return false;
            }
            if (document.getElementById("<%=txt_PWD.ClientID%>").value == "") {
                alert("Enter Password. ..!");
                document.getElementById("<%=txt_PWD.ClientID%>").focus();
                return false;
            }
            var pwd1 = document.getElementById("<%= txt_PWD.ClientID %>").value
            if (!IsValidPwd(pwd1)) {
              alert("Password Should be minimum 8 Characters and atlest one upper case,one lower case letter, one special character, one digit ..!");
              return false;
            }   
            if (document.getElementById("<%=txt_ConfirmPWD.ClientID%>").value == "") {
                alert("Enter Confirm Password. ..!");
                document.getElementById("<%=txt_ConfirmPWD.ClientID%>").focus();
                return false;
            }
            if (document.getElementById("<%=txt_ConfirmPWD.ClientID%>").value != pwd1) {
                alert("Password and Confirm Password are not matched..!");
                document.getElementById("<%=txt_ConfirmPWD.ClientID%>").focus();
                return false;
            }
           
            if (document.getElementById("<%=txt_OfficerName.ClientID%>").value == "") {
                alert("Enter Officer Name. ..!");
                document.getElementById("<%=txt_OfficerName.ClientID%>").focus();
                return false;
            }
            if (CheckAlphaNumeric.test(document.getElementById("<%=txt_OfficerName.ClientID%>").value) == false) {
                alert("Special Characters are not allowed in  Officer Name Field. ..!");
                document.getElementById("<%=txt_OfficerName.ClientID%>").focus();
                return false;
            }
            var mob = document.getElementById("<%=txt_Mobileno.ClientID%>").value;
            if (mob.length != 10) {
                alert("Mobile Numbers must be of 10 digits ..!");
                document.getElementById("<%=txt_Mobileno.ClientID%>").focus();
                return false;
            }
            if (document.getElementById("<%=txt_Mobileno.ClientID%>").value == "") {
                alert("Mobile Number cannot be empty ..!");
                document.getElementById("<%=txt_Mobileno.ClientID%>").focus();
                return false;
            }
            if (checkMobile.test(document.getElementById("<%=txt_Mobileno.ClientID%>").value) == false) {
                alert("Only 10 Digit Mobile Numbers allowed. ..!");
                document.getElementById("<%=txt_Mobileno.ClientID%>").focus();
                return false;
            }
            if (document.getElementById("<%=txt_EmailID.ClientID%>").value == "") {
                alert("Enter Email ID ..!");
                document.getElementById("<%=txt_EmailID.ClientID%>").focus();
                return false;
            }
            if (checkEmail.test(document.getElementById("<%=txt_EmailID.ClientID%>").value) == false) {
                alert("Check Email ID ..!");
                document.getElementById("<%=txt_EmailID.ClientID%>").focus();
                return false;
            }
            if (document.getElementById("<%=DDL_Role.ClientID%>").value == 0) {
                alert("Select Role ..!");
                document.getElementById("<%=DDL_Role.ClientID%>").focus();
                return false;
            }
            
            document.getElementById("<%= txt_PWD.ClientID %>").value = SHA512(document.getElementById("<%= txt_PWD.ClientID %>").value);
            document.getElementById("<%= txt_ConfirmPWD.ClientID %>").value = SHA512(document.getElementById("<%= txt_ConfirmPWD.ClientID %>").value);
            var chk = window.confirm("Are you sure to Save this Record.....?")
            if (chk)
                return true;
            else
                return false;
        }

        function ConfirmToUpdate() {
            
            if (document.getElementById("<%=DDL_State.ClientID%>").value == 0) {
                alert("Select State  ..!");
                document.getElementById("<%=DDL_State.ClientID%>").focus();
                return false;
            }
            if (document.getElementById("<%=DDL_District.ClientID%>").value == 0) {
                alert("Select District ..!");
                document.getElementById("<%=DDL_District.ClientID%>").focus();
                return false;
            }

            if (document.getElementById("<%=DDL_Department.ClientID%>").value == 0) {
                alert("Select Department ..!");
                document.getElementById("<%=DDL_Department.ClientID%>").focus();
                return false;
            }
            if (document.getElementById("<%=DDL_Office.ClientID%>").value == 0) {
                alert("Select Office ..!");
                document.getElementById("<%=DDL_Office.ClientID%>").focus();
                return false;
            }
            
            if (document.getElementById("<%=txt_LoginID.ClientID%>").value == "") {
                alert("Enter Login ID. ..!");
                document.getElementById("<%=txt_LoginID.ClientID%>").focus();
                return false;
            }
            if (CheckAlphaNumeric.test(document.getElementById("<%=txt_LoginID.ClientID%>").value) == false) {
                alert("Special Characters are not allowed in Login ID Field. ..!");
                document.getElementById("<%=txt_LoginID.ClientID%>").focus();
                return false;
            }
                         
            if (document.getElementById("<%=txt_OfficerName.ClientID%>").value == "") {
                alert("Enter Officer Name. ..!");
                document.getElementById("<%=txt_OfficerName.ClientID%>").focus();
                return false;
            }
            if (CheckAlphaNumeric.test(document.getElementById("<%=txt_OfficerName.ClientID%>").value) == false) {
                alert("Special Characters are not allowed in  Officer Name Field. ..!");
                document.getElementById("<%=txt_OfficerName.ClientID%>").focus();
                return false;
            }
            var mob = document.getElementById("<%=txt_Mobileno.ClientID%>").value;
            if (mob.length != 10) {
                alert("Mobile Numbers must be of 10 digits ..!");
                document.getElementById("<%=txt_Mobileno.ClientID%>").focus();
                return false;
            }
            if (document.getElementById("<%=txt_Mobileno.ClientID%>").value == "") {
                alert("Mobile Number cannot be empty ..!");
                document.getElementById("<%=txt_Mobileno.ClientID%>").focus();
                return false;
            }
            if (checkMobile.test(document.getElementById("<%=txt_Mobileno.ClientID%>").value) == false) {
                alert("Only 10 Digit Mobile Numbers allowed. ..!");
                document.getElementById("<%=txt_Mobileno.ClientID%>").focus();
                return false;
            }
            if (document.getElementById("<%=txt_EmailID.ClientID%>").value == "") {
                alert("Enter Email ID ..!");
                document.getElementById("<%=txt_EmailID.ClientID%>").focus();
                return false;
            }
            if (checkEmail.test(document.getElementById("<%=txt_EmailID.ClientID%>").value) == false) {
                alert("Check Email ID ..!");
                document.getElementById("<%=txt_EmailID.ClientID%>").focus();
                return false;
            }
            if (document.getElementById("<%=DDL_Role.ClientID%>").value == 0) {
                alert("Select Role ..!");
                document.getElementById("<%=DDL_Role.ClientID%>").focus();
                return false;
            }
            var chk = window.confirm("Are you sure to Update this Record.....?")
            if (chk)
                return true;
            else
                return false;
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" ScriptMode="Release">
    </asp:ScriptManager>

    <asp:UpdateProgress ID="updProgress" AssociatedUpdatePanelID="UpdatePanel1" runat="server">
        <ProgressTemplate>
            <div>
                <center> <img alt="progress" src="../Imgs/waiting.gif" height="40"/>         Processing...</center>
            </div>
        </ProgressTemplate>
    </asp:UpdateProgress>

    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>

            <div class="container">
                <div class="row">
                    <div class="col-md-9 mx-auto">
                        <br />
                        <asp:Panel ID="Panel2" runat="server">
                            <div class="card">
                                <div class="card-header">
                                    <h5>Add Login Details</h5>
                                    <asp:HiddenField ID="hidCSRF" runat="server" />

                                </div>
                                <div class="card-body">

                                    <div class="row">
                                        <div class="col-6">
                                            <asp:Label ID="Label2" runat="server" Text="State/ ರಾಜ್ಯ:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:DropDownList ID="DDL_State" CssClass="form-control" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource1" DataTextField="State_name_Eng" DataValueField="State_code" ValidationGroup="VGroup3"></asp:DropDownList>
                                                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="State_Combo_Qry" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="DDL_State" Display="None" ErrorMessage="Select State" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator4_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator4_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator4">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>
                                        <div class="col-6">
                                            <asp:Label ID="Label3" runat="server" Text="District/ ಜಿಲ್ಲೆ:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:DropDownList ID="DDL_District" CssClass="form-control" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource2" DataTextField="district_name_Eng" DataValueField="district_code" ValidationGroup="VGroup3"></asp:DropDownList>
                                                <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="District_Combo_Qry" SelectCommandType="StoredProcedure">
                                                    <SelectParameters>
                                                        <asp:ControlParameter ControlID="DDL_State" DefaultValue="0" Name="Scode" PropertyName="SelectedValue" Type="String" />
                                                    </SelectParameters>
                                                </asp:SqlDataSource>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="DDL_District" Display="None" ErrorMessage="Select District" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator5_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator5_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator5">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>

                                    </div>

                                    <div class="row">
                                        <div class="col-6">
                                            <asp:Label ID="Label1" runat="server" Text="Department/ ಇಲಾಖೆ:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">

                                                <asp:DropDownList ID="DDL_Department" CssClass="form-control" runat="server" AutoPostBack="True" ValidationGroup="VGroup3" DataSourceID="SqlDataSource4" DataTextField="Dept_name_eng" DataValueField="Dept_code"></asp:DropDownList>
                                                <asp:SqlDataSource ID="SqlDataSource4" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="Dept_Combo_Qry_forAdmin" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator11" runat="server" ErrorMessage="Select Department" ControlToValidate="DDL_Department" Display="None" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator11_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator11_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator11">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>
                                        <div class="col-6">
                                            <asp:Label ID="Label7" runat="server" Text="Office/ ಕಚೇರಿ:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:DropDownList ID="DDL_Office" CssClass="form-control" runat="server" AutoPostBack="True" ValidationGroup="VGroup3" DataSourceID="SqlDataSource6" DataTextField="Office_name_eng" DataValueField="office_code" OnSelectedIndexChanged="DDL_Office_SelectedIndexChanged"></asp:DropDownList>
                                                <asp:SqlDataSource ID="SqlDataSource6" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="Office_Combo_Qry" SelectCommandType="StoredProcedure">
                                                    <SelectParameters>
                                                        <asp:ControlParameter ControlID="DDL_State" DefaultValue="0" Name="Scode" PropertyName="SelectedValue" Type="String" />
                                                        <asp:ControlParameter ControlID="DDL_District" DefaultValue="0" Name="Dcode" PropertyName="SelectedValue" Type="String" />
                                                        <asp:ControlParameter ControlID="DDL_Department" DefaultValue="0" Name="Dept_Code" PropertyName="SelectedValue" Type="Int16" />
                                                    </SelectParameters>
                                                </asp:SqlDataSource>

                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="DDL_Office" Display="None" ErrorMessage="Select Office" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>

                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator3_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator3_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator3">
                                                </ajaxToolkit:ValidatorCalloutExtender>

                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-6">
                                            <asp:Label ID="Label5" runat="server" Text="Taluk/ ತಾಲ್ಲೂಕು:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:DropDownList ID="DDL_Taluk" CssClass="form-control" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource3" DataTextField="taluk_name_eng" DataValueField="taluk_code" ValidationGroup="VGroup3"></asp:DropDownList>
                                                <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="Taluk_Combo_Qry" SelectCommandType="StoredProcedure">
                                                    <SelectParameters>
                                                        <asp:ControlParameter ControlID="DDL_State" DefaultValue="0" Name="Scode" PropertyName="SelectedValue" Type="String" />
                                                        <asp:ControlParameter ControlID="DDL_District" DefaultValue="0" Name="dcode" PropertyName="SelectedValue" Type="String" />
                                                    </SelectParameters>
                                                </asp:SqlDataSource>
                                                <%--<asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="DDL_Taluk" Display="None" ErrorMessage="Select Taluk" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator6_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator6_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator6">
                                                </ajaxToolkit:ValidatorCalloutExtender>--%>
                                            </div>
                                        </div>

                                        <div class="col-6">
                                            <asp:Label ID="Label10" runat="server" Text="Login ID:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_LoginID" CssClass="form-control" runat="server" AutoCompleteType="Disabled" ValidationGroup="VGroup3"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ControlToValidate="txt_LoginID" Display="None" ErrorMessage="Enter Login ID" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator9_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator9_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator9">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txt_LoginID" Display="None" ErrorMessage="Special Characters not Allowed." ForeColor="Red" SetFocusOnError="True" ValidationExpression="[^@='!$%&amp;*();:&lt;&gt;?/{}~|\\`]+$" ValidationGroup="VGroup3"></asp:RegularExpressionValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RegularExpressionValidator2_ValidatorCalloutExtender" runat="server" BehaviorID="RegularExpressionValidator2_ValidatorCalloutExtender" TargetControlID="RegularExpressionValidator2">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row pb-0">
                                        
                                        <div class="col-6">
                                            <asp:Label ID="Label17" runat="server" Text="Password:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_PWD" CssClass="form-control" runat="server" AutoCompleteType="Disabled" ValidationGroup="VGroup3" TextMode="Password"></asp:TextBox>
                                                <%--<asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server" ControlToValidate="txt_PWD" Display="None" ErrorMessage="Enter Password" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator10_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator10_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator10">
                                                </ajaxToolkit:ValidatorCalloutExtender>--%>
                                                <%--<asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="txt_PWD" Display="None" ErrorMessage="Special Characters not Allowed." ForeColor="Red" SetFocusOnError="True" ValidationExpression="[^@='!$%&amp;*()_;:&lt;&gt;?/{}~|\\`]+$" ValidationGroup="VGroup3"></asp:RegularExpressionValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RegularExpressionValidator3_ValidatorCalloutExtender" runat="server" BehaviorID="RegularExpressionValidator3_ValidatorCalloutExtender" TargetControlID="RegularExpressionValidator3">
                                                </ajaxToolkit:ValidatorCalloutExtender>--%>
                                            </div>
                                        </div>
                                        <div class="col-6">
                                           <asp:Label ID="Label11" runat="server" Text="Confirm Password:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_ConfirmPWD" CssClass="form-control" runat="server" AutoCompleteType="Disabled" ValidationGroup="VGroup3" TextMode="Password"></asp:TextBox>
                                                
                                            </div>
                                        </div>
                                    </div>
                                    <label style="font-size: 9pt; font-family: Arial; color: red; padding:0">
                                        Password Should be minimum 8 Characters and atleast have one upper case,one lower case letter, one special character, one digit
                                    </label>
                                            <%--<span style="font-size: 9pt; font-family: Arial; color: red">
                                                <br />Password Should be minimum 8 Characters and atleast one upper case,one lower case letter, one special character, one digit
                                            </span>
                                     --%>


                                    <div class="row pt-0">
                                        <div class="col-6">
                                            <asp:Label ID="Label4" runat="server" Text="Officer Name:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_OfficerName" CssClass="form-control" runat="server" AutoCompleteType="Disabled" ValidationGroup="VGroup3"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txt_OfficerName" Display="None" ErrorMessage="Enter Officer Name" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator1_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator1_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator1">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txt_OfficerName" Display="None" ErrorMessage="Special Characters not Allowed." ForeColor="Red" SetFocusOnError="True" ValidationExpression="[^@='!$%&amp;*()_;:&lt;&gt;?/{}~|\\`]+$" ValidationGroup="VGroup3"></asp:RegularExpressionValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RegularExpressionValidator1_ValidatorCalloutExtender" runat="server" BehaviorID="RegularExpressionValidator1_ValidatorCalloutExtender" TargetControlID="RegularExpressionValidator1">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>
                                        <div class="col-6">
                                            <asp:Label ID="Label6" runat="server" Text="Mobile No:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_Mobileno" CssClass="form-control" runat="server" AutoCompleteType="Disabled" ValidationGroup="VGroup3" TextMode="Number"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txt_Mobileno" Display="None" ErrorMessage="Enter Mobile No." ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator2_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator2_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator2">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator4" runat="server" ControlToValidate="txt_Mobileno" Display="None" ErrorMessage="Enter 10-Digit Mobile No." ForeColor="Red" SetFocusOnError="True" ValidationExpression="\d{10}" ValidationGroup="VGroup3"></asp:RegularExpressionValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RegularExpressionValidator4_ValidatorCalloutExtender" runat="server" BehaviorID="RegularExpressionValidator4_ValidatorCalloutExtender" TargetControlID="RegularExpressionValidator4">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-6">
                                            <asp:Label ID="Label8" runat="server" Text="Email ID:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_EmailID" CssClass="form-control" runat="server" AutoCompleteType="Disabled" ValidationGroup="VGroup3"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="txt_EmailID" Display="None" ErrorMessage="Enter Email ID" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator7_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator7_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator7">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="txt_EmailID" Display="None" ErrorMessage="Check Email ID" ForeColor="Red" SetFocusOnError="True" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ValidationGroup="VGroup3"></asp:RegularExpressionValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RegularExpressionValidator3_ValidatorCalloutExtender" runat="server" BehaviorID="RegularExpressionValidator3_ValidatorCalloutExtender" TargetControlID="RegularExpressionValidator3">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>

                                        <div class="col-6">
                                            <asp:Label ID="Label9" runat="server" Text="Type of User:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:DropDownList ID="DDL_Role" CssClass="form-control" runat="server" ValidationGroup="VGroup3" DataSourceID="SqlDataSource5" DataTextField="usertype_name" DataValueField="usertype_code"></asp:DropDownList>
                                                <asp:SqlDataSource ID="SqlDataSource5" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="UserType_Combo_Qry" SelectCommandType="StoredProcedure">
                                                    <SelectParameters>
                                                        <asp:SessionParameter DefaultValue="0" Name="utype" SessionField="Utype" Type="Int16" />
                                                    </SelectParameters>
                                                </asp:SqlDataSource>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ControlToValidate="DDL_Role" Display="None" ErrorMessage="Select Role" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator8_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator8_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator8">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>
                                    </div>



                                    <div class="row">
                                        <div class="col-2">
                                        </div>
                                        <div class="col-2">
                                            <asp:Button ID="Cmd_Save" CssClass="btn btn-secondary btn-block btn-lg" runat="server" Text="Save" ValidationGroup="VGroup3" OnClick="Cmd_Save_Click" OnClientClick="return ConfirmToSave();" />
                                        </div>
                                        <div class="col-2">
                                            <asp:Button ID="Cmd_Update" CssClass="btn btn-secondary btn-block btn-lg" runat="server" Text="Update" ValidationGroup="VGroup3" OnClick="Cmd_Update_Click" OnClientClick=" return ConfirmToUpdate();" />
                                        </div>
                                        <div class="col-2">
                                            <asp:Button ID="Cmd_Clear" CssClass="btn btn-secondary btn-block btn-lg" runat="server" Text="Clear" ValidationGroup="VGroup4" OnClick="Cmd_Clear_Click"/>
                                        </div>
                                        <div class="col-2">
                                            <asp:Button ID="Cmd_Close" CssClass="btn btn-secondary btn-block btn-lg" runat="server" Text="Close" ValidationGroup="VGroup4" OnClick="Cmd_Close_Click"/>
                                        </div>
                                        <div class="col-2">
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-12">
                                        </div>
                                    </div>
                                    <br />
                                    <div class="row">
                                        <div class="col-sm-12 overflow-auto">
                                            <div class="form-group">
                                                <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AutoGenerateColumns="False" CellPadding="4" DataSourceID="SqlDataSource7" ForeColor="#333333" GridLines="None" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
                                                    <RowStyle BackColor="#E3EAEB" />
                                                    <Columns>
                                                        <asp:CommandField ShowSelectButton="True" />
                                                        <asp:BoundField DataField="State Code" HeaderText="State Code" SortExpression="State Code" />
                                                        <asp:BoundField DataField="Dist Code" HeaderText="Dist Code" SortExpression="Dist Code" />
                                                        <asp:BoundField DataField="Taluk COde" HeaderText="Taluk COde" SortExpression="Taluk COde" />
                                                        <asp:BoundField DataField="Dept Code" HeaderText="Dept Code" SortExpression="Dept Code" />
                                                        <asp:BoundField DataField="Office Code" HeaderText="Office Code" SortExpression="Office Code" />
                                                        <asp:BoundField DataField="Login ID" HeaderText="Login ID" SortExpression="Login ID"></asp:BoundField>
                                                        <asp:BoundField DataField="Off Name" HeaderText="Off Name"
                                                            SortExpression="Off Name"></asp:BoundField>
                                                        <asp:BoundField DataField="Mobile NO" HeaderText="Mobile NO"
                                                            SortExpression="Mobile NO"></asp:BoundField>
                                                        <asp:BoundField DataField="Email ID" HeaderText="Email ID"
                                                            SortExpression="Email ID" />
                                                        <asp:BoundField DataField="Type of User" HeaderText="Type of User"
                                                            SortExpression="Type of User"></asp:BoundField>
                                                        <asp:BoundField DataField="Status" HeaderText="Status"
                                                            SortExpression="Status" />
                                                        <asp:BoundField DataField="Date of Creation" HeaderText="Date of Creation"
                                                            SortExpression="Date of Creation" ReadOnly="True" />
                                                        <asp:BoundField DataField="Date of Freeze" HeaderText="Date of Freeze" ReadOnly="True"
                                                            SortExpression="Date of Freeze" />
                                                        <asp:BoundField DataField="Created By" HeaderText="Created By"
                                                            SortExpression="Created By" />
                                                        <asp:BoundField DataField="Date of Modification"
                                                            HeaderText="Date of Modification" SortExpression="Date of Modification"
                                                            ReadOnly="True"></asp:BoundField>
                                                    </Columns>
                                                    <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                                                    <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                                                    <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                                                    <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                                                    <EditRowStyle BackColor="#7C6F57" />
                                                    <AlternatingRowStyle BackColor="White" />
                                                </asp:GridView>
                                                <asp:SqlDataSource ID="SqlDataSource7" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                                                    SelectCommand="Login_Grid_Qry" SelectCommandType="StoredProcedure">
                                                    <SelectParameters>
                                                        <asp:ControlParameter ControlID="DDL_State" DefaultValue="15" Name="Scode" PropertyName="SelectedValue"
                                                            Type="String" />
                                                        <asp:ControlParameter ControlID="DDL_District" DefaultValue="0" Name="DCode" PropertyName="SelectedValue"
                                                            Type="String" />
                                                        <asp:ControlParameter ControlID="DDL_Department" DefaultValue="0" Name="Dept_Code" PropertyName="SelectedValue"
                                                            Type="Int16" />
                                                        <asp:ControlParameter ControlID="DDL_Office" DefaultValue="0" Name="Office_Code" PropertyName="SelectedValue"
                                                            Type="Int16" />
                                                    </SelectParameters>
                                                </asp:SqlDataSource>
                                            </div>

                                        </div>
                                    </div>

                                </div>
                            </div>
                        </asp:Panel>


                        <br />
                    </div>
                </div>
            </div>

        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="Cmd_Save" />
            <asp:PostBackTrigger ControlID="Cmd_Update" />
        </Triggers>
    </asp:UpdatePanel>


</asp:Content>
