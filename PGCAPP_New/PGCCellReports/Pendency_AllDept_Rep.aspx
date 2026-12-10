<%@ Page Title="PGC Cell All Department Pendency Report" Language="C#" MasterPageFile="~/PGC/PGCSite.Master" AutoEventWireup="true" CodePage="65001" CodeBehind="Pendency_AllDept_Rep.aspx.cs" Inherits="PGCAPP_New.PGCCellReports.Pendency_AllDept_Rep" %>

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
                                    <h5>Department Wise Report</h5>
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
                                            <asp:Label ID="Label5" runat="server" Text="Year"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: white">*</span>
                                            <div class="form-group">
                                                <asp:DropDownList ID="DDL_Year" CssClass="form-control" runat="server" DataSourceID="SqlDataSource6" DataTextField="Year_name" DataValueField="Year_name">
                                                </asp:DropDownList>
                                                <asp:SqlDataSource ID="SqlDataSource6" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="Year_Combo_Qry" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="DDL_Year" Display="None" ErrorMessage="Select Year" ForeColor="Red" InitialValue="-- Select Year --" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator6_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator6_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator6">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>

                                        <div class="col-sm-2">
                                            <asp:Label ID="Label1" runat="server" Text="W" Style="color: white"></asp:Label>
                                            <div class="form-group">
                                                <asp:Button ID="Cmd_Show" CssClass="btn btn-primary btn-block btn-lg" runat="server" Text="Show" ValidationGroup="VGroup3" OnClick="Cmd_Show_Click" />

                                            </div>
                                        </div>

                                        <div class="col-sm-2">
                                            <asp:Label ID="Label7" runat="server" Text="W" Style="color: white"></asp:Label>
                                            <div class="form-group">
                                                <asp:Button ID="Cmd_Excel" CssClass="btn btn-secondary btn-block btn-lg" runat="server" Text="Export to Excel" ValidationGroup="VGroup3" OnClick="Cmd_Excel_Click" />
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-sm-12">

                                            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
                                                DataSourceID="SqlDataSource4" CellPadding="4" ForeColor="#333333"
                                                GridLines="None" OnRowDataBound="GridView1_RowDataBound">
                                                <AlternatingRowStyle BackColor="White" />
                                                <Columns>
                                                    <asp:BoundField DataField="Scode" HeaderText="Scode" SortExpression="Scode" />
                                                    <asp:BoundField DataField="Dcode" HeaderText="Dcode" SortExpression="Dcode" />
                                                    <asp:BoundField DataField="Year" HeaderText="Year" SortExpression="Year" />
                                                    <asp:BoundField DataField="action_dept" HeaderText="action_dept" SortExpression="action_dept" />
                                                    <asp:BoundField DataField="office_code" HeaderText="office_code" SortExpression="office_code" />
                                                    <asp:BoundField DataField="Department" HeaderText="Department" SortExpression="Department" />
                                                    <asp:BoundField DataField="Office Name" HeaderText="Office Name" SortExpression="Office Name" />
                                                    <asp:HyperLinkField DataNavigateUrlFields="scode,dcode,year,action_dept,office_Code,Talukcode"
                                                        DataNavigateUrlFormatString="~/PGCCellReports/Abs_Pendency_AllDept_Rep_Details.aspx?scode={0}&amp;dcode={1}&amp;yr={2}&amp;deptcode={3}&amp;officecode={4}&amp;cat=1&amp;talukcode={5}"
                                                        DataTextField="Government" HeaderText="Government" Text="Government"
                                                        /> <%-- Target="_blank"--%>
                                                    <asp:BoundField DataField="Government" HeaderText="Government" SortExpression="Government" />
                                                    <asp:HyperLinkField DataNavigateUrlFields="scode,dcode,year,action_dept,office_Code,Talukcode"
                                                        DataNavigateUrlFormatString="~/PGCCellReports/Abs_Pendency_AllDept_Rep_Details.aspx?scode={0}&amp;dcode={1}&amp;yr={2}&amp;deptcode={3}&amp;officecode={4}&amp;cat=2&amp;talukcode={5}"
                                                        DataTextField="DC Office" HeaderText="DC Office" Text="DC Office"
                                                         /><%-- Target="_blank"--%>
                                                    <asp:BoundField DataField="DC Office" HeaderText="DC Office" SortExpression="DC Office" />
                                                    <asp:HyperLinkField DataNavigateUrlFields="scode,dcode,year,action_dept,office_Code,Talukcode"
                                                        DataNavigateUrlFormatString="~/PGCCellReports/Abs_Pendency_AllDept_Rep_Details.aspx?scode={0}&amp;dcode={1}&amp;yr={2}&amp;deptcode={3}&amp;officecode={4}&amp;cat=3&amp;talukcode={5}"
                                                        DataTextField="DC Priorty" HeaderText="DC Priorty" Text="DC Priorty"
                                                         /><%-- Target="_blank"--%>
                                                    <asp:BoundField DataField="DC Priorty" HeaderText="DC Priorty" SortExpression="DC Priorty" />
                                                    <asp:HyperLinkField DataNavigateUrlFields="scode,dcode,year,action_dept,office_Code,Talukcode"
                                                        DataNavigateUrlFormatString="~/PGCCellReports/Abs_Pendency_AllDept_Rep_Details.aspx?scode={0}&amp;dcode={1}&amp;yr={2}&amp;deptcode={3}&amp;officecode={4}&amp;cat=4&amp;talukcode={5}"
                                                        DataTextField="Janaspandana" HeaderText="Janaspandana" Text="Janaspandana"
                                                         /><%-- Target="_blank"--%>
                                                    <asp:BoundField DataField="Janaspandana" HeaderText="Janaspandana" SortExpression="Janaspandana" />
                                                    <asp:HyperLinkField DataNavigateUrlFields="scode,dcode,year,action_dept,office_Code,Talukcode"
                                                        DataNavigateUrlFormatString="~/PGCCellReports/Abs_Pendency_AllDept_Rep_Details.aspx?scode={0}&amp;dcode={1}&amp;yr={2}&amp;deptcode={3}&amp;officecode={4}&amp;cat=5&amp;talukcode={5}"
                                                        DataTextField="PGC" HeaderText="PGC" Text="PGC" 
                                                       
                                                        /> <%-- Target="_blank"--%>
                                                    <asp:BoundField DataField="PGC" HeaderText="PGC" SortExpression="PGC" />
                                                    <asp:HyperLinkField DataNavigateUrlFields="scode,dcode,year,action_dept,office_Code,Talukcode"
                                                        DataNavigateUrlFormatString="~/PGCCellReports/Abs_Pendency_AllDept_Rep_Details.aspx?scode={0}&amp;dcode={1}&amp;yr={2}&amp;deptcode={3}&amp;officecode={4}&amp;cat=6&amp;talukcode={5}"
                                                        DataTextField="Phone in Programme" HeaderText="Phone in Programme"
                                                        Text="Phone in Programme"  /> <%-- Target="_blank"--%>
                                                    <asp:BoundField DataField="Phone in Programme" HeaderText="Phone in Programme" SortExpression="Phone in Programme" />
                                                    <asp:HyperLinkField DataNavigateUrlFields="scode,dcode,year,action_dept,office_Code,Talukcode"
                                                        DataNavigateUrlFormatString="~/PGCCellReports/Abs_Pendency_AllDept_Rep_Details.aspx?scode={0}&amp;dcode={1}&amp;yr={2}&amp;deptcode={3}&amp;officecode={4}&amp;cat=7&amp;talukcode={5}"
                                                        DataTextField="News Paper" HeaderText="News Paper" Text="News Paper"
                                                         /> <%-- Target="_blank"--%>
                                                    <asp:BoundField DataField="News Paper" HeaderText="News Paper" SortExpression="News Paper" />
                                                    <asp:HyperLinkField DataNavigateUrlFields="scode,dcode,year,action_dept,office_Code,Talukcode"
                                                        DataNavigateUrlFormatString="~/PGCCellReports/Abs_Pendency_AllDept_Rep_Details.aspx?scode={0}&amp;dcode={1}&amp;yr={2}&amp;deptcode={3}&amp;officecode={4}&amp;cat=8&amp;talukcode={5}"
                                                        DataTextField="By Public" HeaderText="By Public " Text="By Public "
                                                         /> <%-- Target="_blank"--%>
                                                    <asp:BoundField DataField="By Public" HeaderText="By Public" SortExpression="By Public" />
                                                    <asp:BoundField DataField="Total" HeaderText="Total" SortExpression="Total" />
                                                </Columns>
                                                <EditRowStyle BackColor="#7C6F57" />
                                                <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                                                <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                                                <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                                                <RowStyle BackColor="#E3EAEB" />
                                                <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                                                <SortedAscendingCellStyle BackColor="#F8FAFA" />
                                                <SortedAscendingHeaderStyle BackColor="#246B61" />
                                                <SortedDescendingCellStyle BackColor="#D4DFE1" />
                                                <SortedDescendingHeaderStyle BackColor="#15524A" />
                                            </asp:GridView>
                                            <asp:SqlDataSource ID="SqlDataSource4" runat="server"
                                                ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                                                SelectCommand="PGCCell_Pendency_AllDept_Rep" SelectCommandType="StoredProcedure">
                                                <SelectParameters>
                                                    <asp:SessionParameter Name="Scode" SessionField="Statecode" Type="String" />
                                                    <asp:SessionParameter Name="Dcode" SessionField="Distcode" Type="String" />
                                                    <asp:ControlParameter ControlID="DDL_Year" DefaultValue="0" Name="yr"
                                                        PropertyName="SelectedValue" Type="String" />
                                                    <asp:ControlParameter ControlID="DDL_Taluk" DefaultValue="0" Name="Talukcode"
                                                        PropertyName="SelectedValue" Type="String" />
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


