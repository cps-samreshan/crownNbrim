<%@ Page Title="Seller Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="crownNbrim.Seller.Dashboard" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="max-w-[1600px] mx-auto px-4 md:px-8 py-12">
        <!-- Systematic Dashboard Header -->
        <header class="flex flex-col md:flex-row justify-between items-start mb-16 gap-8 border-b border-[#E0E0E0] pb-8">
            <div class="space-y-2">
                <nav class="flex items-center space-x-2 productive-label text-[10px] text-[#525252]">
                    <a href="/" class="hover:text-black">L'Atelier</a>
                    <span>/</span>
                    <span class="text-black">Studio Console</span>
                </nav>
                <h1 class="text-4xl font-bold tracking-tight">
                    <asp:Literal ID="StoreNameLabel" runat="server"></asp:Literal>
                </h1>
            </div>
            
            <button type="button" onclick="openAddProductModal()" class="btn-primary flex items-center space-x-4 md:w-auto">
                <span>New Commission</span>
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="square" stroke-width="2" d="M12 4v16m8-8H4"/></svg>
            </button>
        </header>

        <!-- Stats: Systematic Layout -->
        <div class="grid grid-cols-1 md:grid-cols-3 gap-px bg-[#E0E0E0] border border-[#E0E0E0] mb-24">
            <div class="p-8 bg-white space-y-4">
                <p class="productive-label text-[10px]">Active Inventory</p>
                <p class="text-5xl font-bold tracking-tighter tabular-nums"><asp:Literal ID="TotalListingsLabel" runat="server" Text="0"></asp:Literal></p>
            </div>
            <div class="p-8 bg-white space-y-4">
                <p class="productive-label text-[10px]">Atelier Status</p>
                <div class="flex items-center space-x-2">
                    <span class="w-2 h-2 bg-black"></span>
                    <span class="text-sm font-semibold uppercase">Verified Milliner</span>
                </div>
            </div>
            <div class="p-8 bg-white space-y-4">
                <p class="productive-label text-[10px]">Digital Signature</p>
                <p class="text-[10px] font-mono opacity-40">C&B-AUT-001928</p>
            </div>
        </div>

        <!-- Structured Inventory Table -->
        <section class="bg-white border border-[#E0E0E0]">
            <div class="p-6 border-b border-[#E0E0E0] flex justify-between items-center bg-[#F4F4F4]">
                <h3 class="productive-label text-black">Inventory Manifesto</h3>
                <span class="text-[10px] font-semibold opacity-40">Showing all registered pieces</span>
            </div>

            <asp:UpdatePanel ID="InventoryUpdatePanel" runat="server">
                <ContentTemplate>
                    <div class="overflow-x-auto">
                        <table class="w-full text-left border-collapse">
                            <thead class="bg-[#F4F4F4] border-b border-[#E0E0E0]">
                                <tr>
                                    <th class="p-4 productive-label text-[10px]">Product / Category</th>
                                    <th class="p-4 productive-label text-[10px]">Value</th>
                                    <th class="p-4 productive-label text-[10px] text-right">Actions</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-[#E0E0E0]">
                                <asp:Repeater ID="InventoryRepeater" runat="server">
                                    <ItemTemplate>
                                        <tr class="hover:bg-[#F4F4F4] transition-colors group">
                                            <td class="p-4">
                                                <div class="flex items-center space-x-4">
                                                    <img src='<%# Eval("ImageUrl") %>' class="w-10 h-10 bg-[#F4F4F4] object-contain" />
                                                    <div class="space-y-0.5">
                                                        <p class="text-sm font-bold uppercase tracking-wider"><%# Eval("Name") %></p>
                                                        <p class="text-[10px] text-[#525252] uppercase"><%# Eval("Category") %></p>
                                                    </div>
                                                </div>
                                            </td>
                                            <td class="p-4 text-sm font-bold"><%# Eval("Price", "{0:C}") %></td>
                                            <td class="p-4 text-right">
                                                <button type="button" class="text-[10px] font-bold uppercase tracking-widest text-[#525252] hover:text-black">Adjust</button>
                                            </td>
                                        </tr>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </tbody>
                        </table>
                        
                        <asp:PlaceHolder ID="EmptyInventoryPlaceholder" runat="server">
                            <div class="py-24 text-center">
                                <p class="productive-label opacity-20">No active assets registered</p>
                            </div>
                        </asp:PlaceHolder>
                    </div>
                </ContentTemplate>
            </asp:UpdatePanel>
        </section>
    </div>

    <!-- Add Product: Carbon Modal Style -->
    <div id="addProductModal" class="fixed inset-0 z-[200] hidden items-center justify-center p-4">
        <div class="absolute inset-0 bg-[#393939]/70 backdrop-blur-sm" onclick="closeAddProductModal()"></div>
        <div class="relative bg-white w-full max-w-4xl shadow-2xl flex flex-col max-h-[90vh]">
            <div class="p-8 border-b border-[#E0E0E0] flex justify-between items-center bg-[#F4F4F4]">
                <div class="space-y-1">
                    <p class="productive-label">New Asset</p>
                    <h2 class="text-2xl font-bold tracking-tight">Commission Listing</h2>
                </div>
                <button type="button" onclick="closeAddProductModal()" class="p-2 hover:bg-[#E0E0E0]">
                    <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="square" d="M6 18L18 6M6 6l12 12"/></svg>
                </button>
            </div>
            
            <div class="overflow-y-auto p-12">
                <asp:UpdatePanel ID="AddProductUpdatePanel" runat="server">
                    <ContentTemplate>
                            <div class="space-y-8">
                                <div class="space-y-2">
                                    <label class="productive-label text-[10px]">Product Name</label>
                                    <asp:TextBox ID="NewHatName" runat="server" CssClass="carbon-input"></asp:TextBox>
                                </div>
                                <div class="space-y-2">
                                    <label class="productive-label text-[10px]">Price ($)</label>
                                    <asp:TextBox ID="NewHatPrice" runat="server" CssClass="carbon-input"></asp:TextBox>
                                </div>
                                <div class="space-y-2">
                                    <label class="productive-label text-[10px]">Category</label>
                                    <asp:DropDownList ID="NewHatCategory" runat="server" CssClass="carbon-input font-bold uppercase tracking-widest">
                                        <asp:ListItem>FEDORAS</asp:ListItem>
                                        <asp:ListItem>SNAPBACKS</asp:ListItem>
                                        <asp:ListItem>BEANIES</asp:ListItem>
                                        <asp:ListItem>PANAMAS</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>
                            <div class="space-y-8">
                                <div class="space-y-2">
                                    <label class="productive-label text-[10px]">Image URL</label>
                                    <asp:TextBox ID="NewHatImage" runat="server" CssClass="carbon-input" placeholder="https://..."></asp:TextBox>
                                </div>
                                <div class="space-y-2">
                                    <label class="productive-label text-[10px]">Description Manifest</label>
                                    <asp:TextBox ID="NewHatDescription" runat="server" TextMode="MultiLine" Rows="5" CssClass="carbon-input leading-relaxed"></asp:TextBox>
                                </div>
                            </div>

                        <div class="flex justify-end space-x-6 mt-16 pt-8 border-t border-[#E0E0E0]">
                            <button type="button" onclick="closeAddProductModal()" class="text-xs font-bold uppercase tracking-widest text-[#525252] hover:text-black">Cancel</button>
                            <asp:Button ID="SaveHatBtn" runat="server" OnClick="SaveHatBtn_Click" Text="Initialize Commission" 
                                       CssClass="btn-primary" />
                        </div>
                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>
        </div>
    </div>

    <script>
        function openAddProductModal() {
            const modal = document.getElementById('addProductModal');
            modal.classList.remove('hidden');
            modal.classList.add('flex');
            document.body.style.overflow = 'hidden';
        }
        function closeAddProductModal() {
            const modal = document.getElementById('addProductModal');
            modal.classList.add('hidden');
            modal.classList.remove('flex');
            document.body.style.overflow = '';
        }
    </script>
</asp:Content>
