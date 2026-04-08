<%@ Page Title="Cart" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="crownNbrim.Cart" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="max-w-4xl mx-auto px-4 py-16">
        <h1 class="font-display text-4xl mb-8 font-medium">Shopping Bag</h1>
        
        <div class="w-full overflow-x-auto">
            <asp:GridView ID="CartGridView" runat="server" AutoGenerateColumns="False" 
                          CssClass="w-full text-left" GridLines="None" 
                          OnRowCommand="CartGridView_RowCommand" ShowHeaderWhenEmpty="true">
                <HeaderStyle CssClass="border-b border-crown-charcoal/10 font-sans text-sm tracking-widest text-crown-charcoal/60 uppercase" />
                <RowStyle CssClass="border-b border-crown-charcoal/5" />
                <EmptyDataTemplate>
                    <div class="py-12 text-center text-crown-charcoal/60 font-sans">
                        Your bag is currently empty.
                    </div>
                </EmptyDataTemplate>
                <Columns>
                    <asp:BoundField DataField="ProductName" HeaderText="Product">
                        <ItemStyle CssClass="py-4 font-display font-medium text-lg text-crown-charcoal" />
                    </asp:BoundField>
                    <asp:BoundField DataField="Price" HeaderText="Price" DataFormatString="{0:C}">
                         <ItemStyle CssClass="py-4 font-sans text-crown-charcoal/80" />
                    </asp:BoundField>
                    <asp:BoundField DataField="Quantity" HeaderText="Quantity">
                        <ItemStyle CssClass="py-4 font-sans text-crown-charcoal/80" />
                    </asp:BoundField>
                    <asp:BoundField DataField="Total" HeaderText="Total" DataFormatString="{0:C}">
                        <ItemStyle CssClass="py-4 font-sans font-medium text-crown-charcoal" />
                    </asp:BoundField>
                    <asp:TemplateField>
                        <ItemStyle CssClass="py-4 text-right" />
                        <ItemTemplate>
                            <asp:Button runat="server" CommandName="RemoveItem" CommandArgument='<%# Eval("ProductId") %>' 
                                        Text="Remove" CssClass="text-xs text-crown-charcoal/40 hover:text-crown-crimson transition-colors font-sans uppercase tracking-wider bg-transparent border-none cursor-pointer p-0" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>

        <asp:Panel ID="CheckoutPanel" runat="server" CssClass="mt-12 flex flex-col md:flex-row justify-between items-center gap-6 border-t border-crown-charcoal/10 pt-8">
            <div class="text-2xl font-sans font-medium text-crown-charcoal">
                Total: <asp:Label ID="CartTotalLabel" runat="server" Text="$0.00"></asp:Label>
            </div>
            <a href="Checkout.aspx" class="inline-block px-10 py-4 bg-crown-charcoal text-crown-cream hover:bg-crown-crimson transition-colors font-sans uppercase tracking-widest text-sm font-medium">Proceed to Checkout</a>
        </asp:Panel>
    </div>
</asp:Content>