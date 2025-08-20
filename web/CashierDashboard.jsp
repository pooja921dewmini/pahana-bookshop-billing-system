<%@page import="java.text.SimpleDateFormat"%>
<%@page import="Dao.BillDAO.BillData"%>
<%@ page import="model.Book" %>
<%@ page import="model.Customer" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    List<Book> productList = (List<Book>) request.getAttribute("books");
    List<Customer> userList = (List<Customer>) request.getAttribute("customers"); 
    String errMsg = (String) request.getAttribute("error");
    List<BillData> transactionList = (List<BillData>) request.getAttribute("bills");
    SimpleDateFormat formatter = new SimpleDateFormat("yyyy-MM-dd HH:mm");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>Cashier Panel</title>
<style>
    /* Reset */
    *, *::before, *::after {
        box-sizing: border-box;
        margin: 0;
        padding: 0;
    }

    /* Body styling */
    body {
        font-family: 'Roboto', sans-serif;
        background-color: #1e293b;
        color: #f3f4f6;
        display: flex;
        height: 100vh;
    }

    /* Sidebar */
    .side-nav {
        width: 240px;
        background-color: #2d3a4b;
        color: #f3f4f6;
        display: flex;
        flex-direction: column;
        padding: 32px 20px;
        border-right: 3px solid #0d1117;
    }

    .side-nav h2 {
        font-size: 1.8rem;
        color: #cbd5e1;
        text-align: center;
        font-weight: bold;
        letter-spacing: 1.5px;
    }

    .side-nav nav a {
        font-size: 1rem;
        color: #e2e8f0;
        margin-bottom: 16px;
        padding: 12px 16px;
        border-radius: 8px;
        text-decoration: none;
        display: block;
        transition: background-color 0.3s ease, color 0.3s ease;
    }

    .side-nav nav a:hover,
    .side-nav nav a.active {
        background-color: #3b82f6;
        color: #1e293b;
    }

    .side-nav nav a.logout {
        margin-top: auto;
        background-color: #ef4444;
        color: #ffffff;
        font-weight: bold;
        border-radius: 8px;
        text-align: center;
        padding: 12px 16px;
        transition: background-color 0.3s ease;
    }

    .side-nav nav a.logout:hover {
        background-color: #b91c1c;
    }

    /* Main Content */
    .main-content {
        flex-grow: 1;
        background-color: #1e293b;
        padding: 40px 50px;
        overflow-y: auto;
        border-radius: 10px 0 0 10px;
        box-shadow: inset 0 0 20px rgba(0, 0, 0, 0.1);
    }

    h2.page-title {
        font-weight: bold;
        font-size: 2.5rem;
        color: #e2e8f0;
        border-left: 4px solid #3b82f6;
        padding-left: 16px;
    }

    .form-card {
        background-color: #334155;
        border-radius: 10px;
        padding: 32px;
        margin-bottom: 32px;
    }

    h3 {
        font-size: 1.3rem;
        color: #e2e8f0;
        margin-bottom: 24px;
        font-weight: bold;
    }

    label {
        font-size: 1rem;
        margin-bottom: 8px;
        color: #cbd5e1;
    }

    input, select, button {
        width: 100%;
        padding: 12px;
        border-radius: 8px;
        border: 1px solid #3b82f6;
        margin-bottom: 16px;
        background-color: #1e293b;
        color: #f3f4f6;
    }

    input::placeholder {
        color: #cbd5e1;
    }

    button {
        background-color: #3b82f6;
        border: none;
        font-size: 1.1rem;
        font-weight: bold;
        cursor: pointer;
        transition: background-color 0.3s ease;
    }

    button:hover {
        background-color: #2563eb;
    }

    /* Table styling */
    table {
        width: 100%;
        border-collapse: separate;
        border-spacing: 0;
        border-radius: 8px;
        overflow: hidden;
        background-color: #334155;
        box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
    }

    th, td {
        padding: 16px;
        color: #e2e8f0;
        text-align: left;
        border-bottom: 1px solid #3b82f6;
    }

    th {
        background-color: #1e293b;
    }

    tbody tr:nth-child(odd) {
        background-color: #2d3a4b;
    }

    tbody tr:nth-child(even) {
        background-color: #3b4d66;
    }

    tbody tr:hover {
        background-color: #2563eb;
        cursor: pointer;
    }

    .error-msg {
        background-color: #fda4af;
        border-left: 4px solid #ef4444;
        color: #991b1b;
        padding: 12px;
        margin-bottom: 30px;
        font-weight: bold;
        border-radius: 8px;
    }

    /* Responsive */
    @media (max-width: 768px) {
        body {
            flex-direction: column;
        }

        .side-nav {
            width: 100%;
            border-right: none;
            border-bottom: 1px solid #3b82f6;
            flex-direction: row;
            padding: 16px;
        }

        .main-content {
            padding: 20px;
            border-radius: 0;
        }
    }
</style>
</head>
<body>

<!-- Sidebar -->
<aside class="side-nav">
    <h2>🛒 Cashier Panel</h2>
    <nav>
        <a href="#" class="active" data-target="addCustomerSection">Add Customer</a>
        <a href="#" data-target="customerListSection">View Customers</a>
        <a href="#" data-target="generateBillSection">Generate Bill</a>
        <a href="#" data-target="pastBillsSection">Bill History</a>
        <a href="#" class="logout">Logout</a>
    </nav>
