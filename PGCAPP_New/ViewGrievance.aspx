<%@ Page Title="" Language="C#" MasterPageFile="~/MainSite.Master" AutoEventWireup="true" CodeBehind="ViewGrievance.aspx.cs" Inherits="PGCAPP_New.ViewGrievance" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" ScriptMode="Release">
    </asp:ScriptManager>

    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <br />
            <div class="container-fluid">
                <div class="row">

                    <div class="col-md-8 mx-auto">
                        <asp:Panel ID="Panel2" runat="server">
                            <div class="card">
                                <div class="card-header">
                                    <h5>View Grievance</h5>
                                    <asp:HiddenField ID="hidCSRF" runat="server" />

                                </div>
                                <div class="card-body">
                                    <div class="row">
                                        <div class="col-md-3">
                                        </div>
                                        <div class="col-md-3">
                                        </div>
                                        <div class="col-md-3">
                                            <asp:LinkButton ID="Link_Print" CssClass="btn btn-secondary btn-sm" runat="server" OnClick="Link_Print_Click">Print Page</asp:LinkButton>
                                            <br /><br />
                                        </div>
                                        <div class="col-md-3">
                                            <asp:Button ID="Cmd_Close" CssClass="btn btn-info  btn-sm" runat="server" Text="Close" OnClick="Cmd_Close_Click" />
                                        </div>
                                        
                                    </div>
                                    <div class="row">
                                        <div class="col-12">
                                            <asp:DetailsView ID="DetailsView1" runat="server" align="center"
                                                AutoGenerateRows="False" CellPadding="4" DataKeyNames="PGC NO"
                                                DataSourceID="SqlDataSource1" ForeColor="#333333" GridLines="None">
                                                <FooterStyle BackColor="#1C5E55" Font-Bold="True" Font-Names="Verdana"
                                                    Font-Size="Small" ForeColor="White" />
                                                <RowStyle BackColor="#E3EAEB" Font-Names="Verdana" Font-Size="Small"
                                                    HorizontalAlign="Left" />
                                                <PagerStyle BackColor="#666666" Font-Names="Verdana" Font-Size="Small"
                                                    ForeColor="White" HorizontalAlign="Center" />
                                                <Fields>
                                                    <asp:BoundField DataField="State Name" HeaderText="State Name"
                                                        SortExpression="State Name" />
                                                    <asp:BoundField DataField="District Name" HeaderText="District Name"
                                                        SortExpression="District Name" />
                                                    <asp:BoundField DataField="Taluk Name" HeaderText="Taluk Name"
                                                        SortExpression="Taluk Name" />
                                                    <asp:BoundField DataField="PGC NO" HeaderText="PGC NO" ReadOnly="True"
                                                        SortExpression="PGC NO" />
                                                    <asp:BoundField DataField="PGC Name" HeaderText="PGC Name"
                                                        SortExpression="PGC Name" />
                                                    <asp:BoundField DataField="PGC Date" HeaderText="PGC Date" ReadOnly="True"
                                                        SortExpression="PGC Date" />
                                                    <asp:BoundField DataField="Subject" HeaderText="Subject"
                                                        SortExpression="Subject" />
                                                    <asp:HyperLinkField DataNavigateUrlFields="pgc no"
                                                        DataNavigateUrlFormatString="~/PGCOfficers/Imgletter.aspx?pgc_no={0}"
                                                        HeaderText="Letter Image" Target="_blank" Text="Letter Image" />
                                                    <asp:BoundField DataField="Action Dept" HeaderText="Action Dept"
                                                        SortExpression="Action Dept" />
                                                    <asp:BoundField DataField="Office Name" HeaderText="Office Name"
                                                        SortExpression="Office Name" />
                                                    <asp:TemplateField HeaderText="Action Taken Details"
                                                        SortExpression="Action Taken Details">
                                                        <EditItemTemplate>
                                                            <asp:Label ID="Label1" runat="server"
                                                                Text='<%# Eval("[Action Taken Details]") %>'></asp:Label>
                                                        </EditItemTemplate>
                                                        <InsertItemTemplate>
                                                            <asp:TextBox ID="TextBox1" runat="server"
                                                                Text='<%# Bind("[Action Taken Details]") %>'></asp:TextBox>
                                                        </InsertItemTemplate>
                                                        <ItemTemplate>
                                                            <asp:Label ID="Label1" runat="server"
                                                                Text='<%# Eval("[Action Taken Details]") %>'></asp:Label>

                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:BoundField DataField="Category" HeaderText="Category"
                                                        SortExpression="Category" />
                                                    <asp:BoundField DataField="PGC Status" HeaderText="PGC Status" ReadOnly="True"
                                                        SortExpression="PGC Status" />
                                                    <asp:BoundField DataField="Closed Date" HeaderText="Closed Date"
                                                        ReadOnly="True" SortExpression="Closed Date" />
                                                </Fields>
                                                <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                                                <EditRowStyle BackColor="#7C6F57" />
                                                <CommandRowStyle BackColor="#C5BBAF" Font-Bold="True" />
                                                <FieldHeaderStyle BackColor="#D0D0D0" Font-Bold="True" />
                                                <AlternatingRowStyle BackColor="White" />
                                            </asp:DetailsView>
                                            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                                                ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                                                SelectCommand="Track_Grievance_Grid" SelectCommandType="StoredProcedure">
                                                <SelectParameters>
                                                    <asp:ControlParameter ControlID="HPGCno" DefaultValue="0" Name="Pgcno"
                                                        PropertyName="Value" Type="String" />
                                                </SelectParameters>
                                            </asp:SqlDataSource>
                                            <asp:HiddenField ID="HPGCno" runat="server" />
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

