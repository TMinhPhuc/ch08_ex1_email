package murach;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import murach.business.User;
import java.util.GregorianCalendar;
import java.util.ArrayList;
import java.util.Calendar;

import java.io.IOException;

/**
 * Servlet implementation class EmailListServlet
 */
@WebServlet("/EmailListServlet")
public class EmailListServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public EmailListServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doPost(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		HttpSession session = request.getSession();
		String url = "/index.jsp";
		String message;
		String action = request.getParameter("action");
		ArrayList<User> users = (ArrayList<User>) session.getAttribute("users");
		GregorianCalendar currentDate = new GregorianCalendar();
		int currentYear = currentDate.get(Calendar.YEAR);
		request.setAttribute("currentYear", currentYear);
		if (users == null) {
			users = new ArrayList<User>();
		}
		if(action == null) {
			action = "join";
		}
		if(action.equals("join")) {
			url = "/index.jsp";
			User user = (User) session.getAttribute("user");
			session.setAttribute("user", user);
		}
		if(action.equals("add")) {
			String email = request.getParameter("email");
			String firstName = request.getParameter("firstName");
			String lastName = request.getParameter("lastName");
			User user = new User(firstName, lastName, email);
			if(email == null || firstName == null || lastName == null || email.isEmpty() || firstName.isEmpty() || lastName.isEmpty()) {
				message = "Please fill out three inputs";
				url = "/index.jsp";
			}
			else {
				message = "";
				url = "/thanks.jsp";
			}
			users.add(user);
			session.setAttribute("user", user);
			session.setAttribute("users", users);
			request.setAttribute("message", message);
		}
		getServletContext().getRequestDispatcher(url).forward(request, response);
	}

}
