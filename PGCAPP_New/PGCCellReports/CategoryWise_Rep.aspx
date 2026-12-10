<%@ Page Title="PGC Cell Category Wise Report" Language="C#" MasterPageFile="~/PGC/PGCSite.Master" AutoEventWireup="true" CodePage="65001" CodeBehind="CategoryWise_Rep.aspx.cs" Inherits="PGCAPP_New.PGCCellReports.CategoryWise_Rep" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <meta charset="utf-8" />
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
                                    <h5>Category Wise Report</h5>
                                    <asp:HiddenField ID="hidCSRF" runat="server" />

                                </div>
                                <div class="card-body">
                                    <div class="row">
                                        <div class="col-sm-2">
                                            <asp:Label ID="Label2" runat="server" Text="State / &#xCB0;&#xCBE;&#xC9C;&#xCCD;&#xCAF;"></asp:Label>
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
                                            <asp:Label ID="Label3" runat="server" Text="District / &#xC9C;&#xCBF;&#xCB2;&#xCCD;&#xCB2;&#xCC6;"></asp:Label>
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
                                            <asp:Label ID="Label17" runat="server" Text="Taluk / &#xCA4;&#xCBE;&#xCB2;&#xCCD;&#xCB2;&#xCC2;&#xC95;&#xCC1;"></asp:Label>
                                            <div class="form-group">
                                                <asp:DropDownList ID="DDL_Taluk" CssClass="form-control" runat="server"
                                                    DataSourceID="SqlDataSource5" DataTextField="taluk_name_eng" DataValueField="taluk_code"
                                                    OnDataBound="DDL_Taluk_DataBound" />
                                                <asp:SqlDataSource ID="SqlDataSource5" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                                                    SelectCommand="Taluk_Combo_Qry" SelectCommandType="StoredProcedure">
                                                    <SelectParameters>
                                                        <asp:SessionParameter Name="Scode" SessionField="Statecode" Type="String" />
                                                        <asp:SessionParameter Name="dcode" SessionField="Distcode" Type="String" />
                                                    </SelectParameters>
                                                </asp:SqlDataSource>
                                            </div>
                                        </div>

                                        <div class="col-sm-3">
                                            <asp:Label ID="Label4" runat="server" Text="Category"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            &nbsp;<div class="form-group">
                                                <asp:DropDownList ID="DDL_Category" CssClass="form-control" runat="server" DataSourceID="SqlDataSource3" DataTextField="Category_name_eng" DataValueField="Category_code"></asp:DropDownList>

                                                <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="Category_Combo_Qry" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="DDL_Category" Display="None" ErrorMessage="Select Category" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator6_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator6_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator6">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>
                                        <div class="col-sm-2">
                                            <asp:Label ID="Label5" runat="server" Text="Year"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: white">*</span>
                                            <div class="form-group">
                                                <asp:DropDownList ID="DDL_Year" CssClass="form-control" runat="server" DataSourceID="SqlDataSource6" DataTextField="Year_name" DataValueField="year_code" AutoPostBack="True" OnSelectedIndexChanged="DDL_Year_SelectedIndexChanged">
                                                </asp:DropDownList>
                                                <asp:SqlDataSource ID="SqlDataSource6" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="Year_Combo_Qry" SelectCommandType="StoredProcedure"></asp:SqlDataSource>

                                            </div>
                                        </div>

                                         <div class="col-sm-2">
                                            
                                        </div>

                                    </div>
                                    <div class="row">
                                        
                                        <div class="col-sm-5">
                                            <span style="color: #cc3300">Note:  'Select Year' means all Years
                                            </span>
                                            <asp:HiddenField ID="Hyear" runat="server" />
                                        </div>
                                        <div class="col-sm-3">
                                            <asp:Label ID="Label6" runat="server" Text="Status"></asp:Label>
                                            <div class="form-group">
                                                <asp:RadioButtonList ID="rbl_status" runat="server" RepeatDirection="Horizontal" ValidationGroup="VGroup3">
                                                    <asp:ListItem Value="P" Selected="True">Pending</asp:ListItem>
                                                    <asp:ListItem Value="C">Closed</asp:ListItem>
                                                    <asp:ListItem Value="B">Both</asp:ListItem>
                                                </asp:RadioButtonList>
                                            </div>
                                         </div>

                                        <div class="col-sm-2">
                                            <asp:Label ID="Label1" runat="server" Text="W" Style="color: white"></asp:Label>
                                            <div class="form-group">
                                                <asp:Button ID="Cmd_Show" CssClass="btn btn-primary btn-block btn-sm" runat="server" Text="Show" ValidationGroup="VGroup3" OnClick="Cmd_Show_Click" />

                                            </div>
                                        </div>
                                        <div class="col-sm-2">
                                            <asp:Label ID="Label7" runat="server" Text="W" Style="color: white"></asp:Label>
                                            <div class="form-group">
                                                <asp:Button ID="Cmd_Excel" CssClass="btn btn-secondary btn-block btn-sm" runat="server" Text="Export to Excel" ValidationGroup="VGroup3" OnClick="Cmd_Excel_Click" />
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-sm-12">

                                            <asp:GridView ID="GridView1" runat="server" CellPadding="4"
                                                ForeColor="#333333" GridLines="None" AutoGenerateColumns="False" DataKeyNames="PGC NO" DataSourceID="SqlDataSource4" OnRowDataBound="GridView1_RowDataBound">
                                                <RowStyle BackColor="#E3EAEB" Font-Names='Verdana' Font-Size='Small' />
                                                <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                                                <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                                                <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                                                <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" Font-Names='Verdana' Font-Size='Small' />
                                                <EditRowStyle BackColor="#7C6F57" />
                                                <AlternatingRowStyle BackColor="White" />
                                                <Columns>
                                                    <asp:BoundField DataField="State Name" HeaderText="State Name" SortExpression="State Name" />
                                                    <asp:BoundField DataField="District Name" HeaderText="District Name" SortExpression="District Name" />
                                                    <asp:BoundField DataField="Taluk Name" HeaderText="Taluk Name" SortExpression="Taluk Name" />
                                                    <asp:HyperLinkField DataNavigateUrlFields="PGC no" DataNavigateUrlFormatString="~/ViewGrievance.aspx?pgc_no={0}"
                                                        DataTextField="PGC NO" HeaderText="PGC No" Text="PGC No" Target="_blank" />
                                                    <asp:BoundField DataField="PGC NO" HeaderText="PGC NO" ReadOnly="True" SortExpression="PGC NO" />
                                                    <asp:BoundField DataField="PGC Name" HeaderText="PGC Name" SortExpression="PGC Name" />
                                                    <asp:BoundField DataField="PGC Date" HeaderText="PGC Date" ReadOnly="True" SortExpression="PGC Date" />
                                                    <asp:BoundField DataField="Subject" HeaderText="Subject" SortExpression="Subject" />
                                                    <asp:BoundField DataField="Action Dept" HeaderText="Action Dept" SortExpression="Action Dept" />
                                                    <asp:BoundField DataField="Office Name" HeaderText="Office Name" SortExpression="Office Name" />
                                                    <asp:BoundField DataField="Category" HeaderText="Category" SortExpression="Category" />
                                                    <asp:BoundField DataField="Pendency Days" HeaderText="Pendency Days" ReadOnly="True"
                                                        SortExpression="Pendency Days" />
                                                    <asp:BoundField DataField="Status" HeaderText="Status" ReadOnly="True" SortExpression="Status" />
                                                </Columns>
                                            </asp:GridView>
                                            <asp:SqlDataSource ID="SqlDataSource4" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon%>"
                                                SelectCommand="PGCCell_Category_Wise_Grid" SelectCommandType="StoredProcedure">
                                                <SelectParameters>
                                                    <asp:SessionParameter Name="Scode" SessionField="Statecode" Type="String" />
                                                    <asp:SessionParameter Name="Dcode" SessionField="Distcode" Type="String" />
                                                  
                                                    <asp:ControlParameter ControlID="DDL_Category" DefaultValue="0" Name="cat" PropertyName="SelectedValue"
                                                        Type="Int16" />
                                                    <asp:ControlParameter ControlID="Hyear" DefaultValue="0" Name="yr" PropertyName="Value"
                                                        Type="String" />
                                                    <asp:ControlParameter ControlID="rbl_status" DefaultValue="0" Name="pstatus" PropertyName="SelectedValue"
                                                        Type="String" />
                                                    <asp:ControlParameter ControlID="DDL_Taluk" DefaultValue="0" Name="Talukcode" PropertyName="SelectedValue"
                                                        Type="String" />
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
            <asp:PostBackTrigger ControlID="Cmd_Show" />
            <asp:PostBackTrigger ControlID="Cmd_Excel" />
        </Triggers>
    </asp:UpdatePanel>
</asp:Content>


