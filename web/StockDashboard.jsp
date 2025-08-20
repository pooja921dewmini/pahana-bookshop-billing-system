<%@page import="model.Book"%>
<%@page import="java.util.List"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    Book editBook = (Book) request.getAttribute("editBook");
    int totalBooks = (request.getAttribute("totalBooks") != null) ? (int) request.getAttribute("totalBooks") : 0;
    int totalStock = (request.getAttribute("totalStock") != null) ? (int) request.getAttribute("totalStock") : 0;
    double totalValue = (request.getAttribute("totalValue") != null) ? (double) request.getAttribute("totalValue") : 0.0;
    long uniqueAuthors = request.getAttribute("uniqueAuthors") != null ? (long) request.getAttribute("uniqueAuthors") : 0;
    long uniqueCategories = request.getAttribute("uniqueCategories") != null ? (long) request.getAttribute("uniqueCategories") : 0;
    double averagePrice = request.getAttribute("averagePrice") != null ? (double) request.getAttribute("averagePrice") : 0.0;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>📖 Pahana EDU</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
   <style>
    @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap');

:root {
    --primary-color: #ff6b6b;
    --accent-color: #6c5ce7;
    --bg-color: #f3f4f6;
    --card-bg: rgba(255, 255, 255, 0.85);
    --text-main: #2d3436;
    --text-secondary: #636e72;
    --shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Inter', sans-serif;
    background: linear-gradient(to right, #fdfbfb, #ebedee);
    color: var(--text-main);
    display: flex;
    min-height: 100vh;
}

/* Sidebar */
.sidebar {
    width: 260px;
    background: linear-gradient(135deg, var(--primary-color), var(--accent-color));
    color: #fff;
    padding: 30px 20px;
    display: flex;
    flex-direction: column;
    box-shadow: var(--shadow);
    border-top-right-radius: 20px;
    border-bottom-right-radius: 20px;
}

.sidebar h2 {
    font-size: 1.8rem;
    font-weight: 700;
    text-align: center;
    margin-bottom: 40px;
}

.sidebar a {
    display: block;
    padding: 14px 20px;
    margin-bottom: 15px;
    border-radius: 12px;
    background: rgba(255, 255, 255, 0.1);
    color: #fff;
    text-decoration: none;
    font-weight: 500;
    transition: 0.3s;
}

.sidebar a:hover,
.sidebar a.active {
    background: #fff;
    color: var(--primary-color);
}

/* Main */
.main {
    flex: 1;
    padding: 40px;
    overflow-y: auto;
}

h1 {
    font-size: 2rem;
    font-weight: 700;
    margin-bottom: 25px;
}

/* Cards */
.cards {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    gap: 20px;
    margin-bottom: 40px;
}

.card {
    background: var(--card-bg);
    backdrop-filter: blur(10px);
    border-radius: 20px;
    padding: 25px;
    box-shadow: var(--shadow);
    transition: transform 0.3s ease;
}

.card:hover {
    transform: scale(1.03);
}

.card h3 {
    font-size: 1rem;
    color: var(--text-secondary);
    font-weight: 600;
    margin-bottom: 8px;
}

.card p {
    font-size: 1rem; /* slightly smaller to fit better */
    font-weight: 700;
    letter-spacing: 1px;
    word-break: break-word;
    overflow-wrap: break-word;
    max-width: 100%;
    white-space: nowrap;
    text-overflow: ellipsis;
    flex-shrink: 1;
}

/* In inline styles for the card's right-side div */
.card > div:last-child {
    flex-shrink: 1; /* allow shrinking if needed */
    min-width: 0; /* to allow flexbox shrink */
}


/* Section Title */
.section-title {
    font-size: 1.3rem;
    font-weight: 700;
    color: var(--accent-color);
    margin: 40px 0 20px;
    position: relative;
    padding-left: 15px;
}

.section-title::before {
    content: "";
    position: absolute;
    width: 6px;
    height: 100%;
    background: var(--primary-color);
    left: 0;
    top: 0;
    border-radius: 3px;
}

/* Tables */
table {
    width: 100%;
    border-collapse: collapse;
    border-radius: 12px;
    overflow: hidden;
    background: white;
    box-shadow: var(--shadow);
    margin-bottom: 30px;
}

th, td {
    padding: 16px;
    text-align: left;
    font-size: 0.95rem;
}

th {
    background-color: var(--accent-color);
    color: white;
}

tr:nth-child(even) {
    background-color: #f7f7f7;
}

tr:hover {
    background-color: #e0e0e0;
}

td img {
    width: 60px;
    border-radius: 8px;
}

/* Form */
form {
    background: #ffffff;
    padding: 30px;
    border-radius: 18px;
    box-shadow: var(--shadow);
    display: grid;
    gap: 16px;
}

form input {
    padding: 12px 14px;
    border-radius: 10px;
    border: 1px solid #dcdde1;
    font-size: 1rem;
    transition: 0.2s;
}

form input:focus {
    border-color: var(--primary-color);
    box-shadow: 0 0 0 3px rgba(255, 107, 107, 0.2);
    outline: none;
}

form button {
    background-color: var(--primary-color);
    color: white;
    border: none;
    padding: 14px;
    font-size: 1rem;
    font-weight: 600;
    border-radius: 10px;
    cursor: pointer;
    transition: background 0.3s;
}

form button:hover {
    background-color: #ff4757;
}

.action-links a {
    margin-right: 12px;
    color: var(--accent-color);
    font-weight: 600;
    text-decoration: none;
}

.action-links a:hover {
    text-decoration: underline;
}

/* Responsive Sections */
.section {
    display: none;
}

.section.active {
    display: block;
}

/* Responsive */
@media (max-width: 768px) {
    .sidebar {
        width: 100%;
        flex-direction: row;
        flex-wrap: wrap;
        justify-content: space-around;
        border-radius: 0;
    }

    .main {
        padding: 20px;
    }

    .cards {
        grid-template-columns: 1fr;
    }

    table, thead, tbody, tr, th, td {
        display: block;
    }

    th {
        display: none;
    }

    td {
        padding-left: 50%;
        position: relative;
    }

    td::before {
        content: attr(data-label);
        position: absolute;
        left: 15px;
        font-weight: bold;
        color: var(--text-secondary);
    }
}

</style>

</head>
<body>
    <!-- Sidebar -->
    <div class="sidebar">
        <h2>📖 Stock Panel</h2>
        <a href="#" class="active" data-section="dashboard">Dashboard</a>
        <a href="#" data-section="bookForm">Add / Edit Book</a>
        <a href="#" data-section="manageBooks">Manage Books</a>
        <a href="login.jsp">Logout</a>
    </div>

    <!-- Main Content -->
    <div class="main">
        
        
        <!-- Dashboard -->
        <section id="dashboard" class="section active">
    <h1 style="font-size: 2.4rem; margin-bottom: 30px;">📘 Library Insights</h1>

    <!-- New Flex Card Grid -->
    <div style="display: grid; grid-template-columns: repeat(auto-fit,minmax(280px,1fr)); gap: 30px;">

        <!-- Total Books -->
        <div style="background: white; padding: 35px; border-radius: 25px; box-shadow: 0 12px 35px rgba(37, 99, 235, 0.15); display: flex; align-items: center; gap: 20px;">
            <div style="background: #2563eb; padding: 18px; border-radius: 50%; color: white; font-size: 2.5rem; display: flex; align-items: center; justify-content: center;">📚</div>
            <div>
                <h2 style="font-size: 1.3rem; color: #1e293b; margin-bottom: 6px;">Total Books</h2>
                <p style="font-size: 2.8rem; font-weight: 700; color: #2563eb; letter-spacing: 1px;"><%= totalBooks %></p>
                <small style="color: #64748b;">Books available in library</small>
            </div>
        </div>

        <!-- Total Stock -->
        <div style="background: white; padding: 35px; border-radius: 25px; box-shadow: 0 12px 35px rgba(16, 185, 129, 0.15); display: flex; align-items: center; gap: 20px;">
            <div style="background: #10b981; padding: 18px; border-radius: 50%; color: white; font-size: 2.5rem; display: flex; align-items: center; justify-content: center;">📦</div>
            <div>
                <h2 style="font-size: 1.3rem; color: #1e293b; margin-bottom: 6px;">Total Stock</h2>
                <p style="font-size: 2.8rem; font-weight: 700; color: #10b981; letter-spacing: 1px;"><%= totalStock %></p>
                <small style="color: #64748b;">Copies across all books</small>
            </div>
        </div>

        <!-- Inventory Value -->
        <div style="background: white; padding: 35px; border-radius: 25px; box-shadow: 0 12px 35px rgba(245, 158, 11, 0.15); display: flex; align-items: center; gap: 20px;">
            <div style="background: #f59e0b; padding: 18px; border-radius: 50%; color: white; font-size: 2.5rem; display: flex; align-items: center; justify-content: center;">💰</div>
            <div>
                <h2 style="font-size: 1.3rem; color: #1e293b; margin-bottom: 6px;">Inventory Value</h2>
                <p style="font-size: 1.6rem; font-weight: 700; color: #f59e0b; letter-spacing: 1px;">LKR <%= String.format("%.2f", totalValue) %></p>
                <small style="color: #64748b;">Total worth of books</small>
            </div>
        </div>

        <!-- Average Price -->
        <div style="background: white; padding: 35px; border-radius: 25px; box-shadow: 0 12px 35px rgba(14, 165, 233, 0.15); display: flex; align-items: center; gap: 20px;">
            <div style="background: #0ea5e9; padding: 18px; border-radius: 50%; color: white; font-size: 2.5rem; display: flex; align-items: center; justify-content: center;">📈</div>
            <div>
                <h2 style="font-size: 1.3rem; color: #1e293b; margin-bottom: 6px;">Average Price</h2>
                <p style="font-size: 1.6rem; font-weight: 700; color: #0ea5e9; letter-spacing: 1px;">LKR <%= String.format("%.2f", averagePrice) %></p>
                <small style="color: #64748b;">Across all books</small>
            </div>
        </div>

    </div>

    <!-- 🔻 Low Stock Section -->
    <h2 class="section-title" style="margin-top: 50px;">⚠️ Low Stock (below 5)</h2>
    <%
        List<Book> lowStockBooks = (List<Book>) request.getAttribute("lowStockBooks");
        if (lowStockBooks != null && !lowStockBooks.isEmpty()) {
    %>
    <table>
        <thead>
            <tr>
                <th>Title</th>
                <th>Stock</th>
            </tr>
        </thead>
        <tbody>
        <% for (Book b : lowStockBooks) { %>
            <tr>
                <td data-label="Title"><%= b.getTitle() %></td>
                <td data-label="Stock" style="color: #d63031; font-weight: 600;"><%= b.getStock() %></td>
            </tr>
        <% } %>
        </tbody>
    </table>
    <% } else { %>
        <p style="color: #00b894;">✅ All books are well stocked.</p>
    <% } %>

    <!-- 🏆 Highlights Section -->
<h2 class="section-title" style="margin-top: 50px;">🏅 Library Highlights</h2>
<div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(260px, 1fr)); gap: 24px;">

    <!-- Top-Selling Book -->
    <div class="card" style="border-left: 5px solid #ff7675;">
        <h3>📕 Top-Selling Book</h3>
        <%
            Book topSelling = (Book) request.getAttribute("topSellingBook");
            if (topSelling != null) {
        %>
            <p style="font-size: 1.2rem;"><strong><%= topSelling.getTitle() %></strong></p>
            <p><em>By <%= topSelling.getAuthor() %></em></p>
            <p>Sold: <%= topSelling.getStock() %> copies</p>
        <% } else { %>
            <p>No data available</p>
        <% } %>
    </div>

    <!-- Most Frequent Author -->
    <div class="card" style="border-left: 5px solid #74b9ff;">
        <h3>👤 Most Frequent Author</h3>
        <%
            String topAuthor = (String) request.getAttribute("mostFrequentAuthor");
            Long count = (Long) request.getAttribute("mostFrequentAuthorCount");
            if (topAuthor != null && count != null) {
        %>
            <p style="font-size: 1.2rem;"><strong><%= topAuthor %></strong></p>
            <p>Books: <%= count %></p>
        <% } else { %>
            <p>No data available</p>
        <% } %>
    </div>

    <!-- Recently Added Book -->
    <div class="card" style="border-left: 5px solid #55efc4;">
        <h3>🆕 Last Added Book</h3>
        <%
            Book lastBook = (Book) request.getAttribute("lastAddedBook");
            if (lastBook != null) {
        %>
            <p><strong><%= lastBook.getTitle() %></strong></p>
            <p><em>By <%= lastBook.getAuthor() %></em></p>
            <p>Added on: <%= lastBook.getYear() %></p>
        <% } else { %>
            <p>No recent books</p>
        <% } %>
    </div>

    <!-- Best Value Book -->
    <div class="card" style="border-left: 5px solid #ffeaa7;">
        <h3>💎 Best Value Book</h3>
        <%
            Book valueBook = (Book) request.getAttribute("bestValueBook");
            if (valueBook != null) {
                double ratio = valueBook.getPrice() / valueBook.getStock();
        %>
            <p><strong><%= valueBook.getTitle() %></strong></p>
            <p><em>₹<%= String.format("%.2f", valueBook.getPrice()) %> | Stock: <%= valueBook.getStock() %></em></p>
            <p>Value Score: <%= String.format("%.2f", ratio) %></p>
        <% } else { %>
            <p>No data</p>
        <% } %>
    </div>

