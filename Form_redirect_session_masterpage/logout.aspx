<%@ Page Title="Logout" Language="C#" MasterPageFile="Site1.Master"
    AutoEventWireup="true" CodeBehind="Logout.aspx.cs"
    Inherits="Form_redirect_session_masterpage.Logout" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Logout</title>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="message-box">
        <h1 class="h4 fw-bold">Logging you out...</h1>
        <p class="mt-3">Redirecting to login page...</p>
    </div>
</asp:Content>
