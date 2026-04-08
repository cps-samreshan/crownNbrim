<%@ Page Title="Product Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ProductDetails.aspx.cs" Inherits="crownNbrim.ProductDetails" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
                        <div>
                            <div class="flex items-center space-x-3 mb-4">
                                <span class="text-[11px] font-bold tracking-[0.3em] text-crown-crimson uppercase">
                                    <asp:Literal ID="CategoryLabel" runat="server"></asp:Literal>
                                </span>
                                <span class="w-12 h-[1px] bg-crown-charcoal/10"></span>
                            </div>
                            <h1 class="font-display text-5xl md:text-6xl lg:text-7xl font-medium tracking-tight text-crown-charcoal leading-none">
                                <asp:Literal ID="ProductNameLabel" runat="server"></asp:Literal>
                            </h1>
                            <p class="font-sans text-lg text-crown-charcoal/50 uppercase tracking-[0.2em] mt-6">
                                <asp:Literal ID="ProductSubtitleLabel" runat="server"></asp:Literal>
                            </p>
                        </div>

                        <div class="font-display font-medium text-4xl text-crown-charcoal tabular-nums">
                            <asp:Literal ID="ProductPriceLabel" runat="server"></asp:Literal>
                        </div>

                        <div class="prose prose-crown prose-lg max-w-none">
                            <p class="font-sans text-crown-charcoal/70 leading-relaxed text-lg italic">
                                <asp:Literal ID="ProductDescriptionLiteral" runat="server"></asp:Literal>
                            </p>
                        </div>

                        <div class="pt-8 space-y-6">
                            <asp:LinkButton ID="AddToCartBtn" runat="server" OnClick="AddToCart_Click" 
                                           CssClass="relative group/btn flex items-center justify-center w-full py-6 bg-crown-charcoal text-crown-cream overflow-hidden transition-all duration-700 hover:bg-crown-cyan shadow-2xl shadow-crown-charcoal/20">
                                <span class="relative z-10 font-bold tracking-[0.3em] text-xs uppercase">Add to My Bag</span>
                                <div class="absolute inset-0 bg-crown-crimson translate-y-full group-hover/btn:translate-y-0 transition-transform duration-500 ease-out opacity-10"></div>
                            </asp:LinkButton>
                            
                            <div class="flex items-center justify-between py-6 border-t border-crown-charcoal/5">
                                <div class="flex items-center space-x-4">
                                    <div class="w-2 h-2 rounded-full bg-green-500 animate-pulse"></div>
                                    <span class="text-[10px] font-bold tracking-widest text-crown-charcoal/40 uppercase">In Stock • Ready to ship</span>
                                </div>
                                <div class="flex space-x-4">
                                     <button type="button" class="text-crown-charcoal/30 hover:text-crown-crimson transition-colors">
                                         <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path d="M4.318 6.318a4.5 4.5 0 000 6.364L12 20.364l7.682-7.682a4.5 4.5 0 00-6.364-6.364L12 7.636l-1.318-1.318a4.5 4.5 0 00-6.364 0z" stroke-width="1.5"/></svg>
                                     </button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </ContentTemplate>
        </asp:UpdatePanel>

        <!-- Upsell / Related Section (Refining the hat store experience) -->
        <section class="mt-40">
            <div class="flex flex-col items-center mb-16">
                <h2 class="font-display text-4xl mb-4 italic">You might also like...</h2>
                <div class="w-24 h-1 bg-crown-cyan"></div>
            </div>
            <!-- Standard Grid here or Repeater simplified -->
             <div class="grid grid-cols-1 md:grid-cols-3 gap-12">
                 <div class="p-8 bg-white border border-crown-charcoal/5 rounded-3xl hover:shadow-2xl transition-all duration-500 group cursor-pointer">
                     <span class="text-[10px] font-bold text-crown-charcoal/30 tracking-[0.2em] uppercase">Care Accessory</span>
                     <h4 class="font-display text-2xl mt-2 group-hover:text-crown-cyan transition-colors">Brim Stiffener Spray</h4>
                     <p class="mt-4 text-crown-charcoal/60 text-sm italic">Keep your fedora sharp and structured forever.</p>
                 </div>
                 <div class="p-8 bg-white border border-crown-charcoal/5 rounded-3xl hover:shadow-2xl transition-all duration-500 group cursor-pointer">
                     <span class="text-[10px] font-bold text-crown-charcoal/30 tracking-[0.2em] uppercase">Premium Upgrade</span>
                     <h4 class="font-display text-2xl mt-2 group-hover:text-crown-cyan transition-colors">Silk Lining Service</h4>
                     <p class="mt-4 text-crown-charcoal/60 text-sm italic">Upgrade to a 100% mulberry silk interior lining.</p>
                 </div>
                 <div class="p-8 bg-white border border-crown-charcoal/5 rounded-3xl hover:shadow-2xl transition-all duration-500 group cursor-pointer">
                     <span class="text-[10px] font-bold text-crown-charcoal/30 tracking-[0.2em] uppercase">Protection</span>
                     <h4 class="font-display text-2xl mt-2 group-hover:text-crown-cyan transition-colors">Luxury Hat Box</h4>
                     <p class="mt-4 text-crown-charcoal/60 text-sm italic">A bespoke cedar storage box for your collection.</p>
                 </div>
             </div>
        </section>
    </div>
</asp:Content>
