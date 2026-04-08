<%@ Page Title="Finalize Commission" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Checkout.aspx.cs" Inherits="crownNbrim.Checkout" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="max-w-[1600px] mx-auto px-4 md:px-8 py-24">
        <div class="mb-16 border-b border-[#E0E0E0] pb-8">
            <p class="productive-label text-[#525252] mb-2">Checkout</p>
            <h1 class="text-4xl font-bold tracking-tight">Final Authorization</h1>
        </div>

        <asp:UpdatePanel ID="CheckoutUpdatePanel" runat="server">
            <ContentTemplate>
                <asp:Panel ID="CheckoutFormPanel" runat="server">
                    <div class="grid grid-cols-1 lg:grid-cols-12 gap-16">
                        
                        <!-- Form Section -->
                        <div class="lg:col-span-7 space-y-16">
                            <section class="space-y-8">
                                <h3 class="productive-label border-b border-[#E0E0E0] pb-4">01. Destination Manifest</h3>
                                <div class="grid grid-cols-1 md:grid-cols-2 gap-8">
                                    <div class="space-y-2">
                                        <label class="productive-label text-[10px]">Recipient Full Name</label>
                                        <asp:TextBox ID="NameBox" runat="server" CssClass="carbon-input" placeholder="e.g. Julian Vane"></asp:TextBox>
                                    </div>
                                    <div class="space-y-2">
                                        <label class="productive-label text-[10px]">Physical Address</label>
                                        <asp:TextBox ID="AddressBox" runat="server" CssClass="carbon-input" placeholder="e.g. 122 Custom St, London"></asp:TextBox>
                                    </div>
                                </div>
                            </section>

                            <section class="space-y-8">
                                <h3 class="productive-label border-b border-[#E0E0E0] pb-4">02. Value Transfer</h3>
                                <div class="bg-[#F4F4F4] p-8 border border-[#E0E0E0]">
                                    <div class="space-y-2">
                                        <label class="productive-label text-[10px]">Vault Card Identifier</label>
                                        <asp:TextBox ID="CardBox" runat="server" CssClass="carbon-input font-mono" placeholder="0000 0000 0000 0000"></asp:TextBox>
                                    </div>
                                </div>
                            </section>
                            
                            <div class="pt-8">
                                <asp:LinkButton ID="PlaceOrderBtn" runat="server" OnClick="PlaceOrderBtn_Click" CssClass="btn-primary">
                                    <span>Authorized Commission</span>
                                    <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="square" stroke-width="2" d="M14 5l7 7m0 0l-7 7m7-7H3"/></svg>
                                </asp:LinkButton>
                            </div>
                        </div>

                        <!-- Summary Section -->
                        <div class="lg:col-span-5">
                            <aside class="sticky top-32 bg-white border border-[#E0E0E0]">
                                <div class="p-6 border-b border-[#E0E0E0] bg-[#F4F4F4]">
                                    <h3 class="productive-label text-black">Commission Summary</h3>
                                </div>
                                <div class="p-6 space-y-6">
                                    <asp:Repeater ID="OrderItemsRepeater" runat="server">
                                        <ItemTemplate>
                                            <div class="flex justify-between items-start text-xs">
                                                <div class="space-y-1">
                                                    <p class="font-bold uppercase"><%# Eval("ProductName") %></p>
                                                    <p class="text-[#525252] tracking-widest"><%# Eval("Quantity") %> x <%# Eval("Price", "{0:C}") %></p>
                                                </div>
                                                <p class="font-bold"><%# Eval("Total", "{0:C}") %></p>
                                            </div>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                    
                                    <div class="border-t border-[#E0E0E0] pt-6 flex justify-between items-end">
                                        <span class="productive-label">Total Valuation</span>
                                        <span class="text-3xl font-bold tracking-tighter tabular-nums text-black">
                                            <asp:Literal ID="TotalLabel" runat="server"></asp:Literal>
                                        </span>
                                    </div>
                                </div>
                            </aside>
                        </div>
                    </div>
                </asp:Panel>

                <!-- Success State -->
                <asp:Panel ID="OrderSuccessPanel" runat="server" Visible="false" CssClass="bg-[#F4F4F4] border border-[#E0E0E0] p-16 text-center space-y-8 animate-in">
                    <div class="space-y-4">
                        <p class="productive-label text-black opacity-30 italic">Process Finalized</p>
                        <h2 class="text-4xl font-bold tracking-tight italic">COMMISSION AUTHORIZED</h2>
                        <div class="py-12 border-y border-[#E0E0E0] max-w-sm mx-auto space-y-2">
                             <p class="productive-label text-[10px]">Reference Number</p>
                             <p class="text-2xl font-mono font-bold tracking-widest"><asp:Literal ID="OrderNumberLiteral" runat="server"></asp:Literal></p>
                        </div>
                        <p class="text-sm text-[#525252] max-w-sm mx-auto">Your manifest has been archived. You can view your commission history in the Order Archive.</p>
                    </div>
                    <div class="pt-8 flex flex-col md:flex-row justify-center gap-4">
                        <a href="/Account/Orders" class="btn-primary w-auto">View Order Archive</a>
                        <a href="/" class="btn-ghost w-auto px-12">Return to Collections</a>
                    </div>
                </asp:Panel>
            </ContentTemplate>
        </asp:UpdatePanel>
    </div>
</asp:Content>