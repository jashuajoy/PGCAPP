<%@ Page Title="Update Officer Details" Language="C#" MasterPageFile="~/PGC/PGCSite.Master" AutoEventWireup="true" CodeBehind="UpdateOfficer_details.aspx.cs" Inherits="PGCAPP_New.PGC.UpdateOfficer_details" %>



<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script type="text/javascript">
        function ConfirmToUpdate() {  
            if  (document.getElementById("<%=DDL_District.ClientID%>").value==0)
            {
              alert("Select District.");
              document.getElementById("<%=DDL_District.ClientID%>").focus();
              return false;
            } 
            
            if  (document.getElementById("<%=DDL_Department.ClientID%>").value==0)
            {
              alert("Select Department");
              document.getElementById("<%=DDL_Department.ClientID%>").focus();
              return false;
            } 
            
            if  (document.getElementById("<%=DDL_Office.ClientID%>").value==0)
            {
              alert("Select Office");
              document.getElementById("<%=DDL_Office.ClientID%>").focus();
              return false;
            }
            
            if  (document.getElementById("<%=txtLoginID.ClientID%>").value=="")
            {
              alert("Login ID can't be empty");
              document.getElementById("<%=txtLoginID.ClientID%>").focus();
              return false;
            }           
                       
             if  (document.getElementById("<%=txtOfficer_Name.ClientID%>").value=="")
            {
              alert("Enter Officer Name");
              document.getElementById("<%=txtOfficer_Name.ClientID%>").focus();
              return false;
            }
            
             if  (document.getElementById("<%=txtOfficerPhone.ClientID%>").value=="")
            {
              alert("Enter Mobile No");
              document.getElementById("<%=txtOfficerPhone.ClientID%>").focus();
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
                    <div class="col-md-12">
                        <asp:Panel ID="Panel1" runat="server">
                            <br />
                            <div class="card">
                                <div class="card-header">
                                    <h5>Update Officer Details</h5>
                                    <asp:HiddenField ID="hidCSRF" runat="server" />

                                </div>
                                <div class="card-body">
                                    <div class="row">
                                        <asp:HiddenField ID="Hyear" runat="server" />
                                        <div class="col-sm-2">
                                            <asp:Label ID="Label2" runat="server" Text="State/ ರಾಜ್ಯ:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:DropDownList ID="DDL_State" CssClass="form-control" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource1" DataTextField="State_name_Eng" DataValueField="State_code" ValidationGroup="VGroup3" Enabled="False"></asp:DropDownList>
                                                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="State_Combo_Qry" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="DDL_State" Display="None" ErrorMessage="Select State" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator4_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator4_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator4">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>

                                        <div class="col-sm-3">
                                            <asp:Label ID="Label3" runat="server" Text="District/ ಜಿಲ್ಲೆ:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:DropDownList ID="DDL_District" CssClass="form-control" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource2" DataTextField="district_name_Eng" DataValueField="district_code" ValidationGroup="VGroup3" Enabled="False"></asp:DropDownList>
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
                                        <div class="col-sm-3">
                                            <asp:Label ID="Label16" runat="server" Text="Department"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">

                                                <asp:DropDownList ID="DDL_Department" CssClass="form-control" runat="server" DataSourceID="SqlDataSource5" DataTextField="Dept_name_eng" DataValueField="Dept_code" AutoPostBack="True">
                                                </asp:DropDownList>
                                                <br />
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ErrorMessage="Select Department" ControlToValidate="DDL_Department" Display="None" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator6_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator6_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator6">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                <asp:SqlDataSource ID="SqlDataSource5" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="Dept_Combo_Qry" SelectCommandType="StoredProcedure"></asp:SqlDataSource>

                                            </div>
                                        </div>

                                        <div class="col-sm-4">
                                            <asp:Label ID="Label8" runat="server" Text="Office"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">

                                                <asp:DropDownList ID="DDL_Office" CssClass="form-control" runat="server" DataSourceID="SqlDataSource7" DataTextField="Office_name_eng" DataValueField="office_code" AutoPostBack="True">
                                                </asp:DropDownList>
                                                <asp:SqlDataSource ID="SqlDataSource7" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="Office_Combo_Qry" SelectCommandType="StoredProcedure">
                                                    <SelectParameters>
                                                        <asp:ControlParameter ControlID="DDL_State" DefaultValue="0" Name="Scode" PropertyName="SelectedValue" Type="String" />
                                                        <asp:ControlParameter ControlID="DDL_District" DefaultValue="0" Name="Dcode" PropertyName="SelectedValue" Type="String" />
                                                        <asp:ControlParameter ControlID="DDL_Department" DefaultValue="0" Name="Dept_Code" PropertyName="SelectedValue" Type="Int16" />
                                                    </SelectParameters>
                                                </asp:SqlDataSource>
                                                <br />
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Select Office" ControlToValidate="DDL_Office" Display="None" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="ValidatorCalloutExtender1" runat="server" BehaviorID="RequiredFieldValidator1_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator1">
                                                </ajaxToolkit:ValidatorCalloutExtender>

                                            </div>
                                        </div>
                                    </div>



                                    <div class="row">
                                        <div class="col-sm-3">
                                        </div>
                                        <div class="col-sm-6">
                                            <asp:Label ID="Label5" runat="server" Text="Login ID"></asp:Label>
                                            <div class="form-group">
                                                <asp:TextBox ID="txtLoginID" runat="server" Enabled="False" ValidationGroup="VGroup3" CssClass="form-control"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                                                    ControlToValidate="txtLoginID" Display="None" ErrorMessage="Login ID" ValidationGroup="VGroup3" ForeColor="Red"></asp:RequiredFieldValidator>

                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator2_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator2_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator2">
                                                </ajaxToolkit:ValidatorCalloutExtender>

                                            </div>
                                        </div>
                                        <div class="col-sm-3">
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-sm-3">
                                        </div>
                                        <div class="col-sm-6">
                                            <asp:Label ID="Label6" runat="server" Text="Officer Name"></asp:Label>
                                            <div class="form-group">
                                                <asp:TextBox ID="txtOfficer_Name" runat="server" Enabled="False" ValidationGroup="VGroup3" CssClass="form-control"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server"
                                                    ControlToValidate="txtLoginID" Display="None" ErrorMessage="Name" ValidationGroup="VGroup3" ForeColor="Red"></asp:RequiredFieldValidator>

                                                <ajaxToolkit:ValidatorCalloutExtender ID="ValidatorCalloutExtender2" runat="server" BehaviorID="RequiredFieldValidator2_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator2">
                                                </ajaxToolkit:ValidatorCalloutExtender>

                                            </div>
                                        </div>
                                        <div class="col-sm-3">
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-sm-3">
                                        </div>
                                        <div class="col-sm-6">
                                            <asp:Label ID="Label9" runat="server" Text="Officer Mobile No"></asp:Label>
                                            <div class="form-group">
                                                <asp:TextBox ID="txtOfficerPhone" runat="server" ValidationGroup="VGroup3" CssClass="form-control" TextMode="Number"></asp:TextBox>
                                                <%--<ajaxToolkit:FilteredTextBoxExtender ID="txtOfficerPhone_FilteredTextBoxExtender" runat="server" BehaviorID="txtOfficerPhone_FilteredTextBoxExtender" FilterType="Numbers" TargetControlID="txtOfficerPhone" />--%>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server"
                                                    ControlToValidate="txtOfficerPhone" Display="None" ErrorMessage="Enter Mobile no." ValidationGroup="VGroup3" ForeColor="Red" SetFocusOnError="True"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator7_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator7_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator7">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtOfficerPhone" Display="None" ErrorMessage="Enter 10 Digit Mobile No." ForeColor="Red" SetFocusOnError="True" ValidationExpression="\d{10}" ValidationGroup="VGroup3"></asp:RegularExpressionValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RegularExpressionValidator1_ValidatorCalloutExtender" runat="server" BehaviorID="RegularExpressionValidator1_ValidatorCalloutExtender" TargetControlID="RegularExpressionValidator1">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>
                                        <div class="col-sm-3">
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-sm-3">
                                        </div>
                                        <div class="col-sm-6">
                                            <asp:Label ID="Label10" runat="server" Text="Email ID"></asp:Label>
                                            <div class="form-group">
                                                <asp:TextBox ID="txtEmailID" runat="server" ValidationGroup="VGroup3" CssClass="form-control" TextMode="Email"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server"
                                                    ControlToValidate="txtEmailID" Display="None" ErrorMessage="Enter email ID" ValidationGroup="VGroup3" ForeColor="Red" SetFocusOnError="True"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator8_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator8_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator8">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txtEmailID" Display="None" ErrorMessage="Enter Email Id" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>


                                                <ajaxToolkit:ValidatorCalloutExtender ID="RegularExpressionValidator2_ValidatorCalloutExtender" runat="server" BehaviorID="RegularExpressionValidator2_ValidatorCalloutExtender" TargetControlID="RegularExpressionValidator2">
                                                </ajaxToolkit:ValidatorCalloutExtender>


                                            </div>
                                        </div>
                                        <div class="col-sm-3">
                                        </div>
                                    </div>

                                    <div class="row">

                                        <div class="col-sm-4">
                                        </div>

                                        <div class="col-sm-2">
                                            <asp:Label ID="Label1" runat="server" Text="W" Style="color: white"></asp:Label>
                                            <div class="form-group">
                                                <asp:Button ID="Cmd_Update" CssClass="btn btn-primary btn-block btn-sm" runat="server" Text="Update" ValidationGroup="VGroup3" OnClientClick="return ConfirmToUpdate();" OnClick="Cmd_Update_Click" />

                                            </div>
                                        </div>
                                        <div class="col-sm-1">
                                            <asp:Label ID="Label7" runat="server" Text="W" Style="color: white"></asp:Label>
                                            <div class="form-group">
                                                <asp:Button ID="Cmd_Clear" CssClass="btn btn-secondary btn-block btn-sm" runat="server" Text="Clear" OnClick="Cmd_Clear_Click" />
                                            </div>
                                        </div>
                                        <div class="col-sm-1">
                                            <asp:Label ID="Label4" runat="server" Text="W" Style="color: white"></asp:Label>
                                            <div class="form-group">
                                                <asp:Button ID="Cmd_Back" CssClass="btn btn-secondary btn-block btn-sm" runat="server" Text="Back" OnClick="Cmd_Back_Click" />
                                            </div>
                                        </div>
                                        <div class="col-sm-4">
                                        </div>

                                    </div>


                                    <div class="row">
                                        <div class="col-sm-12">

                                            <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AutoGenerateColumns="False" CellPadding="4" DataSourceID="SqlDataSource6" ForeColor="#333333" GridLines="None" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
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
                                                        SortExpression="Date of Creation" ReadOnly="True" Visible="false" />
                                                    <asp:BoundField DataField="Date of Freeze" HeaderText="Date of Freeze" ReadOnly="True"
                                                        SortExpression="Date of Freeze" Visible="false" />
                                                    <asp:BoundField DataField="Created By" HeaderText="Created By"
                                                        SortExpression="Created By" Visible="false" />
                                                    <asp:BoundField DataField="Date of Modification"
                                                        HeaderText="Date of Modification" SortExpression="Date of Modification"
                                                        ReadOnly="True" Visible="false"></asp:BoundField>
                                                </Columns>
                                                <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                                                <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                                                <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                                                <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                                                <EditRowStyle BackColor="#7C6F57" />
                                                <AlternatingRowStyle BackColor="White" />
                                            </asp:GridView>
                                            <asp:SqlDataSource ID="SqlDataSource6" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>"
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
                                <br />
                        </asp:Panel>
                    </div>
                </div>
            </div>

        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="Cmd_Update" />
            <asp:PostBackTrigger ControlID="Cmd_Clear" />
            <asp:PostBackTrigger ControlID="Cmd_Back" />
        </Triggers>
    </asp:UpdatePanel>
</asp:Content>



