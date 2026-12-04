<%@ Page Title="" Language="C#" MasterPageFile="~/MainSite.Master" AutoEventWireup="true" CodeBehind="TrackGrievance.aspx.cs" Inherits="PGCAPP_New.TrackGrievance" %>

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
                    <div class="col-md-3">
                        <asp:Panel ID="Panel1" runat="server">
                            <div class="card">
                                <div class="card-header">
                                    <h5>Track Grievance</h5>
                                    <asp:HiddenField ID="hidCSRF" runat="server" />
                                </div>
                                <div class="card-body">
                                    <div class="form-group">
                                        <div class="row">
                                            <div class="col-12">
                                                <asp:Label ID="Label2" runat="server" Text="PGC No.:/ ಪಿಜಿಸಿ ಸಂಖ್ಯೆ :"></asp:Label>
                                                <div class="form-group">
                                                    <asp:TextBox ID="txt_PGCNo" class="form-control" runat="server" placeholder="PGCNo." AutoCompleteType="Disabled" ValidationGroup="VGroup1" MaxLength="14" TextMode="SingleLine"></asp:TextBox>
                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Enter PGC No." ControlToValidate="txt_PGCNo" Display="None" ValidationGroup="VGroup1" ForeColor="Red"></asp:RequiredFieldValidator>
                                                    <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator1_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator1_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator1">
                                                    </ajaxToolkit:ValidatorCalloutExtender>
                                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ErrorMessage="Special Characters not Allowd" ControlToValidate="txt_PGCNo" ValidationGroup="VGroup1" SetFocusOnError="True" Display="None" ForeColor="Red" ValidationExpression="[a-zA-Z0-9]+$"></asp:RegularExpressionValidator>
                                                    <ajaxToolkit:ValidatorCalloutExtender ID="RegularExpressionValidator1_ValidatorCalloutExtender" runat="server" BehaviorID="RegularExpressionValidator1_ValidatorCalloutExtender" TargetControlID="RegularExpressionValidator1">
                                                    </ajaxToolkit:ValidatorCalloutExtender>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <div class="row">
                                            <div class="col-2">
                                            </div>
                                            <div class="col-6">
                                                <asp:Image ID="Image1" runat="server" Width="140" Height="45" ImageUrl="~/Captcha.aspx" />
                                            </div>
                                            <div class="col-4">
                                                <asp:ImageButton ID="ImageButton2" runat="server" CausesValidation="False" ValidationGroup="VGroup1" Width="40" Height="45" ImageUrl="~/Imgs/refresh.jpg" />
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-12">
                                            <asp:Label ID="Label3" runat="server" Text="Captcha Here /ಕ್ಯಾಪ್ಚಾ ಕೋಡ್"></asp:Label>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_Captcha" class="form-control" runat="server" placeholder="Captcha Here" AutoCompleteType="Disabled" ValidationGroup="VGroup1"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Enter Captcha" ControlToValidate="txt_Captcha" Display="None" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup1"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator2_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator2_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator2">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ErrorMessage="Special Character not Allowed" ControlToValidate="txt_Captcha" Display="None" ForeColor="Red" SetFocusOnError="True" ValidationExpression="[a-zA-Z0-9]+$" ValidationGroup="VGroup1"></asp:RegularExpressionValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RegularExpressionValidator2_ValidatorCalloutExtender" runat="server" BehaviorID="RegularExpressionValidator2_ValidatorCalloutExtender" TargetControlID="RegularExpressionValidator2">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <div class="row">
                                            <div class="col-4">
                                                <asp:Button ID="Cmd_Submit" CssClass="btn btn-primary btn-block btn-sm" runat="server" Text="Submit" ValidationGroup="VGroup1" OnClick="Cmd_Submit_Click" />
                                            </div>
                                            <div class="col-3">
                                                <asp:Button ID="Cmd_Close" CssClass="btn btn-secondary btn-block btn-sm" runat="server" Text="Close" OnClick="Cmd_Close_Click" />
                                            </div>
                                            <div class="col-5">
                                                <asp:LinkButton ID="Link_Print" CssClass="btn btn-secondary btn-block btn-sm" runat="server" OnClick="Link_Print_Click">Print Page</asp:LinkButton>
                                                &nbsp;
                                            </div>
                                        </div>
                                    </div>
                                    <asp:UpdateProgress ID="updProgress" AssociatedUpdatePanelID="UpdatePanel1" runat="server">
                                        <ProgressTemplate>
                                            <div>
                                                <center> <img alt="progress" src="Imgs/waiting.gif" height="40"/>         Processing...</center>
                                            </div>
                                        </ProgressTemplate>
                                    </asp:UpdateProgress>
                                </div>
                            </div>
                        </asp:Panel>
                    </div>
                    <div class="col-md-9 mx-auto">
                        <asp:Panel ID="Panel2" runat="server">
                            <div class="card">
                                <div class="card-body">
                                    <div class="row">
                                        <div class="col-12">
                                             <asp:DetailsView ID="DetailsView1"  runat="server" Height="50px" AutoGenerateRows="False" DataKeyNames="PGC NO" DataSourceID="SqlDataSource1" CellPadding="4" ForeColor="#333333" GridLines="None" >
                                                 <AlternatingRowStyle BackColor="White" />
                                                 <CommandRowStyle BackColor="#D1DDF1" Font-Bold="True" />
                                                 <EditRowStyle BackColor="#2461BF" />
                                                 <FieldHeaderStyle BackColor="#DEE8F5" Font-Bold="True" />
                                                 <Fields>
                                                     <asp:BoundField DataField="State Name" HeaderText="State Name" SortExpression="State Name" />
                                                     <asp:BoundField DataField="District Name" HeaderText="District Name" SortExpression="District Name" />
                                                     <asp:BoundField DataField="Taluk Name" HeaderText="Taluk Name" SortExpression="Taluk Name" />
                                                     <asp:BoundField DataField="PGC NO" HeaderText="PGC NO" ReadOnly="True" SortExpression="PGC NO" />
                                                     <asp:BoundField DataField="PGC Name" HeaderText="PGC Name" SortExpression="PGC Name" />
                                                     <asp:BoundField DataField="PGC Date" HeaderText="PGC Date" ReadOnly="True" SortExpression="PGC Date" />
                                                     <asp:BoundField DataField="Subject" HeaderText="Subject" SortExpression="Subject" />
                                                     <asp:HyperLinkField DataNavigateUrlFields="pgc no" DataNavigateUrlFormatString="~/PGCOfficers/ImgLetter.aspx?pgc_no={0}" 
                                                      HeaderText="Letter Image" Target="_blank" Text="Letter Image" />
                                                     <asp:BoundField DataField="Action Dept" HeaderText="Action Dept" SortExpression="Action Dept" />
                                                     <asp:BoundField DataField="Office Name" HeaderText="Office Name" SortExpression="Office Name" />
                                                     <asp:BoundField DataField="Action Taken Details" HeaderText="Action Taken Details" ReadOnly="True" SortExpression="Action Taken Details" />
                                                     <asp:BoundField DataField="Category" HeaderText="Category" SortExpression="Category" />
                                                     <asp:BoundField DataField="PGC Status" HeaderText="PGC Status" ReadOnly="True" SortExpression="PGC Status" />
                                                     <asp:BoundField DataField="Closed Date" HeaderText="Closed Date" ReadOnly="True" SortExpression="Closed Date" />
                                                 </Fields>
                                                 <FooterStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                                                 <HeaderStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                                                 <PagerStyle BackColor="#2461BF" ForeColor="White" HorizontalAlign="Center" />
                                                 <RowStyle BackColor="#EFF3FB" />
                                             </asp:DetailsView>
                                             <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="Track_Grievance_Grid" SelectCommandType="StoredProcedure">
                                                 <SelectParameters>
                                                     <asp:ControlParameter ControlID="txt_PGCNo" DefaultValue="0" Name="Pgcno" PropertyName="Text" Type="String" />
                                                 </SelectParameters>
                                             </asp:SqlDataSource>
                                        </div>
                                    </div>
                                    <br />
                                    <div class="row">
                                        <div class="col-12">
                                            <asp:GridView ID="GridView1"  runat="server" AllowPaging="True" AutoGenerateColumns="False" CellPadding="4" DataSourceID="SqlDataSource2" ForeColor="#333333" GridLines="None" OnRowDataBound="GridView1_RowDataBound">
                                                <AlternatingRowStyle BackColor="White" />
                                                <Columns>
                                                    <asp:BoundField DataField="PGC_No" HeaderText="PGC_No" ReadOnly="True" SortExpression="PGC_No" />
                                                    <asp:BoundField DataField="SLNo" HeaderText="SLNo" ReadOnly="True" SortExpression="SLNo" />
                                                    <asp:BoundField DataField="Action_taken" HeaderText="Action_taken" ReadOnly="True" SortExpression="Action_taken" />
                                                    <asp:BoundField DataField="scanned_image_Path" HeaderText="scanned_image_Path" ReadOnly="True" SortExpression="scanned_image_Path" />
                                                    <asp:BoundField DataField="scanned_image_Type" HeaderText="scanned_image_Type" ReadOnly="True" SortExpression="scanned_image_Type" />
                                                    <asp:TemplateField HeaderText="Scanned Letter">
                                                      <ItemTemplate>
                                                        <asp:HyperLink ID="HyperLink2" runat="server"></asp:HyperLink>
                                                      </ItemTemplate>
                                                   </asp:TemplateField>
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
                                            <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="Officer_ActionTaken_Grid" SelectCommandType="StoredProcedure">
                                                <SelectParameters>
                                                    <asp:ControlParameter ControlID="txt_PGCNo" DefaultValue="0" Name="Pgcno" PropertyName="Text" Type="String" />
                                                </SelectParameters>
                                            </asp:SqlDataSource>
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
            <asp:PostBackTrigger ControlID="Cmd_Submit" />
            <asp:PostBackTrigger ControlID="Link_Print" />
        </Triggers>
    </asp:UpdatePanel>
</asp:Content>
