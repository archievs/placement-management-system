package servlet;

import dao.PlacementDAO;
import model.Placement;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;

public class PlacementServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {
            Placement p = new Placement();
            
            p.setStudentId(Integer.parseInt(req.getParameter("studentId")));
            p.setCompanyId(Integer.parseInt(req.getParameter("companyId")));
            p.setPlacementDate(req.getParameter("placementDate"));
            p.setPackageLpa(Double.parseDouble(req.getParameter("packageLpa")));
            p.setStatus(req.getParameter("status"));

            new PlacementDAO().addPlacement(p);

            res.sendRedirect("placements.jsp?success=Placement record added successfully!");

        } catch (NumberFormatException e) {
            System.out.println("❌ Error: Invalid number format in placement data");
            req.setAttribute("error", "Invalid data! Please check Student ID, Company ID and Package.");
            req.getRequestDispatcher("addPlacement.jsp").forward(req, res);
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Error adding placement record!");
            req.getRequestDispatcher("addPlacement.jsp").forward(req, res);
        }
    }
}