</div>

</section>




        <!-- Add/Edit -->
        <section id="bookForm" class="section">
            <h1><%= (editBook != null) ? "Edit Book" : "Add Book" %></h1>
            <form action="${pageContext.request.contextPath}/books" method="post">
                <% if (editBook != null) { %>
                    <input type="hidden" name="id" value="<%= editBook.getId() %>"/>
                <% } %>
                <input type="text" name="title" placeholder="Title" value="<%= (editBook != null) ? editBook.getTitle() : "" %>" required/>
                <input type="text" name="author" placeholder="Author" value="<%= (editBook != null) ? editBook.getAuthor() : "" %>" required/>
                <input type="text" name="category" placeholder="Category" value="<%= (editBook != null) ? editBook.getCategory() : "" %>" required/>
                <input type="number" name="stock" placeholder="Stock" value="<%= (editBook != null) ? editBook.getStock() : "" %>" required/>
                <input type="text" name="publisher" placeholder="Publisher" value="<%= (editBook != null) ? editBook.getPublisher() : "" %>" required/>
                <input type="number" name="year" placeholder="Publication Year" value="<%= (editBook != null) ? editBook.getYear() : "" %>" required/>
                <input type="number" step="0.01" name="price" placeholder="Price" value="<%= (editBook != null) ? editBook.getPrice() : "" %>" required/>
                <input type="text" name="imageUrl" placeholder="Image URL" value="<%= (editBook != null) ? editBook.getImageUrl() : "" %>"/>
                <button type="submit"><%= (editBook != null) ? "Update Book" : "Add Book" %></button>
            </form>
        </section>

        <!-- Manage Books -->
        <section id="manageBooks" class="section">
            <h1>Manage Books</h1>
            <%
                List<Book> books = (List<Book>) request.getAttribute("books");
                if (books != null && !books.isEmpty()) {
            %>
            <table>
                <tr><th>ID</th><th>Title</th><th>Author</th><th>Stock</th><th>Price</th><th>Image</th><th>Actions</th></tr>
                <% for (Book b : books) { %>
                <tr>
                    <td data-label="ID"><%= b.getId() %></td>
                    <td data-label="Title"><%= b.getTitle() %></td>
                    <td data-label="Author"><%= b.getAuthor() %></td>
                    <td data-label="Stock"><%= b.getStock() %></td>
                    <td data-label="Price">Rs. <%= b.getPrice() %></td>
                    <td data-label="Image">
                        <% if (b.getImageUrl() != null && !b.getImageUrl().isEmpty()) { %>
                            <img src="<%= b.getImageUrl() %>" alt="Book Image"/>
                        <% } else { %> No image <% } %>
                    </td>
                    <td class="action-links">
                        <a href="books?action=edit&id=<%= b.getId() %>">Edit</a>
                        <a href="books?action=delete&id=<%= b.getId() %>" onclick="return confirm('Are you sure?')">Delete</a>
                    </td>
                </tr>
                <% } %>
            </table>
            <% } else { %>
                <p>No books available.</p>
            <% } %>
        </section>
    </div>

<script>
    const links = document.querySelectorAll('.sidebar a[data-section]');
    const sections = document.querySelectorAll('.section');
    links.forEach(l => {
        l.addEventListener('click', e => {
            e.preventDefault();
            links.forEach(x => x.classList.remove('active'));
            sections.forEach(s => s.classList.remove('active'));
            l.classList.add('active');
            document.getElementById(l.getAttribute('data-section')).classList.add('active');
        });
    });
</script>
<script>
  document.addEventListener('DOMContentLoaded', function () {
    // Check if editBook is present (use JSP check to inject a JS var)
    const editBookExists = <%= (editBook != null) ? "true" : "false" %>;

    if (editBookExists) {
      // Hide all sections
      document.querySelectorAll('.section').forEach(section => {
        section.classList.remove('active');
      });
      // Show bookForm section
      const bookFormSection = document.getElementById('bookForm');
      if (bookFormSection) {
        bookFormSection.classList.add('active');
      }

      // Also update sidebar links active state
      document.querySelectorAll('.sidebar a').forEach(link => {
        link.classList.remove('active');
        if (link.getAttribute('data-section') === 'bookForm') {
          link.classList.add('active');
        }
      });
    }
  });
</script>

</body>
</html>
