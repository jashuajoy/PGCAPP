<%@ Page Title="" Language="C#" MasterPageFile="~/PGC/PGCSite.Master" AutoEventWireup="true" CodeBehind="PGC_Details.aspx.cs" Inherits="PGCAPP_New.PGC.PGC_Details" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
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
                                    <h5>Add PGC Details</h5>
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
                                        <div class="col-6">
                                            <asp:Label ID="Label6" runat="server" Text="Gram Panchayat/ ಗ್ರಾಮ ಪಂಚಾಯಿತಿ:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:DropDownList ID="DDL_Panchayat" CssClass="form-control" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource4" DataTextField="Panchayat_name_eng" DataValueField="Panchayat_code" ValidationGroup="VGroup3"></asp:DropDownList>
                                                <asp:SqlDataSource ID="SqlDataSource4" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="Panchayat_Combo_Qry" SelectCommandType="StoredProcedure">
                                                    <SelectParameters>
                                                        <asp:ControlParameter ControlID="DDL_State" DefaultValue="0" Name="Scode" PropertyName="SelectedValue" Type="String" />
                                                        <asp:ControlParameter ControlID="DDL_District" DefaultValue="0" Name="Dcode" PropertyName="SelectedValue" Type="String" />
                                                        <asp:ControlParameter ControlID="DDL_Taluk" DefaultValue="0" Name="Tcode" PropertyName="SelectedValue" Type="String" />
                                                    </SelectParameters>
                                                </asp:SqlDataSource>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="DDL_Panchayat" Display="None" ErrorMessage="Select Gram Panchayat" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator7_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator7_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator7">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-6">
                                            <asp:Label ID="Label7" runat="server" Text="Village/ ಗ್ರಾಮ:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:DropDownList ID="DDL_Village" CssClass="form-control" runat="server" DataSourceID="SqlDataSource5" DataTextField="Village_name_eng" DataValueField="Village_code" ValidationGroup="VGroup3"></asp:DropDownList>
                                                <asp:SqlDataSource ID="SqlDataSource5" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="PanchayatVillage_Combo_Qry" SelectCommandType="StoredProcedure">
                                                    <SelectParameters>
                                                        <asp:ControlParameter ControlID="DDL_State" DefaultValue="0" Name="Scode" PropertyName="SelectedValue" Type="String" />
                                                        <asp:ControlParameter ControlID="DDL_District" DefaultValue="0" Name="Dcode" PropertyName="SelectedValue" Type="String" />
                                                        <asp:ControlParameter ControlID="DDL_Taluk" DefaultValue="0" Name="Tcode" PropertyName="SelectedValue" Type="String" />
                                                        <asp:ControlParameter ControlID="DDL_Panchayat" DefaultValue="0" Name="Pcode" PropertyName="SelectedValue" Type="String" />
                                                    </SelectParameters>
                                                </asp:SqlDataSource>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ControlToValidate="DDL_Village" Display="None" ErrorMessage="Select Village" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator8_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator8_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator8">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>
                                        <div class="col-6">
                                            <asp:Label ID="Label17" runat="server" Text="Inward No. /ಆಂತರಿಕ ಸಂಖ್ಯೆ:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_Inward" CssClass="form-control" runat="server" AutoCompleteType="Disabled"  TextMode="SingleLine" ValidationGroup="VGroup3"></asp:TextBox>
                                                
                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator5" runat="server" ErrorMessage="Special Characters not Allowed" ControlToValidate="txt_Inward" Display="None" ForeColor="Red" SetFocusOnError="True" ValidationExpression="[^@='!$%&amp;*();:&lt;&gt;?\{}~|`]+$" ValidationGroup="VGroup3"></asp:RegularExpressionValidator>
                                                
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RegularExpressionValidator5_ValidatorCalloutExtender" runat="server" BehaviorID="RegularExpressionValidator5_ValidatorCalloutExtender" TargetControlID="RegularExpressionValidator5">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-6">
                                            <asp:Label ID="Label18" runat="server" Text="Scheme/ ಯೋಜನೆ:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:DropDownList ID="DDL_Scheme" CssClass="form-control" runat="server"
                                                    DataSourceID="SqlDataSource10" DataTextField="Scheme_Name" DataValueField="Scheme_ID"
                                                    AutoPostBack="True" OnSelectedIndexChanged="DDL_Scheme_SelectedIndexChanged"
                                                    OnDataBound="DDL_Scheme_DataBound" ValidationGroup="VGroup3">
                                                </asp:DropDownList>
                                                <asp:SqlDataSource ID="SqlDataSource10" runat="server"
                                                    ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                                                    SelectCommand="SELECT Scheme_ID, Scheme_Name FROM dbo.Scheme_Mast WHERE State_Code = @Scode AND District_Code = @Dcode AND Is_Active = 1 ORDER BY Display_Order, Scheme_Name">
                                                    <SelectParameters>
                                                        <asp:ControlParameter ControlID="DDL_State" Name="Scode" PropertyName="SelectedValue" Type="String" />
                                                        <asp:ControlParameter ControlID="DDL_District" Name="Dcode" PropertyName="SelectedValue" Type="String" />
                                                    </SelectParameters>
                                                </asp:SqlDataSource>
                                            </div>
                                        </div>
                                        <div class="col-6">
                                            <asp:Panel ID="pnlSchemeIssue" runat="server" Visible="false">
                                                <asp:Label ID="Label19" runat="server" Text="Related Issue/ ಸಂಬಂಧಿತ ಸಮಸ್ಯೆ:"></asp:Label>
                                                <div class="form-group">
                                                    <asp:DropDownList ID="DDL_SchemeIssue" runat="server" CssClass="form-control" Enabled="false">
                                                        <asp:ListItem Value="0">-- Select Related Issue --</asp:ListItem>
                                                    </asp:DropDownList>
                                                </div>
                                            </asp:Panel>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-5">
                                            <asp:Label ID="Label10" runat="server" Text="Applicant Name /ಅರ್ಜಿದಾರರ ಹೆಸರು:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_Gname" CssClass="form-control" runat="server" AutoCompleteType="Disabled" ValidationGroup="VGroup3"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ControlToValidate="txt_Gname" Display="None" ErrorMessage="Enter Name" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator9_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator9_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator9">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txt_Gname" Display="None" ErrorMessage="Special Characters not Allowed." ForeColor="Red" SetFocusOnError="True" ValidationExpression="[^@='!$%&amp;*()_;:&lt;&gt;?/{}~|\\`]+$" ValidationGroup="VGroup3"></asp:RegularExpressionValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RegularExpressionValidator2_ValidatorCalloutExtender" runat="server" BehaviorID="RegularExpressionValidator2_ValidatorCalloutExtender" TargetControlID="RegularExpressionValidator2">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>

                                        <div class="col-4">
                                            <asp:Label ID="Label8" runat="server" Text="Mobile No. /ಮೊಬೈಲ್ ಸಂಖ್ಯೆ:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_GreMobile" CssClass="form-control" runat="server" AutoCompleteType="Disabled" MaxLength="10" TextMode="Number" ValidationGroup="VGroup3"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator14" runat="server" ErrorMessage="Enter Mobile No." ControlToValidate="txt_GreMobile" Display="None" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator14_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator14_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator14">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator4" runat="server" ErrorMessage="Contains Only 10-Digits" ControlToValidate="txt_GreMobile" Display="None" ForeColor="Red" SetFocusOnError="True" ValidationExpression="\d{10}" ValidationGroup="VGroup3"></asp:RegularExpressionValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RegularExpressionValidator4_ValidatorCalloutExtender" runat="server" BehaviorID="RegularExpressionValidator4_ValidatorCalloutExtender" TargetControlID="RegularExpressionValidator4">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>
                                        <div class="col-3">
                                            <asp:Label ID="Label9" runat="server" Text="Date/ ದಿನಾಂಕ:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_GreDate" CssClass="form-control" runat="server" ValidationGroup="VGroup3"></asp:TextBox>

                                                <ajaxToolkit:CalendarExtender ID="txt_GreDate_CalendarExtender" runat="server" Enabled="true" Format="dd/MM/yyyy" BehaviorID="txt_GreDate_CalendarExtender" TargetControlID="txt_GreDate" />
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator15" runat="server" ErrorMessage="Enter Date" ControlToValidate="txt_GreDate" Display="None" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator15_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator15_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator15">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>


                                    </div>


                                    <div class="row">
                                        <div class="col-12">
                                            <asp:Label ID="Label11" runat="server" Text="Subject/ ವಿಷಯ:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_Subject" CssClass="form-control" runat="server" TextMode="MultiLine" ValidationGroup="VGroup3"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server" ControlToValidate="txt_Subject" Display="None" ErrorMessage="Enter Subject" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator10_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator10_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator10">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="txt_Subject" Display="None" ErrorMessage="Special Characters not Allowed." ForeColor="Red" SetFocusOnError="True" ValidationExpression="[^@='!$%&amp;*()_;:&lt;&gt;?/{}~|\\`]+$" ValidationGroup="VGroup3"></asp:RegularExpressionValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RegularExpressionValidator3_ValidatorCalloutExtender" runat="server" BehaviorID="RegularExpressionValidator3_ValidatorCalloutExtender" TargetControlID="RegularExpressionValidator3">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-4">
                                            <asp:Label ID="Label1" runat="server" Text="Priority"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:DropDownList ID="DDL_Priority" CssClass="form-control" runat="server" ValidationGroup="VGroup3" DataSourceID="SqlDataSource6" DataTextField="Priorty_name_eng" DataValueField="Priorty_code" OnSelectedIndexChanged="DDL_Priority_SelectedIndexChanged" AutoPostBack="True"></asp:DropDownList>
                                                <asp:SqlDataSource ID="SqlDataSource6" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="Priorty_Combo_Qry" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Select Priority" ControlToValidate="DDL_Priority" Display="None" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator1_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator1_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator1">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>
                                        <div class="col-3">
                                            <asp:Label ID="Label16" runat="server" Text="Time Bound In Days"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_NDays" CssClass="form-control" runat="server" ValidationGroup="VGroup3" MaxLength="2"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Enter Priority Days" ControlToValidate="txt_NDays" Display="None" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator2_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator2_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator2">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ErrorMessage="Contains Only 2-Digits" ControlToValidate="txt_NDays" Display="None" ForeColor="Red" SetFocusOnError="True" ValidationExpression="\d{2}" ValidationGroup="VGroup3"></asp:RegularExpressionValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RegularExpressionValidator1_ValidatorCalloutExtender" runat="server" BehaviorID="RegularExpressionValidator1_ValidatorCalloutExtender" TargetControlID="RegularExpressionValidator1">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>
                                        <div class="col-5">
                                            <asp:Label ID="Label4" runat="server" Text="Category"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:DropDownList ID="DDL_Category" CssClass="form-control" runat="server" ValidationGroup="VGroup3" DataSourceID="SqlDataSource7" DataTextField="Category_name_eng" DataValueField="Category_code"></asp:DropDownList>
                                                <asp:SqlDataSource ID="SqlDataSource7" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="Category_Combo_Qry" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Select Category" ControlToValidate="DDL_Category" Display="None" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator3_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator3_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator3">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-4">
                                            <asp:Label ID="Label13" runat="server" Text="Department to Take Action:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:DropDownList ID="DDL_Department" CssClass="form-control" runat="server" ValidationGroup="VGroup3" AutoPostBack="True" DataSourceID="SqlDataSource8" DataTextField="Dept_name_eng" DataValueField="Dept_code"></asp:DropDownList>
                                                <asp:SqlDataSource ID="SqlDataSource8" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="Dept_Combo_Qry" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator12" runat="server" ErrorMessage="Select Department" ControlToValidate="DDL_Department" Display="None" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator12_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator12_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator12">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>
                                        <div class="col-5">
                                            <asp:Label ID="Label14" runat="server" Text="Office:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:DropDownList ID="DDL_Office" CssClass="form-control" runat="server" ValidationGroup="VGroup3" DataSourceID="SqlDataSource9" DataTextField="Office_name_eng" DataValueField="office_code" OnSelectedIndexChanged="DDL_Office_SelectedIndexChanged" AutoPostBack="True"></asp:DropDownList>
                                                <asp:SqlDataSource ID="SqlDataSource9" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="dbo.PGC_Office_Combo_Qry" SelectCommandType="StoredProcedure">
                                                    <SelectParameters>
                                                        <asp:ControlParameter ControlID="DDL_State" DefaultValue="0" Name="Scode" PropertyName="SelectedValue" Type="String" />
                                                        <asp:ControlParameter ControlID="DDL_District" DefaultValue="0" Name="Dcode" PropertyName="SelectedValue" Type="String" />
                                                        <asp:ControlParameter ControlID="DDL_Department" DefaultValue="0" Name="Dept_Code" PropertyName="SelectedValue" Type="Int16" />
                                                    </SelectParameters>
                                                </asp:SqlDataSource>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator13" runat="server" ErrorMessage="Select Office" ControlToValidate="DDL_Office" Display="None" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator13_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator13_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator13">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>
                                        <div class="col-3">
                                            <asp:Label ID="Label15" runat="server" Text="Mobile No:"></asp:Label>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_DPhone" CssClass="form-control" runat="server" ValidationGroup="VGroup3"></asp:TextBox>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-12">
                                            <asp:Label ID="Label12" runat="server" Text="Upload Application Details(PDF format)/ ಅಪ್ಲಿಕೇಶನ್ ವಿವರಗಳನ್ನು ಅಪ್‌ಲೋಡ್ ಮಾಡಿ (ಪಿಡಿಎಫ್ ಸ್ವರೂಪ):"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:FileUpload ID="FileUpload1" runat="server" ValidationGroup="VGroup3" />
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator11" runat="server" ControlToValidate="FileUpload1" Display="None" ErrorMessage="Upload pdf Files" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator11_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator11_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator11">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-3">
                                        </div>
                                        <div class="col-3">
                                            <asp:Button ID="Cmd_Save" CssClass="btn btn-success btn-block btn-sm" runat="server" Text="Submit" ValidationGroup="VGroup3" OnClick="Cmd_Save_Click" />
                                        </div>
                                        <div class="col-3">
                                            <asp:Button ID="Cmd_Close" CssClass="btn btn-info btn-block btn-sm" runat="server" Text="Close" ValidationGroup="VGroup4" OnClick="Cmd_Close_Click" />
                                        </div>
                                        <div class="col-3">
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
        </Triggers>
    </asp:UpdatePanel>


</asp:Content>
