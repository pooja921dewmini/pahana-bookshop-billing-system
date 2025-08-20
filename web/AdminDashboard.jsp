<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Customer, model.User, model.Book" %>
<%@ page import="java.util.List, java.util.ArrayList" %>
<%@ page import="java.util.List" %>

<%
    List<User> users = (List<User>) request.getAttribute("users");
    if (users == null) users = new ArrayList<>();

    List<Customer> customers = (List<Customer>) request.getAttribute("customers");
    if (customers == null) customers = new ArrayList<>();

    List<Book> books = (List<Book>) request.getAttribute("books");
    if (books == null) books = new ArrayList<>();

    String msg = (String) request.getAttribute("message");
    String adminName = "Admin"; // replace with session name if available
%>
<%! 
    // Escape single quotes to prevent JS syntax errors
    public static String escapeJs(String value) {
        if (value == null) return "";
        return value.replace("'", "\\'");
    }
%>

<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Dashboard</title>
<style>
    @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap');

    body {
        font-family: 'Inter', sans-serif;
        margin: 0;
        display: flex;
        min-height: 100vh;
        background: linear-gradient(135deg, #f5f7fa, #c3cfe2);
        color: #333;
    }

    /* Glassmorphism Sidebar */
    .sidebar {
        width: 270px;
        background: rgba(44,62,80,0.7);
        backdrop-filter: blur(15px);
        -webkit-backdrop-filter: blur(15px);
        border-radius: 20px;
        box-shadow: 0 8px 32px rgba(0,0,0,0.15);
        color: #fff;
        height: calc(100vh - 40px);
        padding: 30px 20px;
        position: fixed;
        top: 20px;
        left: 20px;
        display: flex;
        flex-direction: column;
    }

    .sidebar h2 {
        font-size: 26px;
        font-weight: 700;
        margin-bottom: 10px;
        text-align: center;
        color: #ffffff;
        text-shadow: 0 2px 5px rgba(0,0,0,0.5);
    }

    .sidebar p {
        font-size: 16px;
        text-align: center;
        margin-bottom: 30px;
        color: #f0f0f0;
        text-shadow: 0 1px 3px rgba(0,0,0,0.5);
    }

    .sidebar a {
        padding: 12px 15px;
        margin: 8px 0;
        text-decoration: none;
        color: #ffffff;
        font-weight: 600;
        border-radius: 12px;
        display: block;
        transition: all 0.3s;
        background: rgba(255,255,255,0.1);
        box-shadow: 0 2px 10px rgba(0,0,0,0.05);
    }

    .sidebar a:hover, .sidebar a.active {
        background: rgba(255,255,255,0.25);
        box-shadow: 0 4px 20px rgba(0,0,0,0.15);
    }

    /* Main content */
    .main-content {
        margin-left: 310px;
        padding: 40px;
        flex-grow: 1;
        transition: all 0.3s;
    }

    h1 {
        font-size: 36px;
        font-weight: 700;
        margin-bottom: 25px;
        color: #2c3e50;
    }

    .message { color: #16a085; font-size: 18px; margin-bottom: 20px; font-weight: 600; }

    /* Dashboard Cards */
    .dashboard-cards {
        display: flex;
        gap: 20px;
        margin-bottom: 30px;
        flex-wrap: wrap;
    }
    .card {
        flex: 1 1 200px;
        background: rgba(255,255,255,0.9);
        padding: 20px;
        border-radius: 15px;
        box-shadow: 0 8px 20px rgba(0,0,0,0.05);
        display: flex;
        flex-direction: column;
        align-items: center;
        transition: all 0.3s;
        text-align: center;
    }
    .card h3 {
        font-size: 20px;
        margin: 10px 0;
        color: #16a085;
    }
    .card p {
        font-size: 28px;
        font-weight: 700;
        margin: 0;
        color: #2c3e50;
    }
    .card:hover {
        transform: translateY(-5px);
        box-shadow: 0 12px 30px rgba(0,0,0,0.1);
    }

    /* Section Cards */
    .content {
        display: none;
        background: rgba(255,255,255,0.9);
        padding: 25px;
        border-radius: 15px;
        box-shadow: 0 8px 20px rgba(0,0,0,0.05);
        margin-bottom: 40px;
        animation: fadeIn 0.5s ease;
    }
    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(10px); }
        to { opacity: 1; transform: translateY(0); }
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
        border-radius: 10px;
        overflow: hidden;
        box-shadow: 0 4px 20px rgba(0,0,0,0.05);
    }
    th, td {
        padding: 12px 15px;
        text-align: left;
        font-size: 16px;
    }
    th { background: #16a085; color: #fff; }
    tr:nth-child(even) { background: #f2f6f8; }
    tr:hover { background: #d1f2eb; transition: all 0.3s; }

    .btn {
        padding: 8px 15px;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        transition: all 0.3s;
        font-weight: 600;
    }
    .btn:hover { opacity: 0.9; }
    .btn-primary { background: #2980b9; color: #fff; }
    .btn-primary:hover { background: #3498db; }
    .btn-danger { background: #e74c3c; color: #fff; }
    .btn-danger:hover { background: #c0392b; }
    .btn-secondary { background: #7f8c8d; color: #fff; }
    .btn-secondary:hover { background: #95a5a6; }

    .form-input {
        width: 100%;
        padding: 12px 15px;
        margin: 8px 0;
        border-radius: 10px;
        border: 1px solid #ccc;
        font-size: 16px;
        transition: all 0.3s;
    }
    .form-input:focus {
        border-color: #16a085;
        box-shadow: 0 0 8px rgba(22,160,133,0.3);
        outline: none;
    }
    .form-group { margin-bottom: 20px; }

    @media (max-width: 768px) {
        .sidebar { width: 220px; height: calc(100vh - 20px); padding: 20px; }
        .main-content { margin-left: 240px; padding: 20px; }
        .dashboard-cards { flex-direction: column; gap: 15px; }
    }
    .modal {
    display: none; /* Hidden by default */
    position: fixed;
    z-index: 1000; /* On top */
    left: 0;
    top: 0;
    width: 100%;
    height: 100%;
    overflow: auto; /* Enable scroll if needed */
    background-color: rgba(0,0,0,0.4); /* Black overlay */
}

.modal-content {
    background-color: #fff;
    margin: 10% auto;
    padding: 30px;
    border-radius: 12px;
    width: 90%;
    max-width: 500px;
    box-shadow: 0 8px 30px rgba(0,0,0,0.3);
    position: relative;
    animation: fadeIn 0.3s ease;
}

.modal .close {
    position: absolute;
    top: 12px;
    right: 20px;
    font-size: 28px;
    font-weight: bold;
    color: #333;
    cursor: pointer;
}

.modal .close:hover {
    color: #e74c3c;
}

</style>
</head>
<body>

<!-- Sidebar Navigation -->
<div class="sidebar">
    <h2>Admin Panel</h2>
    <p>Welcome, <%= adminName %> 👋</p>
    <a href="#" data-target="dashboard" class="active">Dashboard</a>
    <a href="#" data-target="users">Manage Users</a>
    <a href="#" data-target="customers">Manage Customers</a>
    <a href="#" data-target="books">Manage Books</a>
</div>

<!-- Main Content -->
<div class="main-content">
    <h1>Admin Panel</h1>
    <% if (msg != null && !msg.isEmpty()) { %>
        <p class="message"><%= msg %></p>
    <% } %>

    <!-- DASHBOARD SECTION -->
    <div class="content" id="dashboard">
        <div class="dashboard-cards">
            <div class="card">
                <h3>Total Users</h3>
                <p><%= users.size() %></p>
            </div>
            <div class="card">
                <h3>Total Customers</h3>
                <p><%= customers.size() %></p>
            </div>
            <div class="card">
                <h3>Total Books</h3>
                <p><%= books.size() %></p>
            </div>
        </div>
    </div>

    <!-- USERS SECTION -->
    <div class="content" id="users">
        <h2>Manage Users</h2>
        <form action="admin" method="post">
            <input type="hidden" name="action" value="addUser">
            <div class="form-group"><input type="text" name="username" placeholder="Username" class="form-input" required></div>
            <div class="form-group"><input type="password" name="password" placeholder="Password" class="form-input" required></div>
            <div class="form-group"><input type="text" name="role" placeholder="Role" class="form-input" required></div>
            <div class="form-group"><input type="text" name="status" placeholder="Status" class="form-input" required></div>
            <button type="submit" class="btn btn-primary">Add User</button>
        </form>

        <table>
            <tr><th>ID</th><th>Username</th><th>Role</th><th>Status</th><th>Actions</th></tr>
            <% for (User u : users) { %>
            <tr>
                <td><%= u.getId() %></td>
                <td><%= u.getUsername() %></td>
                <td><%= u.getRole() %></td>
                <td><%= u.getStatus() %></td>
                <td>
                    <form action="admin" method="post" style="display:inline;">
                        <input type="hidden" name="action" value="editUser">
                        <input type="hidden" name="id" value="<%= u.getId() %>">
<button type="button" class="btn btn-secondary" 
    onclick="openUserEditModal(
        '<%= u.getId() %>', 
        '<%= escapeJs(u.getUsername()) %>', 
        '<%= escapeJs(u.getRole()) %>', 
        '<%= escapeJs(u.getStatus()) %>')">Edit</button>

                    </form>
                    <form action="admin" method="post" style="display:inline;">
                        <input type="hidden" name="action" value="deleteUser">
                        <input type="hidden" name="id" value="<%= u.getId() %>">
                        <button class="btn btn-danger" onclick="return confirm('Are you sure?')">Delete</button>
                    </form>
                </td>
            </tr>
            <% } %>
        </table>
    </div>

    <!-- CUSTOMERS SECTION -->
    <div class="content" id="customers">
        <h2>Manage Customers</h2>
        <form action="admin" method="post">
            <input type="hidden" name="action" value="addCustomer">
            <div class="form-group"><input type="text" name="name" placeholder="Name" class="form-input" required></div>
            <div class="form-group"><input type="text" name="phone" placeholder="Phone" class="form-input" required></div>
            <div class="form-group"><input type="email" name="email" placeholder="Email" class="form-input" required></div>
            <div class="form-group"><input type="text" name="address" placeholder="Address" class="form-input" required></div>
            <input type="submit" value="Add Customer" class="btn btn-primary">
        </form>
        <table>
            <tr><th>ID</th><th>Name</th><th>Phone</th><th>Email</th><th>Actions</th></tr>
            <% for(Customer c: customers) { %>
            <tr>
                <td><%= c.getId() %></td>
                <td><%= c.getName() %></td>
                <td><%= c.getPhone() %></td>
                <td><%= c.getEmail() %></td>
                <td>
                    <form action="admin" method="post" style="display:inline;">
                        <input type="hidden" name="action" value="editCustomer">
                        <input type="hidden" name="id" value="<%= c.getId() %>">
<button type="button" class="btn btn-primary" 
    onclick="openCustomerEditModal(
        '<%= c.getId() %>', 
        '<%= escapeJs(c.getName()) %>', 
        '<%= escapeJs(c.getPhone()) %>', 
        '<%= escapeJs(c.getEmail()) %>', 
        '<%= escapeJs(c.getAddress()) %>')">Edit</button>

                    </form>
                    <form action="admin" method="post" style="display:inline;">
                        <input type="hidden" name="action" value="deleteCustomer">
                        <input type="hidden" name="id" value="<%= c.getId() %>">
                        <button type="submit" class="btn btn-danger" onclick="return confirm('Are you sure?')">Delete</button>
                    </form>
                </td>
            </tr>
            <% } %>
        </table>
    </div>

    <!-- BOOKS SECTION -->
    <div class="content" id="books">
        <h2>Manage Books</h2>
        <form action="admin" method="post">
            <input type="hidden" name="action" value="addBook">
            <div class="form-group"><input type="text" name="title" placeholder="Title" class="form-input" required></div>
            <div class="form-group"><input type="text" name="author" placeholder="Author" class="form-input" required></div>
            <div class="form-group"><input type="text" name="category" placeholder="Category" class="form-input" required></div>
            <div class="form-group"><input type="number" name="stock" placeholder="Stock" class="form-input" required></div>
            <div class="form-group"><input type="text" name="publisher" placeholder="Publisher" class="form-input" required></div>
            <div class="form-group"><input type="number" name="year" placeholder="Year" class="form-input" required></div>
            <div class="form-group"><input type="number" name="price" placeholder="Price" class="form-input" step="0.01" required></div>
            <div class="form-group"><input type="text" name="imageUrl" placeholder="Image URL" class="form-input"></div>
            <input type="submit" value="Add Book" class="btn btn-primary">
        </form>
        <table>
            <tr><th>ID</th><th>Title</th><th>Author</th><th>Category</th><th>Stock</th><th>Publisher</th><th>Year</th><th>Price</th><th>Actions</th></tr>
            <% for(Book b: books) { %>
            <tr>
                <td><%= b.getId() %></td>
                <td><%= b.getTitle() %></td>
                <td><%= b.getAuthor() %></td>
                <td><%= b.getCategory() %></td>
                <td><%= b.getStock() %></td>
                <td><%= b.getPublisher() %></td>
                <td><%= b.getYear() %></td>
                <td><%= b.getPrice() %></td>
                <td>
                    <form action="admin" method="post" style="display:inline;">
                        <input type="hidden" name="action" value="editBook">
                        <input type="hidden" name="id" value="<%= b.getId() %>">
<button type="button" class="btn btn-primary"
    onclick="openBookEditModal(
        '<%= b.getId() %>', 
        '<%= escapeJs(b.getTitle()) %>', 
        '<%= escapeJs(b.getAuthor()) %>', 
        '<%= escapeJs(b.getCategory()) %>', 
        '<%= b.getStock() %>', 
        '<%= escapeJs(b.getPublisher()) %>', 
        '<%= b.getYear() %>', 
        '<%= b.getPrice() %>', 
        '<%= escapeJs(b.getImageUrl()) %>')">Edit</button>

                    </form>
                    <form action="admin" method="post" style="display:inline;">
                        <input type="hidden" name="action" value="deleteBook">
                        <input type="hidden" name="id" value="<%= b.getId() %>">
                        <button type="submit" class="btn btn-danger" onclick="return confirm('Are you sure?')">Delete</button>
                    </form>
                </td>
            </tr>
            <% } %>
        </table>
    </div>
</div>

        
        
        <div id="editUserModal" class="modal">
    <div class="modal-content">
        <span class="close" onclick="closeModal('editUserModal')">&times;</span>
        <h2>Edit User</h2>
        <form action="admin" method="post">
            <input type="hidden" name="action" value="editUser">
            <input type="hidden" name="id" id="editUserId">
            <div class="form-group"><input type="text" name="username" id="editUsername" class="form-input" required></div>
            <div class="form-group"><input type="password" name="password" placeholder="New Password (optional)" class="form-input"></div>
            <div class="form-group"><input type="text" name="role" id="editRole" class="form-input" required></div>
            <div class="form-group"><input type="text" name="status" id="editStatus" class="form-input" required></div>
            <button type="submit" class="btn btn-primary">Update User</button>
        </form>
    </div>
</div>

        <div id="editCustomerModal" class="modal">
    <div class="modal-content">
        <span class="close" onclick="closeModal('editCustomerModal')">&times;</span>
        <h2>Edit Customer</h2>
        <form action="admin" method="post">
            <input type="hidden" name="action" value="editCustomer">
            <input type="hidden" name="id" id="editCustomerId">
            <div class="form-group"><input type="text" name="name" id="editCustomerName" class="form-input" required></div>
            <div class="form-group"><input type="text" name="phone" id="editCustomerPhone" class="form-input" required></div>
            <div class="form-group"><input type="email" name="email" id="editCustomerEmail" class="form-input" required></div>
            <div class="form-group"><input type="text" name="address" id="editCustomerAddress" class="form-input" required></div>
            <button type="submit" class="btn btn-primary">Update Customer</button>
        </form>
    </div>
</div>

        <div id="editBookModal" class="modal">
    <div class="modal-content">
        <span class="close" onclick="closeModal('editBookModal')">&times;</span>
        <h2>Edit Book</h2>
        <form action="admin" method="post">
            <input type="hidden" name="action" value="editBook">
            <input type="hidden" name="id" id="editBookId">
            <div class="form-group"><input type="text" name="title" id="editBookTitle" class="form-input" required></div>
            <div class="form-group"><input type="text" name="author" id="editBookAuthor" class="form-input" required></div>
            <div class="form-group"><input type="text" name="category" id="editBookCategory" class="form-input" required></div>
            <div class="form-group"><input type="number" name="stock" id="editBookStock" class="form-input" required></div>
            <div class="form-group"><input type="text" name="publisher" id="editBookPublisher" class="form-input" required></div>
            <div class="form-group"><input type="number" name="year" id="editBookYear" class="form-input" required></div>
            <div class="form-group"><input type="number" name="price" id="editBookPrice" class="form-input" required></div>
            <div class="form-group"><input type="text" name="imageUrl" id="editBookImageUrl" class="form-input"></div>
            <button type="submit" class="btn btn-primary">Update Book</button>
        </form>
    </div>
</div>

<script>
    const links = document.querySelectorAll('.sidebar a');
    const sections = document.querySelectorAll('.content');

    function hideAllSections() {
        sections.forEach(sec => sec.style.display = 'none');
        links.forEach(link => link.classList.remove('active'));
    }

    links.forEach(link => {
        link.addEventListener('click', function(e){
            e.preventDefault();
            hideAllSections();
            document.getElementById(this.dataset.target).style.display = 'block';
            this.classList.add('active');
        });
    });

    // Show default section: Dashboard
    hideAllSections();
    document.getElementById('dashboard').style.display = 'block';
    links[0].classList.add('active');
    
    
    
     function openUserEditModal(id, username, role, status) {
    // Set form inputs with the provided values
    document.getElementById('editUserId').value = id;
    document.getElementById('editUsername').value = username;
    document.getElementById('editRole').value = role;
    document.getElementById('editStatus').value = status;

    // Show the modal
    document.getElementById('editUserModal').style.display = 'block';
  }
  
  function openCustomerEditModal(id, name, phone, email, address) {
  document.getElementById('editCustomerId').value = id;
  document.getElementById('editCustomerName').value = name;
  document.getElementById('editCustomerPhone').value = phone;
  document.getElementById('editCustomerEmail').value = email;
  document.getElementById('editCustomerAddress').value = address;
  document.getElementById('editCustomerModal').style.display = 'block';
}

function openBookEditModal(id, title, author, category, stock, publisher, year, price, imageUrl) {
  document.getElementById('editBookId').value = id;
  document.getElementById('editBookTitle').value = title;
  document.getElementById('editBookAuthor').value = author;
  document.getElementById('editBookCategory').value = category;
  document.getElementById('editBookStock').value = stock;
  document.getElementById('editBookPublisher').value = publisher;
  document.getElementById('editBookYear').value = year;
  document.getElementById('editBookPrice').value = price;
  document.getElementById('editBookImageUrl').value = imageUrl;
  document.getElementById('editBookModal').style.display = 'block';
}


  function closeModal(modalId) {
    document.getElementById(modalId).style.display = 'none';
  }

  // Optional: close modal if clicked outside modal content
  window.onclick = function(event) {
    const modals = ['editUserModal', 'editCustomerModal', 'editBookModal'];
    modals.forEach(modalId => {
      const modal = document.getElementById(modalId);
      if (event.target === modal) {
        modal.style.display = "none";
      }
    });
  };
</script>




</body>
</html>
