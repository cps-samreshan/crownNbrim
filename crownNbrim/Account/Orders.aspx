<%@ Page Title="Order Archive" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Orders.aspx.cs" Inherits="crownNbrim.Account.Orders" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="max-w-[1600px] mx-auto px-4 md:px-8 py-24">
        <div class="flex flex-col md:flex-row justify-between items-start mb-16 gap-8 border-b border-[#E0E0E0] pb-8">
            <div class="space-y-2">
                <nav class="flex items-center space-x-2 productive-label text-[10px] text-[#525252]">
                    <a href="/" class="hover:text-black">Member</a>
                    <span>/</span>
                    <span class="text-black">Commissions Archive</span>
                </nav>
                <h1 class="text-4xl font-bold tracking-tight">Your Portfolio</h1>
            </div>
        </div>

        <asp:UpdatePanel ID="OrdersUpdatePanel" runat="server">
            <ContentTemplate>
                <section class="bg-white border border-[#E0E0E0]">
                    <div class="p-6 border-b border-[#E0E0E0] flex justify-between items-center bg-[#F4F4F4]">
                        <h3 class="productive-label text-black">Historical Ledger</h3>
                        <span class="text-[10px] font-semibold opacity-40 uppercase tracking-widest">Chronological View</span>
                    </div>

                    <div class="overflow-x-auto">
                        <table class="w-full text-left border-collapse">
                            <thead class="bg-[#F4F4F4] border-b border-[#E0E0E0]">
                                <tr>
                                    <th class="p-4 productive-label text-[10px]">Reference ID</th>
                                    <th class="p-4 productive-label text-[10px]">Date</th>
                                    <th class="p-4 productive-label text-[10px]">Valuation</th>
                                    <th class="p-4 productive-label text-[10px]">Status</th>
                                    <th class="p-4 productive-label text-[10px] text-right">Details</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-[#E0E0E0]">
                                <asp:Repeater ID="OrdersRepeater" runat="server">
                                    <ItemTemplate>
                                        <tr class="hover:bg-[#F4F4F4] transition-colors group">
                                            <td class="p-4 text-xs font-bold font-mono"><%# Eval("OrderNumber") %></td>
                                            <td class="p-4 text-xs text-[#525252]"><%# Eval("OrderDate", "{0:MMM dd, yyyy}") %></td>
                                            <td class="p-4 text-xs font-bold tabular-nums"><%# Eval("TotalAmount", "{0:C}") %></td>
                                            <td class="p-4">
                                                <span class="inline-flex items-center px-2 py-1 text-[9px] font-bold uppercase tracking-widest bg-black text-white">
                                                    <%# Eval("Status") %>
                                                </span>
                                            </td>
                                            <td class="p-4 text-right">
                                                <button type="button" class="text-[10px] font-bold uppercase tracking-widest text-[#525252] hover:text-black">Manifest</button>
                                            </td>
                                        </tr>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </tbody>
                        </table>
                        
                        <asp:PlaceHolder ID="EmptyOrdersPlaceholder" runat="server" Visible="false">
                            <div class="py-32 text-center space-y-4">
                                <p class="productive-label opacity-20 italic">No historical commissions found</p>
                                <a href="/Default.aspx" class="inline-block text-xs font-bold underline decoration-black underline-offset-4">Explore Archives</a>
                            </div>
                        </asp:PlaceHolder>
                    </div>
                </section>
            </ContentTemplate>
        </asp:UpdatePanel>
    </div>
</asp:Content>
