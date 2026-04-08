<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="crownNbrim._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Hero Section: Split Screen Aesthetic -->
    <section class="relative w-full h-[60vh] md:h-[70vh] bg-wavy-split overflow-hidden flex items-center justify-center">
        <!-- Floating Center Image Base Shape -->
       <div class="relative z-10 w-64 h-64 md:w-96 md:h-96">
           <div class="absolute inset-0 bg-crown-charcoal/5 backdrop-blur-sm rounded-full drop-shadow-2xl border border-white/10 flex items-center justify-center -rotate-12 transition-transform hover:rotate-0 duration-700">
                <svg class="w-24 h-24 md:w-32 md:h-32 text-crown-charcoal opacity-90" fill="currentColor" viewBox="0 0 24 24">
                    <path d="M2 18V20H22V18H18C16.8954 18 16 17.1046 16 16V10C16 7.79086 14.2091 6 12 6C9.79086 6 8 7.79086 8 10V16C8 17.1046 7.10457 18 6 18H2Z" />
                    <path d="M7 10C7 7.23858 9.23858 5 12 5C14.7614 5 17 7.23858 17 10V16H7V10Z" opacity="0.5"/>
                </svg>
           </div>
       </div>

        <!-- Massive Serif Text Overlaid -->
        <div class="absolute inset-0 flex items-center justify-center pointer-events-none z-0">
            <h1 class="font-display text-5xl md:text-8xl lg:text-[10rem] font-bold text-center tracking-tighter text-crown-charcoal/20 select-none uppercase">
                THE<br />FORMAL<br />COLLECTION
            </h1>
        </div>

        <div class="absolute bottom-8 left-1/2 -translate-x-1/2 z-20">
            <p class="font-display italic text-sm md:text-base tracking-widest text-crown-charcoal/60 uppercase">Elevated Essentials for the Modern Head</p>
        </div>
    </section>

    <asp:UpdatePanel ID="UpdatePanelProducts" runat="server">
        <ContentTemplate>
            <!-- Text-Based Category Navigation (Horizontal Scroll) -->
            <nav class="max-w-7xl mx-auto px-4 py-12 flex overflow-x-auto border-b border-crown-charcoal/10 hide-scrollbar space-x-12">
                <asp:LinkButton runat="server" OnClick="CategoryFilter_Click" CommandArgument="ALL" CssClass="font-display font-medium text-lg text-crown-charcoal hover:text-crown-cyan border-b-2 border-transparent hover:border-crown-cyan transition-all whitespace-nowrap px-2 uppercase">all</asp:LinkButton>
                <asp:LinkButton runat="server" OnClick="CategoryFilter_Click" CommandArgument="SNAPBACKS" CssClass="font-display font-medium text-lg text-crown-charcoal/50 hover:text-crown-charcoal border-b-2 border-transparent hover:border-crown-charcoal transition-all whitespace-nowrap px-2 uppercase">snapbacks</asp:LinkButton>
                <asp:LinkButton runat="server" OnClick="CategoryFilter_Click" CommandArgument="FEDORAS" CssClass="font-display font-medium text-lg text-crown-charcoal/50 hover:text-crown-charcoal border-b-2 border-transparent hover:border-crown-charcoal transition-all whitespace-nowrap px-2 uppercase">fedoras</asp:LinkButton>
                <asp:LinkButton runat="server" OnClick="CategoryFilter_Click" CommandArgument="BEANIES" CssClass="font-display font-medium text-lg text-crown-charcoal/50 hover:text-crown-charcoal border-b-2 border-transparent hover:border-crown-charcoal transition-all whitespace-nowrap px-2 uppercase">beanies</asp:LinkButton>
                <asp:LinkButton runat="server" OnClick="CategoryFilter_Click" CommandArgument="PANAMAS" CssClass="font-display font-medium text-lg text-crown-charcoal/50 hover:text-crown-charcoal border-b-2 border-transparent hover:border-crown-charcoal transition-all whitespace-nowrap px-2 uppercase">panamas</asp:LinkButton>
            </nav>

            <!-- Featured Grid (2-Column Minimalist) -->
            <section class="max-w-7xl mx-auto px-4 py-24">
                <div class="grid grid-cols-1 md:grid-cols-2 gap-x-12 gap-y-32">
                    <asp:Repeater ID="ProductRepeater" runat="server">
                        <ItemTemplate>
                            <div class="group relative flex flex-col">
                                <!-- Full Bleed Image Container -->
                                <a href='<%# "ProductDetails.aspx?id=" + Eval("Id") %>' class="relative block w-full aspect-[5/6] mb-10 overflow-hidden bg-[#F9F8F6] rounded-sm group-hover:shadow-[0_60px_90px_-20px_rgba(0,0,0,0.12)] transition-all duration-[1.2s] ease-[cubic-bezier(0.19,1,0.22,1)]">
                                    <img src='<%# Eval("ImageUrl") %>' alt='<%# Eval("Name") %>' class="w-full h-full object-cover scale-100 group-hover:scale-110 transition-transform duration-[1.5s] ease-[cubic-bezier(0.19,1,0.22,1)]" />
                                    
                                    <!-- Overlay Gradient for Depth -->
                                    <div class="absolute inset-0 bg-gradient-to-t from-black/5 to-transparent opacity-60"></div>
                                    
                                    <!-- Premium Floating Add-to-Bag (Hidden by default) -->
                                    <div class="absolute inset-0 flex items-center justify-center opacity-0 group-hover:opacity-100 transition-opacity duration-500 z-20 pointer-events-none">
                                        <asp:LinkButton runat="server" OnClick="AddToCart_Click" CommandArgument='<%# Eval("Id") %>' 
                                                       OnClientClick="showAddedFeedback(this)" 
                                                       CssClass="pointer-events-auto flex items-center space-x-3 px-8 py-4 bg-white/90 backdrop-blur-md text-crown-charcoal rounded-full shadow-2xl hover:bg-crown-charcoal hover:text-white transition-all duration-300 translate-y-4 group-hover:translate-y-0">
                                            <span class="text-[10px] font-bold tracking-[0.2em] uppercase">Add to My Bag</span>
                                            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="square" stroke-linejoin="miter" stroke-width="2" d="M12 4v16m8-8H4"/></svg>
                                        </asp:LinkButton>
                                    </div>
                            <div class="bg-white p-8 group relative flex flex-col items-start space-y-12 hover:bg-[#F4F4F4] transition-colors duration-300">
                                <a href='<%# "ProductDetails.aspx?id=" + Eval("Id") %>' class="w-full aspect-square relative bg-[#F4F4F4] p-4">
                                    <img src='<%# Eval("ImageUrl") %>' 
                                         class="w-full h-full object-contain mix-blend-multiply transition-transform duration-700 group-hover:scale-105" 
                                         alt='<%# Eval("Name") %>' />
                                </a>
                                
                                <div class="w-full space-y-4">
                                    <div class="space-y-1">
                                        <p class="productive-label text-[10px] text-black/30"><%# Eval("Category") %></p>
                                        <h3 class="text-sm font-bold uppercase tracking-widest text-black underline-offset-4 group-hover:underline"><%# Eval("Name") %></h3>
                                    </div>
                                    <div class="flex justify-between items-center pt-4 border-t border-[#E0E0E0]">
                                        <span class="text-sm font-bold"><%# Eval("Price", "{0:C}") %></span>
                                        <asp:LinkButton ID="AddToCartBtn" runat="server" OnClick="AddToCart_Click" CommandArgument='<%# Eval("Id") %>'
                                                       CssClass="text-[10px] font-bold uppercase tracking-widest bg-black text-white px-4 py-2 opacity-0 group-hover:opacity-100 transition-opacity">
                                            Command
                                        </asp:LinkButton>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </ContentTemplate>
        </asp:UpdatePanel>
    </div>

    <!-- Feedback Styles & Scripts -->
    <style>
    .hide-scrollbar::-webkit-scrollbar { display: none; }
    .hide-scrollbar { -ms-overflow-style: none; scrollbar-width: none; }
    
    @keyframes subtle-fade-in {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }
    .animate-in { animation: subtle-fade-in 0.8s cubic-bezier(0.19, 1, 0.22, 1) forwards; }
    </style>

    <script>
        function showAddedFeedback(btn) {
            // Subtle button animation feedback
            btn.innerHTML = '<span class="text-[10px] font-bold tracking-[0.2em] uppercase">Added to Bag</span>';
            btn.classList.add('bg-crown-charcoal', 'text-white');
            
            setTimeout(() => {
                btn.innerHTML = '<span class="text-[10px] font-bold tracking-[0.2em] uppercase">Add to My Bag</span>' + 
                              '<svg class="w-4 h-4 ml-3" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="square" stroke-linejoin="miter" stroke-width="2" d="M12 4v16m8-8H4"/></svg>';
                btn.classList.remove('bg-crown-charcoal', 'text-white');
            }, 2000);
        }
    </script>
</asp:Content>
