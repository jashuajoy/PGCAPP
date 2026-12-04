<%@ Page Title="" Language="C#" MasterPageFile="~/PGCStateAdm/StateAdmSite.Master" AutoEventWireup="true" CodeBehind="AddOffice_details.aspx.cs" Inherits="PGCAPP_New.PGCStateAdm.AddOffice_details" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script type="text/javascript">
        const CheckSpecialChar = new RegExp("[@='!$%&*_;:<>?{}~|\\`]");
        const CheckAlphaNumeric = new RegExp("^[a-zA-Z0-9/_,. ]+$");
        const checkNumerics = new RegExp("[0-9]+$");
        const checkEmail = new RegExp("^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$");
        const checkMobile = new RegExp("^([0-9]{10})$");
        function ConfirmToSave() {
            if (document.getElementById("<%=DDL_State.ClientID%>").value == 0) {
                alert("Select State");
                document.getElementById("<%=DDL_State.ClientID%>").focus();
                return false;
            }
            if (document.getElementById("<%=DDL_District.ClientID%>").value == 0) {
                alert("Select District");
                document.getElementById("<%=DDL_District.ClientID%>").focus();
                return false;
            }
            if (document.getElementById("<%=DDL_Taluk.ClientID%>").value == 0) {
                alert("Select Taluk");
                document.getElementById("<%=DDL_Taluk.ClientID%>").focus();
                return false;
            }
            if (document.getElementById("<%=DDL_Department.ClientID%>").value == 0) {
                alert("Select Department");
                document.getElementById("<%=DDL_Department.ClientID%>").focus();
                return false;
            }
            if (document.getElementById("<%=txt_Oname_Eng.ClientID%>").value == "") {
                alert("Enter Office Name in English.");
                document.getElementById("<%=txt_Oname_Eng.ClientID%>").focus();
                return false;
            }
            if (CheckSpecialChar.test(document.getElementById("<%=txt_Oname_Eng.ClientID%>").value) == true) {
                alert("Special Characters are not allowed in English Office Name Field.");
                document.getElementById("<%=txt_Oname_Eng.ClientID%>").focus();
                return false;
            }
            if (document.getElementById("<%=txt_Oname_Kan.ClientID%>").value == "") {
                alert("Enter Office Name in Kannada.");
                document.getElementById("<%=txt_Oname_Kan.ClientID%>").focus();
                return false;
            }
            if (CheckSpecialChar.test(document.getElementById("<%=txt_Oname_Kan.ClientID%>").value) == true) {
                alert("Special Characters are not allowed in Kannada Office Name Field.");
                document.getElementById("<%=txt_Oname_Kan.ClientID%>").focus();
                return false;
            }
            if (document.getElementById("<%=txt_Address.ClientID%>").value == "") {
                alert("Enter Office Address.");
                document.getElementById("<%=txt_Address.ClientID%>").focus();
                return false;
            }
            if (CheckSpecialChar.test(document.getElementById("<%=txt_Address.ClientID%>").value) == true) {
                alert("Special Characters are not allowed in  Office Name Field.");
                document.getElementById("<%=txt_Address.ClientID%>").focus();
                return false;
            }
            var mob = document.getElementById("<%=txt_Mobileno.ClientID%>").value;
            if ( mob.length!=10)
            {
              alert("Mobile Numbers must be of 10 digits");
              document.getElementById("<%=txt_Mobileno.ClientID%>").focus();
              return false;
             }
            if (document.getElementById("<%=txt_Mobileno.ClientID%>").value=="")
            {
              alert("Mobile Number cannot be empty");
              document.getElementById("<%=txt_Mobileno.ClientID%>").focus();
              return false;
             }
            if (checkMobile.test(document.getElementById("<%=txt_Mobileno.ClientID%>").value) == false)
            {
              alert("Only 10 Digit Mobile Numbers allowed.");
              document.getElementById("<%=txt_Mobileno.ClientID%>").focus();
              return false;
             }
            var chk = window.confirm("Are you sure to Save this Record.....?")
            if (chk)
                return true;
            else
                return false;
        }

        function ConfirmToUpdate() {
            if (document.getElementById("<%=DDL_State.ClientID%>").value == 0) {
                alert("Select State");
                document.getElementById("<%=DDL_State.ClientID%>").focus();
                return false;
            }
            if (document.getElementById("<%=DDL_District.ClientID%>").value == 0) {
                alert("Select District");
                document.getElementById("<%=DDL_District.ClientID%>").focus();
                return false;
            }
            if (document.getElementById("<%=DDL_Taluk.ClientID%>").value == 0) {
                alert("Select Taluk");
                document.getElementById("<%=DDL_Taluk.ClientID%>").focus();
                return false;
            }
            if (document.getElementById("<%=DDL_Department.ClientID%>").value == 0) {
                alert("Select Department");
                document.getElementById("<%=DDL_Department.ClientID%>").focus();
                return false;
            }
            if (document.getElementById("<%=txt_Oname_Eng.ClientID%>").value == "") {
                alert("Enter Office Name in English.");
                document.getElementById("<%=txt_Oname_Eng.ClientID%>").focus();
                return false;
            }
            if (CheckSpecialChar.test(document.getElementById("<%=txt_Oname_Eng.ClientID%>").value) == true) {
                alert("Special Characters are not allowed in English Office Name Field.");
                document.getElementById("<%=txt_Oname_Eng.ClientID%>").focus();
                return false;
            }
            if (document.getElementById("<%=txt_Oname_Kan.ClientID%>").value == "") {
                alert("Enter Office Name in Kannada.");
                document.getElementById("<%=txt_Oname_Kan.ClientID%>").focus();
                return false;
            }
            if (CheckSpecialChar.test(document.getElementById("<%=txt_Oname_Kan.ClientID%>").value) == true) {
                alert("Special Characters are not allowed in Kannada Office Name Field.");
                document.getElementById("<%=txt_Oname_Kan.ClientID%>").focus();
                return false;
            }
            if (document.getElementById("<%=txt_Address.ClientID%>").value == "") {
                alert("Enter Office Address.");
                document.getElementById("<%=txt_Address.ClientID%>").focus();
                return false;
            }
            if (CheckSpecialChar.test(document.getElementById("<%=txt_Address.ClientID%>").value) == true) {
                alert("Special Characters are not allowed in  Office Name Field.");
                document.getElementById("<%=txt_Address.ClientID%>").focus();
                return false;
            }
            var mob = document.getElementById("<%=txt_Mobileno.ClientID%>").value;
            if ( mob.length!=10)
            {
              alert("Mobile Numbers must be of 10 digits");
              document.getElementById("<%=txt_Mobileno.ClientID%>").focus();
              return false;
             }
            if (document.getElementById("<%=txt_Mobileno.ClientID%>").value=="")
            {
              alert("Mobile Number cannot be empty");
              document.getElementById("<%=txt_Mobileno.ClientID%>").focus();
              return false;
             }
            if (checkMobile.test(document.getElementById("<%=txt_Mobileno.ClientID%>").value) == false)
            {
              alert("Only 10 Digit Mobile Numbers allowed.");
              document.getElementById("<%=txt_Mobileno.ClientID%>").focus();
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
                                    <h5>Add Office Details</h5>
                                    <asp:HiddenField ID="hidCSRF" runat="server" />

                                </div>
                                <div class="card-body">

                                    <div class="row">
                                        <div class="col-12">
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

                                    </div>

                                    <div class="row">
                                        <div class="col-12">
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
                                        <div class="col-12">
                                            <asp:Label ID="Label1" runat="server" Text="Department/ ಇಲಾಖೆ:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">

                                                <asp:DropDownList ID="DDL_Department" CssClass="form-control" runat="server" AutoPostBack="True" ValidationGroup="VGroup3" DataSourceID="SqlDataSource4" DataTextField="Dept_name_eng" DataValueField="Dept_code"></asp:DropDownList>
                                                <asp:SqlDataSource ID="SqlDataSource4" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="Dept_Combo_Qry" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator11" runat="server" ErrorMessage="Select Department" ControlToValidate="DDL_Department" Display="None" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator11_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator11_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator11">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-12">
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
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="DDL_Taluk" Display="None" ErrorMessage="Select Taluk" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator6_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator6_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator6">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>

                                    </div>

                                    <div class="row">
                                        <div class="col-12">
                                            <asp:Label ID="Label10" runat="server" Text="Office Name in English:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_Oname_Eng" CssClass="form-control" runat="server" AutoCompleteType="Disabled" ValidationGroup="VGroup3"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ControlToValidate="txt_Oname_Eng" Display="None" ErrorMessage="Enter Office Name in English" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator9_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator9_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator9">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txt_Oname_Eng" Display="None" ErrorMessage="Special Characters not Allowed." ForeColor="Red" SetFocusOnError="True" ValidationExpression="[^@='!$%&amp;*()_;:&lt;&gt;?/{}~|\\`]+$" ValidationGroup="VGroup3"></asp:RegularExpressionValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RegularExpressionValidator2_ValidatorCalloutExtender" runat="server" BehaviorID="RegularExpressionValidator2_ValidatorCalloutExtender" TargetControlID="RegularExpressionValidator2">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>

                                    </div>
                                    <div class="row">
                                        <div class="col-12">
                                            <asp:Label ID="Label17" runat="server" Text="Office Name in Kannada:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_Oname_Kan" CssClass="form-control" runat="server" AutoCompleteType="Disabled" ValidationGroup="VGroup3"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server" ControlToValidate="txt_Oname_Kan" Display="None" ErrorMessage="Enter Office in Kannada" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator10_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator10_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator10">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="txt_Oname_Kan" Display="None" ErrorMessage="Special Characters not Allowed." ForeColor="Red" SetFocusOnError="True" ValidationExpression="[^@='!$%&amp;*()_;:&lt;&gt;?/{}~|\\`]+$" ValidationGroup="VGroup3"></asp:RegularExpressionValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RegularExpressionValidator3_ValidatorCalloutExtender" runat="server" BehaviorID="RegularExpressionValidator3_ValidatorCalloutExtender" TargetControlID="RegularExpressionValidator3">
                                                </ajaxToolkit:ValidatorCalloutExtender>

                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-12">
                                            <asp:Label ID="Label4" runat="server" Text="Office Address:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_Address" CssClass="form-control" runat="server" AutoCompleteType="Disabled" ValidationGroup="VGroup3"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txt_Address" Display="None" ErrorMessage="Enter Address" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator1_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator1_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator1">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                
                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txt_Address" Display="None" ErrorMessage="Special Characters not Allowed." ForeColor="Red" SetFocusOnError="True" ValidationExpression="[^@='!$%&amp;*()_;:&lt;&gt;?/{}~|\\`]+$" ValidationGroup="VGroup3"></asp:RegularExpressionValidator>
                                                

                                                <ajaxToolkit:ValidatorCalloutExtender ID="RegularExpressionValidator1_ValidatorCalloutExtender" runat="server" BehaviorID="RegularExpressionValidator1_ValidatorCalloutExtender" TargetControlID="RegularExpressionValidator1">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                

                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-12">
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
                                        <div class="col-2">
                                        </div>
                                        <div class="col-2">
                                            <asp:Button ID="Cmd_Save" CssClass="btn btn-secondary btn-block btn-lg" runat="server" Text="Save" ValidationGroup="VGroup3" OnClick="Cmd_Save_Click" OnClientClick="return ConfirmToSave();" />
                                        </div>
                                        <div class="col-2">
                                            <asp:Button ID="Cmd_Update" CssClass="btn btn-secondary btn-block btn-lg" runat="server" Text="Update" ValidationGroup="VGroup3" OnClick="Cmd_Update_Click" OnClientClick="return ConfirmToUpdate();" />
                                        </div>
                                        <div class="col-2">
                                            <asp:Button ID="Cmd_Clear" CssClass="btn btn-secondary btn-block btn-lg" runat="server" Text="Clear" ValidationGroup="VGroup4" OnClick="Cmd_Clear_Click" />
                                        </div>
                                        <div class="col-2">
                                            <asp:Button ID="Cmd_Close" CssClass="btn btn-secondary btn-block btn-lg" runat="server" Text="Close" ValidationGroup="VGroup4" OnClick="Cmd_Close_Click" />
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
                                        <asp:HiddenField ID="Ocode" runat="server" />
                                        <div class="col-sm-12 overflow-auto">
                                            <div class="form-group">
                                                <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AutoGenerateColumns="False"
                                                    CellPadding="4" DataSourceID="SqlDataSource5" ForeColor="#333333" GridLines="None" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
                                                    <RowStyle BackColor="#E3EAEB" />
                                                    <Columns>
                                                        <asp:CommandField ShowSelectButton="True" />
                                                        <asp:BoundField DataField="State Code" HeaderText="State Code" SortExpression="State Code" />
                                                        <asp:BoundField DataField="Dist Code" HeaderText="Dist Code" SortExpression="Dist Code" />
                                                        <asp:BoundField DataField="Taluk Code" HeaderText="Taluk Code" SortExpression="Taluk Code" />
                                                        <asp:BoundField DataField="Dept Code" HeaderText="Dept Code" SortExpression="Dept Code" />
                                                        <asp:BoundField DataField="Off Code" HeaderText="Off Code" SortExpression="Off Code" />
                                                        <asp:BoundField DataField="Office Name Eng" HeaderText="Office Name Eng" SortExpression="Office Name Eng">
                                                            <ItemStyle HorizontalAlign="Left" />
                                                        </asp:BoundField>
                                                        <asp:BoundField DataField="Office Name Kan" HeaderText="Office Name Kan" SortExpression="Office Name Kan">
                                                            <ItemStyle HorizontalAlign="Left" />
                                                        </asp:BoundField>
                                                        <asp:BoundField DataField="Address" HeaderText="Address" SortExpression="Address">
                                                            <ItemStyle HorizontalAlign="Left" />
                                                        </asp:BoundField>
                                                        <asp:BoundField DataField="Off Phone" HeaderText="Off Phone" SortExpression="Off Phone" />
                                                        <asp:BoundField DataField="Date of Creation" HeaderText="Date of Creation" ReadOnly="True"
                                                            SortExpression="Date of Creation" />
                                                        <asp:BoundField DataField="Created By" HeaderText="Created By" SortExpression="Created By">
                                                            <ItemStyle HorizontalAlign="Left" />
                                                        </asp:BoundField>
                                                        <asp:BoundField DataField="Date of Modification" HeaderText="Date of Modification"
                                                            ReadOnly="True" SortExpression="Date of Modification" />
                                                    </Columns>
                                                    <FooterStyle BackColor="#1C5E55" ForeColor="White" Font-Bold="True" />
                                                    <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                                                    <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                                                    <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                                                    <EditRowStyle BackColor="#7C6F57" />
                                                    <AlternatingRowStyle BackColor="White" />
                                                </asp:GridView>
                                                <asp:SqlDataSource ID="SqlDataSource5" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                                                    SelectCommand="Office_Grid_Qry" SelectCommandType="StoredProcedure">
                                                    <SelectParameters>
                                                        <asp:ControlParameter ControlID="DDL_State" DefaultValue="15" Name="scode" PropertyName="SelectedValue"
                                                            Type="String" />
                                                        <asp:ControlParameter ControlID="DDL_District" DefaultValue="0" Name="dcode" PropertyName="SelectedValue"
                                                            Type="String" />
                                                        <asp:ControlParameter ControlID="DDL_Department" DefaultValue="0" Name="Dept_code" PropertyName="SelectedValue"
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

