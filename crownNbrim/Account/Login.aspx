<%@ Page Title="Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="crownNbrim.Account.Login" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="min-h-screen flex items-center justify-center bg-[#F4F4F4] px-6">
        <div class="max-w-xl w-full bg-white border border-[#E0E0E0] p-8 md:p-16 space-y-12 animate-in shadow-sm">
            <div class="space-y-4">
                <p class="productive-label">Authentication</p>
                <h2 class="expressive-h1 text-4xl font-bold">Member <br /> Portal</h2>
            </div>
            
            <asp:UpdatePanel ID="LoginUpdatePanel" runat="server">
                <ContentTemplate>
                    <div class="space-y-10">
                        <div class="space-y-2">
                            <label class="productive-label text-[10px]">Email Identity</label>
                            <asp:TextBox ID="EmailBox" runat="server" CssClass="carbon-input" placeholder="e.g. milliner@crown.com"></asp:TextBox>
                        </div>
                        
                        <div class="space-y-2">
                            <label class="productive-label text-[10px]">Passcode</label>
                            <asp:TextBox ID="PasswordBox" runat="server" TextMode="Password" CssClass="carbon-input" placeholder="••••••••"></asp:TextBox>
                        </div>

                        <asp:Label ID="ErrorLabel" runat="server" CssClass="block text-[10px] font-bold text-black border-l-2 border-black pl-4 py-2" Visible="false"></asp:Label>

                        <div class="pt-8">
                            <asp:Button ID="LoginBtn" runat="server" OnClick="LoginBtn_Click" Text="Authorize Access" 
                                       CssClass="btn-primary" />
                        </div>
                    </div>
                </ContentTemplate>
            </asp:UpdatePanel>

            <div class="pt-12 border-t border-[#E0E0E0]">
                <a href="Register.aspx" class="text-xs font-semibold hover:underline">Apply for residency</a>
            </div>
        </div>
    </div>

    <style>
        .animate-in {
            animation: slide-up 1.2s cubic-bezier(0.19, 1, 0.22, 1) forwards;
        }
        @keyframes slide-up {
            from { opacity: 0; transform: translateY(40px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</asp:Content>
