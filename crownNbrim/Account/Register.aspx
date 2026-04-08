<%@ Page Title="Register" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="crownNbrim.Account.Register" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="min-h-screen flex items-center justify-center bg-[#F4F4F4] px-6 py-24">
        <div class="max-w-2xl w-full bg-white border border-[#E0E0E0] p-8 md:p-16 space-y-16 animate-in shadow-sm">
            <div class="space-y-4">
                <p class="productive-label">Onboarding</p>
                <h2 class="expressive-h1 text-4xl font-bold">Atelier <br /> Residency</h2>
            </div>
            
            <asp:UpdatePanel ID="RegisterUpdatePanel" runat="server">
                <ContentTemplate>
                    <!-- Role Selection: Carbon Styled -->
                    <div class="flex border border-[#E0E0E0] mb-12">
                        <asp:LinkButton ID="BuyerRoleBtn" runat="server" OnClick="SelectRole_Click" CommandArgument="Buyer" 
                                       CssClass='<%# GetRoleClass("Buyer") %>'>
                            <span class="productive-label">Collector</span>
                        </asp:LinkButton>
                        <asp:LinkButton ID="SellerRoleBtn" runat="server" OnClick="SelectRole_Click" CommandArgument="Seller" 
                                       CssClass='<%# GetRoleClass("Seller") %>'>
                            <span class="productive-label">Milliner</span>
                        </asp:LinkButton>
                    </div>

                        <div class="space-y-12">
                            <div class="grid grid-cols-1 md:grid-cols-2 gap-12">
                                <div class="space-y-2">
                                    <label class="productive-label text-[10px]">Legal Name</label>
                                    <asp:TextBox ID="UsernameBox" runat="server" CssClass="carbon-input"></asp:TextBox>
                                </div>
                                <div class="space-y-2">
                                    <label class="productive-label text-[10px]">Email</label>
                                    <asp:TextBox ID="EmailBox" runat="server" CssClass="carbon-input"></asp:TextBox>
                                </div>
                            </div>

                            <asp:PlaceHolder ID="StoreNameContainer" runat="server" Visible="false">
                                <div class="space-y-2 animate-in border-l-4 border-black pl-8">
                                    <label class="productive-label text-[10px]">Atelier Title</label>
                                    <asp:TextBox ID="StoreNameBox" runat="server" CssClass="carbon-input" placeholder="e.g. Studio Crown"></asp:TextBox>
                                </div>
                            </asp:PlaceHolder>
                            
                            <div class="space-y-2">
                                <label class="productive-label text-[10px]">Security Passcode</label>
                                <asp:TextBox ID="PasswordBox" runat="server" TextMode="Password" CssClass="carbon-input"></asp:TextBox>
                            </div>

                        <asp:Label ID="ErrorLabel" runat="server" CssClass="block text-[10px] font-bold text-black border-l-2 border-black pl-4 py-2" Visible="false"></asp:Label>

                        <div class="pt-8">
                            <asp:Button ID="RegisterBtn" runat="server" OnClick="RegisterBtn_Click" Text="Initialize Account" 
                                       CssClass="btn-primary" />
                        </div>
                    </div>
                </ContentTemplate>
            </asp:UpdatePanel>

            <div class="pt-12 border-t border-[#E0E0E0]">
                <a href="Login.aspx" class="text-xs font-semibold hover:underline">System Login</a>
            </div>
        </div>
    </div>

    <style>
        .animate-in { animation: slide-up 1.2s cubic-bezier(0.19, 1, 0.22, 1) forwards; }
        .animate-fade-in { animation: fade-in 0.5s ease-out forwards; }
        @keyframes slide-up { from { opacity: 0; transform: translateY(40px); } to { opacity: 1; transform: translateY(0); } }
        @keyframes fade-in { from { opacity: 0; } to { opacity: 1; } }
    </style>
</asp:Content>