</aside>

<!-- Main Content -->
<main class="main-content">
    <h2 class="page-title">Cashier Dashboard</h2>

    <% if (errMsg != null) { %>
        <div class="error-msg"><%= errMsg %></div>
    <% } %>

    <!-- Add Customer Section -->
    <section id="addCustomerSection" class="form-card active-section">
        <h3>1. Add Customer</h3>
        <form action="${pageContext.request.contextPath}/cashier" method="post" novalidate>
            <input type="hidden" name="action" value="addCustomer"/>
            <label for="name">Name *</label>
            <input id="name" name="name" type="text" required placeholder="Customer Full Name" />

            <label for="phone">Phone</label>
            <input id="phone" name="phone" type="text" placeholder="e.g. +94 77 123 4567" />

            <label for="email">Email</label>
            <input id="email" name="email" type="email" placeholder="example@email.com" />

            <label for="address">Address</label>
            <input id="address" name="address" type="text" placeholder="Customer Address" />

            <button type="submit">Save Customer</button>
        </form>
    </section>

    <!-- Customer List Section -->
    <section id="customerListSection" class="form-card" style="display:none;">
        <h3>2. Customer List</h3>
        <% if (userList != null && !userList.isEmpty()) { %>
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Phone</th>
                        <th>Email</th>
                        <th>Address</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Customer c : userList) { %>
                        <tr>
                            <td><%= c.getId() %></td>
                            <td><%= c.getName() %></td>
                            <td><%= c.getPhone() %></td>
                            <td><%= c.getEmail() %></td>
                            <td><%= c.getAddress() %></td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        <% } else { %>
            <p style="color:#e2e8f0; font-style: italic;">No customers found.</p>
        <% } %>
    </section>

    <!-- Generate Bill Section -->
    <section id="generateBillSection" class="form-card" style="display:none;">
        <h3>3. Select Customer & Books to Generate Bill</h3>
        <form action="${pageContext.request.contextPath}/cashier" method="post" novalidate>
            <input type="hidden" name="action" value="createBill"/>

            <!-- Select Customer Dropdown -->
            <label for="customerSelect">Select Customer *</label>
            <select id="customerSelect" name="customerId" required>
                <option value="" disabled selected>-- Select a Customer --</option>
                <% if (userList != null && !userList.isEmpty()) {
                    for (Customer c : userList) { %>
                        <option value="<%= c.getId() %>"><%= c.getName() %> - <%= c.getPhone() %></option>
                <%  }
                } else { %>
                    <option disabled>No customers available</option>
                <% } %>
            </select>

            <!-- Books Table -->
            <table>
                <thead>
                    <tr>
                        <th>Select</th>
                        <th>Title</th>
                        <th>Stock</th>
                        <th>Price</th>
                        <th>Qty</th>
                    </tr>
                </thead>
                <tbody>
                <% if (productList != null && !productList.isEmpty()) {
                    for (Book b : productList) { %>
                        <tr>
                            <td>
                                <input type="checkbox" name="selected" value="<%= b.getId() %>" />
                            </td>
                            <td><%= b.getTitle() %></td>
                            <td><%= b.getStock() %></td>
                            <td>Rs. <%= b.getPrice() %></td>
                            <td>
                                <input type="number" 
                                       name="quantity_<%= b.getId() %>" 
                                       value="1" min="1" max="<%= Math.max(b.getStock(),1) %>" />
                            </td>
                        </tr>
                <%  }
                } else { %>
                    <tr><td colspan="5" style="text-align:center; color:#cbd5e1;">No books available</td></tr>
                <% } %>
                </tbody>
            </table>

            <button type="submit" style="margin-top: 24px;">Generate Bill</button>
        </form>
    </section>
                
     <!-- Past Bills Section -->
    <section id="pastBillsSection" class="form-card" style="display:none;">
        <h3>4. Past Bills</h3>
        <% if (transactionList != null && !transactionList.isEmpty()) { %>
            <table>
                <thead>
                    <tr>
                        <th>Bill ID</th>
                        <th>Customer</th>
                        <th>Date & Time</th>
                        <th>Total Amount (Rs.)</th>
                        <th>Details</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (BillData bill : transactionList) { %>
                        <tr>
                            <td><%= bill.billId %></td>
                            <td><%= bill.customerName %></td>
                            <td><%= formatter.format(bill.date) %></td>
                            <td><%= String.format("%.2f", bill.total) %></td>
                            <td>
                                <a href="<%= request.getContextPath() %>/printBill.jsp?billId=<%= bill.billId %>" target="_blank">View</a>
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        <% } else { %>
            <p style="color:#cbd5e1; font-style: italic;">No past bills found.</p>
        <% } %>
    </section>            
</main>

<script>
    // Sidebar navigation toggle logic
    const navLinks = document.querySelectorAll('.side-nav nav a[data-target]');
    const contentSections = document.querySelectorAll('main section');

    navLinks.forEach(link => {
        link.addEventListener('click', function(e) {
            e.preventDefault();

            navLinks.forEach(l => l.classList.remove('active'));
            this.classList.add('active');

            contentSections.forEach(section => section.style.display = 'none');
            const targetId = this.getAttribute('data-target');
            const targetSection = document.getElementById(targetId);
            if (targetSection) {
                targetSection.style.display = 'block';
            }
        });
    });
</script>

</body>
</html>
