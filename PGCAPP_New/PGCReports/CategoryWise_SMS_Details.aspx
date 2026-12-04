<%@ Page Title="" Language="C#" MasterPageFile="~/PGC/PGCSite.Master" AutoEventWireup="true" CodeBehind="CategoryWise_SMS_Details.aspx.cs" Inherits="PGCAPP_New.PGCReports.CategoryWise_SMS_Details" %>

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
                    <div class="col-md-12">
                        <asp:Panel ID="Panel1" runat="server">
                            <br />
                            <div class="card">
                                <div class="card-header">
                                    <h5>CATEGORY WISE DETAILS for SMS</h5>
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
                                        <div class="col-sm-2">
                                            <asp:Label ID="Label5" runat="server" Text="Year"></asp:Label>
                                            <div class="form-group">
                                                <asp:DropDownList ID="DDL_Year" CssClass="form-control" runat="server" DataSourceID="SqlDataSource6" DataTextField="Year_name" DataValueField="year_code" OnSelectedIndexChanged="DDL_Year_SelectedIndexChanged">
                                                </asp:DropDownList>
                                                <asp:SqlDataSource ID="SqlDataSource6" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="Year_Combo_Qry" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                                            </div>
                                        </div>

                                        <div class="col-sm-2">
                                            <asp:Label ID="Label1" runat="server" Text="W" Style="color: white"></asp:Label>
                                            <div class="form-group">
                                                <asp:Button ID="Cmd_Show" CssClass="btn btn-primary btn-block btn-sm" runat="server" Text="Show" ValidationGroup="VGroup3" OnClick="Cmd_Show_Click" />

                                            </div>
                                        </div>

                                        <div class="col-sm-3">
                                            <span style="color: #cc3300">Note: Select Year' means all Years 
                                            </span>
                                        </div>
                                    </div>



                                    <div class="row">
                                        <div class="col-sm-5" >

                                            <asp:GridView ID="GridView1" runat="server" CellPadding="4"
                                                ForeColor="#333333" GridLines="None" OnRowDataBound="GridView1_RowDataBound">
                                                <RowStyle BackColor="#E3EAEB" />
                                                <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                                                <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                                                <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                                                <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                                                <EditRowStyle BackColor="#7C6F57" />
                                                <AlternatingRowStyle BackColor="White" />
                                            </asp:GridView>

                                        </div>
                                        <div class="col-sm-5">
                                            <asp:Label ID="Label4" runat="server" Text="Mobile No.'s Seperated with comma" ></asp:Label>
                                             <div class="form-group">
                                                 <asp:TextBox ID="txt_MobileNo" CssClass="form-control" runat="server" TextMode="MultiLine" ValidationGroup="VGroup4"></asp:TextBox>
                                                 <ajaxToolkit:FilteredTextBoxExtender ID="txt_MobileNo_FilteredTextBoxExtender" runat="server" BehaviorID="txt_MobileNo_FilteredTextBoxExtender" FilterType="Numbers, Custom" TargetControlID="txt_MobileNo" ValidChars="," />
                                                 <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ErrorMessage="Enter Mobile No.'s Seperated by Commas" ControlToValidate="txt_MobileNo" Display="None" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup4"></asp:RequiredFieldValidator>
                                                 <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator6_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator6_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator6">
                                                 </ajaxToolkit:ValidatorCalloutExtender>
                                             </div>
                                        </div>
                                        <div class="col-sm-2">
                                            <asp:Label ID="Label6" runat="server" Text="W" Style="color: white"></asp:Label>
                                            
                                            <div class="form-group">
                                                <asp:Button ID="Cmd_SendSMS" CssClass="btn btn-primary btn-block btn-sm" runat="server" Text="Send SMS" ValidationGroup="VGroup4" OnClick="Cmd_SendSMS_Click"  />
                                            </div>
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
            <asp:PostBackTrigger ControlID="Cmd_Show" />
             <asp:PostBackTrigger ControlID="Cmd_SendSMS" />
        </Triggers>
    </asp:UpdatePanel>
</asp:Content>


