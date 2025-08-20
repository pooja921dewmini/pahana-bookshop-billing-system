package controller;

import Dao.BookDAO;
import Dao.CustomerDAO;
import Dao.UserDAO;
import model.Book;
import model.Customer;
import model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;


@WebServlet("/admin")
public class AdminServlet extends HttpServlet {

    // Show dashboard
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // optional message parameter for feedback
        String msg = req.getParameter("msg");
        if (msg != null && !msg.isEmpty()) {
            req.setAttribute("message", msg);
        }

        // load lists
        List<Customer> customers = CustomerDAO.getAllCustomers();
        List<User> users = UserDAO.getAllUsers();
        List<Book> books = BookDAO.getAllBooks();

        req.setAttribute("customers", customers);
        req.setAttribute("users", users);
        req.setAttribute("books", books);

        // forward to JSP
        req.getRequestDispatcher("AdminDashboard.jsp").forward(req, resp);
    }

    // Handle add / edit / delete actions
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Use a single "action" parameter naming scheme: entityAction, e.g. customer_add, customer_edit, customer_delete
        // but we will support simpler forms: action (like "addCustomer", "editCustomer", "deleteCustomer", etc.)
        String action = req.getParameter("action");
        if (action == null) {
            resp.sendRedirect(req.getContextPath() + "/admin");
            return;
        }

        String redirectMsg = null;

        try {
            switch (action) {
                case "addCustomer": {
                    String name = req.getParameter("name");
                    String phone = req.getParameter("phone");
                    String email = req.getParameter("email");
                    String address = req.getParameter("address");

                    Customer c = new Customer(0, name, phone, email, address); 
                    int newId = CustomerDAO.insertCustomer(c); 
                    if (newId > 0) redirectMsg = "Customer added";
                    else redirectMsg = "Failed to add customer";
                    break;
                }
                case "editCustomer": {
                    int id = Integer.parseInt(req.getParameter("id"));
                    String name = req.getParameter("name");
                    String phone = req.getParameter("phone");
                    String email = req.getParameter("email");
                    String address = req.getParameter("address");

                    Customer c = new Customer(id, name, phone, email, address);
                    CustomerDAO.updateCustomer(c); 
                    redirectMsg = "Customer updated";
                    break;
                }
                case "deleteCustomer": {
                    int id = Integer.parseInt(req.getParameter("id"));
                    CustomerDAO.deleteCustomer(id);
                    redirectMsg = "Customer deleted";
                    break;
                }

                case "addUser": {
                    String username = req.getParameter("username");
                    String password = req.getParameter("password");
                    String role = req.getParameter("role");
                    String status = req.getParameter("status");

                    User u = new User();
                    u.setId(null); 
                    u.setUsername(username);
                    u.setPassword(password); 
                    u.setRole(role);
                    u.setStatus(status);

                    UserDAO.insertUser(u); 
                    redirectMsg = "User added";
                    break;
                }
                case "editUser": {
                    String id = req.getParameter("id"); 
                    String username = req.getParameter("username");
                    String password = req.getParameter("password"); 
                    String role = req.getParameter("role");
                    String status = req.getParameter("status");

                    User u = new User();
                    u.setId(id);
                    u.setUsername(username);
                    if (password != null && !password.trim().isEmpty()) u.setPassword(password);
                    u.setRole(role);
                    u.setStatus(status);

                    UserDAO.updateUser(u); 
                    redirectMsg = "User updated";
                    break;
                }
                case "deleteUser": {
                    String id = req.getParameter("id");
                    UserDAO.deleteUser(id); 
                    redirectMsg = "User deleted";
                    break;
                }

                case "addBook": {
                    String title = req.getParameter("title");
                    String author = req.getParameter("author");
                    String category = req.getParameter("category");
                    int stock = Integer.parseInt(req.getParameter("stock"));
                    String publisher = req.getParameter("publisher");
                    int year = Integer.parseInt(req.getParameter("year"));
                    double price = Double.parseDouble(req.getParameter("price"));
                    String imageUrl = req.getParameter("imageUrl");

                    Book b = new Book(0, title, author, category, stock, publisher, year, price, imageUrl);
                    BookDAO.insertBook(b);
                    redirectMsg = "Book added";
                    break;
                }
                case "editBook": {
                    int id = Integer.parseInt(req.getParameter("id"));
                    String title = req.getParameter("title");
                    String author = req.getParameter("author");
                    String category = req.getParameter("category");
                    int stock = Integer.parseInt(req.getParameter("stock"));
                    String publisher = req.getParameter("publisher");
                    int year = Integer.parseInt(req.getParameter("year"));
                    double price = Double.parseDouble(req.getParameter("price"));
                    String imageUrl = req.getParameter("imageUrl");

                    Book b = new Book(id, title, author, category, stock, publisher, year, price, imageUrl);
                    BookDAO.updateBook(b);
                    redirectMsg = "Book updated";
                    break;
                }
                case "deleteBook": {
                    int id = Integer.parseInt(req.getParameter("id"));
                    BookDAO.deleteBook(id);
                    redirectMsg = "Book deleted";
                    break;
                }

                default:
                    redirectMsg = "Unknown action";
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            redirectMsg = "Server error: " + e.getMessage();
        }

      
        String ctx = req.getContextPath();
        resp.sendRedirect(ctx + "/admin?msg=" + java.net.URLEncoder.encode(redirectMsg == null ? "" : redirectMsg, "UTF-8"));
    }
    
}
