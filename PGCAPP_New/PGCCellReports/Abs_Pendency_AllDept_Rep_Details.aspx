<%@ Page Title="PGC Cell Pendency Details" Language="C#" MasterPageFile="~/PGC/PGCSite.Master" AutoEventWireup="true" CodePage="65001" CodeBehind="Abs_Pendency_AllDept_Rep_Details.aspx.cs" Inherits="PGCAPP_New.PGCCellReports.Abs_Pendency_AllDept_Rep_Details" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <meta charset="utf-8" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" ScriptMode="Release">
    </asp:ScriptManager>

    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <br />
            <div class="container-fluid">
                <div class="row">

                    <div class="col-md-11 mx-auto">
                        <asp:Panel ID="Panel2" runat="server">
                            <div class="card">
                                <div class="card-header">
                                    <h5>Pendency Details </h5>
                                    <asp:HiddenField ID="hidCSRF" runat="server" />

                                </div>
                                <div class="card-body">
                                    <div class="row">
                                        <div class="col-md-3">
                                        </div>
                                        <div class="col-md-3">
                                        </div>
                                        <div class="col-md-3">
                                            <asp:LinkButton ID="Link_Print" CssClass="btn btn-secondary btn-sm" runat="server" OnClick="Link_Print_Click" >Print Page</asp:LinkButton>
                                            <br />
                                            <br />
                                        </div>
                                        <div class="col-md-3">
                                            <asp:Button ID="Cmd_Back" CssClass="btn btn-info  btn-sm" runat="server" Text="Back" OnClick="Cmd_Back_Click"  />
                                        </div>

                                    </div>
                                    <div class="row">
                                        <div class="col-12">

                                            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" align="center"
                                                CellPadding="4" DataKeyNames="PGC NO" DataSourceID="SqlDataSource1" ForeColor="#333333"
                                                GridLines="None" OnRowDataBound="GridView1_RowDataBound">
                                                <RowStyle BackColor="#E3EAEB" Font-Names="verdana" Font-Size="Small" HorizontalAlign="Left" />
                                                <Columns>
                                                    <asp:BoundField DataField="State Name" HeaderText="State Name" SortExpression="State Name" />
                                                    <asp:BoundField DataField="District Name" HeaderText="District Name" SortExpression="District Name" />
                                                    <asp:BoundField DataField="Taluk Name" HeaderText="Taluk Name" SortExpression="Taluk Name" />
                                                    <asp:HyperLinkField DataNavigateUrlFields="PGC NO" DataNavigateUrlFormatString="~/ViewGrievance.aspx?pgc_no={0}"
                                                        DataTextField="PGC NO" HeaderText="PGC No" Text="PGC No" />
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
                                                <FooterStyle BackColor="#1C5E55" Font-Bold="True" Font-Names="verdana" Font-Size="Small"
                                                    ForeColor="White" HorizontalAlign="Left" />
                                                <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                                                <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                                                <HeaderStyle BackColor="#1C5E55" Font-Bold="True" Font-Names="verdana" Font-Size="Small"
                                                    ForeColor="White" HorizontalAlign="Left" />
                                                <EditRowStyle BackColor="#7C6F57" />
                                                <AlternatingRowStyle BackColor="White" />
                                            </asp:GridView>
                                            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                                                SelectCommand="PGCCell_Abs_Pendency_AllDept_Details_Qry" SelectCommandType="StoredProcedure">
                                                <SelectParameters>
                                                    <asp:ControlParameter ControlID="HScode" DefaultValue="0" Name="Scode" PropertyName="Value"
                                                        Type="String" />
                                                    <asp:ControlParameter ControlID="HDcode" DefaultValue="" Name="Dcode" PropertyName="Value"
                                                        Type="String" />
                                                    <asp:ControlParameter ControlID="Hyr" DefaultValue="0" Name="yr" PropertyName="Value"
                                                        Type="String" />
                                                    <asp:ControlParameter ControlID="Hdeptcode" DefaultValue="0" Name="deptcode" PropertyName="Value"
                                                        Type="Int16" />
                                                    <asp:ControlParameter ControlID="Hofficecode" DefaultValue="0" Name="officecode"
                                                        PropertyName="Value" Type="Int16" />
                                                    <asp:ControlParameter ControlID="hcat" DefaultValue="0" Name="cat" PropertyName="Value"
                                                        Type="Int16" />
                                                    <asp:ControlParameter ControlID="HTalukcode" DefaultValue="0" Name="Talukcode" PropertyName="Value"
                                                        Type="String" />
                                                </SelectParameters>
                                            </asp:SqlDataSource>
                                            &nbsp;
                                            <asp:HiddenField ID="HScode" runat="server" />
                                            <asp:HiddenField ID="HDcode" runat="server" />
                                            <asp:HiddenField ID="Hdeptcode" runat="server" />
                                            <asp:HiddenField ID="Hofficecode" runat="server" />
                                            <asp:HiddenField ID="hcat" runat="server" />
                                            <asp:HiddenField ID="Hyr" runat="server" />
                                            <asp:HiddenField ID="HTalukcode" runat="server" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </asp:Panel>
                    </div>
                </div>
            </div>

            <br />

        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="Link_Print" />
        </Triggers>
    </asp:UpdatePanel>
</asp:Content>
