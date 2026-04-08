<%@ Page Title="Checkout" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Checkout.aspx.cs" Inherits="crownNbrim.Checkout" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="max-w-4xl mx-auto px-4 py-16">
        <h1 class="font-display text-4xl mb-8 font-medium">Checkout</h1>
        
        <asp:Panel ID="OrderSuccessPanel" runat="server" Visible="false" CssClass="p-8 bg-green-50 border border-green-200 text-green-800 text-center mb-8">
            <h2 class="text-2xl font-display mb-2">Order Confirmed!</h2>
            <p class="font-sans">Thank you for your purchase. Your order number is #<asp:Label ID="OrderNumberLabel" runat="server"></asp:Label>.</p>
        </asp:Panel>
        
        <asp:Panel ID="CheckoutFormPanel" runat="server">
            <div class="grid grid-cols-1 md:grid-cols-2 gap-12">
                <!-- Shipping Info -->
                <div class="space-y-6">
                    <h2 class="font-display text-2xl font-medium border-b border-crown-charcoal/10 pb-2">Shipping Information</h2>
                    
                    <div class="space-y-4">
                        <div>
                            <label class="block font-sans text-sm font-medium text-crown-charcoal mb-1">Full Name</label>
                            <asp:TextBox ID="FullNameTextBox" runat="server" CssClass="w-full px-4 py-2 bg-transparent border border-crown-charcoal/20 focus:border-crown-cyan focus:outline-none transition-colors" required="true"></asp:TextBox>
                        </div>
                        <div>
                            <label class="block font-sans text-sm font-medium text-crown-charcoal mb-1">Shipping Address</label>
                            <asp:TextBox ID="AddressTextBox" runat="server" CssClass="w-full px-4 py-2 bg-transparent border border-crown-charcoal/20 focus:border-crown-cyan focus:outline-none transition-colors" required="true"></asp:TextBox>
                        </div>
                        <div class="grid grid-cols-2 gap-4">
                            <div>
                                <label class="block font-sans text-sm font-medium text-crown-charcoal mb-1">City</label>
                                <asp:TextBox ID="CityTextBox" runat="server" CssClass="w-full px-4 py-2 bg-transparent border border-crown-charcoal/20 focus:border-crown-cyan focus:outline-none transition-colors" required="true"></asp:TextBox>
                            </div>
                            <div>
                                <label class="block font-sans text-sm font-medium text-crown-charcoal mb-1">Postal Code</label>
                                <asp:TextBox ID="ZipTextBox" runat="server" CssClass="w-full px-4 py-2 bg-transparent border border-crown-charcoal/20 focus:border-crown-cyan focus:outline-none transition-colors" required="true"></asp:TextBox>
                            </div>
                        </div>
                        <div>
                            <label class="block font-sans text-sm font-medium text-crown-charcoal mb-1">Email</label>
                            <asp:TextBox ID="EmailTextBox" runat="server" TextMode="Email" CssClass="w-full px-4 py-2 bg-transparent border border-crown-charcoal/20 focus:border-crown-cyan focus:outline-none transition-colors" required="true"></asp:TextBox>
                        </div>
                    </div>
                </div>

                <!-- Payment Info (Mock) & Summary -->
                <div class="space-y-6">
                    <h2 class="font-display text-2xl font-medium border-b border-crown-charcoal/10 pb-2">Payment</h2>
                    
                    <div class="p-6 bg-crown-charcoal/5 border border-crown-charcoal/10 space-y-4">
                        <p class="font-sans text-sm text-crown-charcoal/60 mb-2 justify-center">Payment API integration goes here. For now, click Confirm Order to complete Mock Checkout.</p>
                        <!-- Space for Stripe / PayPal -->
                    </div>

                    <div class="bg-crown-cream p-6 border border-crown-charcoal/10 mt-8">
                        <h3 class="font-display text-xl font-medium mb-4">Order Summary</h3>
                        <div class="flex justify-between items-center mb-4">
                            <span class="font-sans text-crown-charcoal/80">Total Items:</span>
                            <span class="font-sans font-medium"><asp:Label ID="TotalItemsLabel" runat="server"></asp:Label></span>
                        </div>
                        <div class="flex justify-between items-center text-lg border-t border-crown-charcoal/10 pt-4">
                            <span class="font-display font-medium">Order Total:</span>
                            <span class="font-sans font-medium"><asp:Label ID="OrderTotalLabel" runat="server"></asp:Label></span>
                        </div>
                    </div>

                    <asp:Button ID="ConfirmOrderBtn" runat="server" Text="CONFIRM ORDER" OnClick="ConfirmOrderBtn_Click" 
                                CssClass="w-full mt-6 py-4 bg-crown-charcoal text-crown-cream hover:bg-crown-crimson transition-colors font-sans uppercase tracking-widest text-sm font-medium cursor-pointer border-none" />
                </div>
            </div>
        </asp:Panel>
    </div>
</asp:Content>