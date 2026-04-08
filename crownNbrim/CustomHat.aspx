<%@ Page Title="Bespoke Collection" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="CustomHat.aspx.cs" Inherits="crownNbrim.CustomHat" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="max-w-[1600px] mx-auto px-4 md:px-8 py-24">
        <div class="max-w-4xl mx-auto space-y-16">
            <div class="space-y-4">
                <p class="productive-label">Commission</p>
                <h1 class="expressive-h1 text-6xl">Bespoke <br /> Structures</h1>
                <p class="text-lg text-[#525252] leading-relaxed max-w-xl">
                    Crafting your unique vision into a physical masterpiece. Please describe the silhouette, materiality, and soul of the desired piece.
                </p>
            </div>

            <asp:UpdatePanel ID="BespokeUpdatePanel" runat="server">
                <ContentTemplate>
                    <asp:Panel ID="InquiryFormPanel" runat="server" CssClass="space-y-16 bg-white border border-[#E0E0E0] p-8 md:p-16 shadow-sm">
                        <div class="grid grid-cols-1 md:grid-cols-2 gap-12">
                            <div class="space-y-2">
                                <label class="productive-label text-[10px]">Desired Silhouette</label>
                                <asp:DropDownList runat="server" CssClass="carbon-input font-bold uppercase tracking-widest">
                                    <asp:ListItem>Fedora</asp:ListItem>
                                    <asp:ListItem>Panama</asp:ListItem>
                                    <asp:ListItem>Western</asp:ListItem>
                                    <asp:ListItem>Avant-Garde</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="space-y-2">
                                 <label class="productive-label text-[10px]">Material Preference</label>
                                 <asp:DropDownList runat="server" CssClass="carbon-input font-bold uppercase tracking-widest">
                                     <asp:ListItem>Beaver Felt</asp:ListItem>
                                     <asp:ListItem>Grade 10 Toquilla</asp:ListItem>
                                     <asp:ListItem>Silk Hybrid</asp:ListItem>
                                 </asp:DropDownList>
                            </div>
                        </div>

                        <div class="space-y-2">
                             <label class="productive-label text-[10px]">Technical Manifesto</label>
                             <asp:TextBox runat="server" TextMode="MultiLine" Rows="5" CssClass="carbon-input leading-relaxed" Placeholder="Describe the weight, the brim, the soul..."></asp:TextBox>
                        </div>

                        <div class="grid grid-cols-1 md:grid-cols-2 gap-12 pt-8 border-t border-[#E0E0E0]">
                            <div class="space-y-2">
                                <label class="productive-label text-[10px]">Legal Name</label>
                                <asp:TextBox runat="server" CssClass="carbon-input"></asp:TextBox>
                            </div>
                            <div class="space-y-2">
                                 <label class="productive-label text-[10px]">Email Contact</label>
                                 <asp:TextBox runat="server" TextMode="Email" CssClass="carbon-input"></asp:TextBox>
                            </div>
                        </div>

                        <div class="pt-8">
                            <asp:LinkButton runat="server" OnClick="SubmitInquiry_Click" CssClass="btn-primary">
                                <span>Request Consultation</span>
                                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="square" stroke-width="2" d="M14 5l7 7m0 0l-7 7m7-7H3"/></svg>
                            </asp:LinkButton>
                        </div>
                    </asp:Panel>

                    <asp:Panel ID="SuccessPanel" runat="server" Visible="false" CssClass="bg-[#F4F4F4] border border-[#E0E0E0] p-16 text-center space-y-8 animate-in">
                        <div class="space-y-4">
                            <p class="productive-label text-black opacity-30 italic">Transmission Received</p>
                            <h2 class="text-4xl font-bold tracking-tight">VISION DOCUMENTED</h2>
                            <p class="text-sm text-[#525252] max-w-sm mx-auto">One of our master milliners will review your manifest and reach out within 48 cycles.</p>
                        </div>
                        <div class="pt-8">
                            <a href="Default.aspx" class="btn-ghost px-16">Return to Archives</a>
                        </div>
                    </asp:Panel>
                </ContentTemplate>
            </asp:UpdatePanel>
        </div>
    </div>
</asp:Content>
