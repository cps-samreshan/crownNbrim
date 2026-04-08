<%@ Page Title="Cart" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="crownNbrim.Cart" %>

<<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="max-w-[1600px] mx-auto px-4 md:px-8 py-24">
        <div class="flex flex-col md:flex-row justify-between items-end mb-16 border-b border-black pb-8">
            <div class="space-y-4">
                <p class="productive-label">Shopping Archive</p>
                <h1 class="text-4xl font-bold tracking-tight">Your Selection</h1>
            </div>
            <a href="Default.aspx" class="text-xs font-bold uppercase tracking-widest hover:text-[#525252]">Continue Shopping</a>
        </div>
        
        <asp:UpdatePanel ID="CartUpdatePanel" runat="server">
            <ContentTemplate>
                <div class="flex flex-col lg:flex-row gap-16">
                    <!-- Cart Items Table-ish -->
                    <div class="lg:w-2/3 space-y-px bg-[#E0E0E0] border border-[#E0E0E0]">
                        <asp:Repeater ID="CartRepeater" runat="server" OnItemCommand="CartRepeater_ItemCommand">
                            <ItemTemplate>
                                <div class="bg-white p-6 flex flex-col md:flex-row items-center justify-between gap-8 group hover:bg-[#F4F4F4] transition-colors">
                                    <div class="flex items-center space-x-6 w-full md:w-auto">
                                        <img src='<%# Eval("ImageUrl") %>' alt='<%# Eval("ProductName") %>' class="w-20 h-20 bg-[#F4F4F4] object-contain p-2" />
                                        <div class="space-y-1">
                                            <h3 class="text-sm font-bold uppercase tracking-widest"><%# Eval("ProductName") %></h3>
                                            <p class="productive-label text-[10px] text-[#525252]"><%# Eval("Price", "{0:C}") %></p>
                                        </div>
                                    </div>
                                    
                                    <div class="flex items-center justify-between w-full md:w-auto md:space-x-16">
                                        <div class="flex items-center border border-[#E0E0E0] bg-white">
                                            <asp:LinkButton ID="DecBtn" runat="server" CommandName="Decrease" CommandArgument='<%# Eval("ProductId") %>' 
                                                           CssClass="w-10 h-10 flex items-center justify-center hover:bg-[#F4F4F4]">&minus;</asp:LinkButton>
                                            <span class="w-10 text-center text-xs font-bold"><%# Eval("Quantity") %></span>
                                            <asp:LinkButton ID="IncBtn" runat="server" CommandName="Increase" CommandArgument='<%# Eval("ProductId") %>' 
                                                           CssClass="w-10 h-10 flex items-center justify-center hover:bg-[#F4F4F4]">&plus;</asp:LinkButton>
                                        </div>
                                        <span class="text-sm font-bold tabular-nums w-24 text-right"><%# Eval("Total", "{0:C}") %></span>
                                        <asp:LinkButton ID="RemoveBtn" runat="server" CommandName="Remove" CommandArgument='<%# Eval("ProductId") %>' 
                                                       CssClass="p-2 hover:bg-black text-[#525252] hover:text-white transition-colors">
                                            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="square" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"/></svg>
                                        </asp:LinkButton>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>

                        <asp:PlaceHolder ID="EmptyCartPlaceholder" runat="server" Visible="false">
                            <div class="bg-white py-24 text-center">
                                <p class="productive-label opacity-30">The archive is empty.</p>
                            </div>
                        </asp:PlaceHolder>
                    </div>

                    <!-- Summary Block -->
                    <div class="lg:w-1/3">
                        <div class="bg-[#F4F4F4] border border-[#E0E0E0] p-8 space-y-8 sticky top-24">
                            <h2 class="productive-label border-b border-[#E0E0E0] pb-4">Order Ledger</h2>
                            <div class="space-y-4">
                                <div class="flex justify-between items-end">
                                    <span class="text-sm font-medium text-[#525252]">Subtotal</span>
                                    <span class="text-3xl font-bold tracking-tighter tabular-nums"><asp:Literal ID="SubtotalLiteral" runat="server"></asp:Literal></span>
                                </div>
                                <p class="text-[11px] text-[#525252] leading-relaxed">System-calculated shipping and duties will be applied at final authorization.</p>
                            </div>
                            <a href="Checkout.aspx" class="btn-primary">
                                <span>Proceed to Authorization</span>
                                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="square" stroke-width="2" d="M14 5l7 7m0 0l-7 7m7-7H3"/></svg>
                            </a>
                        </div>
                    </div>
                </div>
            </ContentTemplate>
        </asp:UpdatePanel>
    </div>
</asp:Content>