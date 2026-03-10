package controller;

import entity.Student;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import service.StudentService;

import java.util.List;

@Controller
public class StudentController {


    private StudentService studentService = new StudentService();

    @RequestMapping("/")
    public String welcome(){
        return "index";
    }

    // Open form to add student
    @RequestMapping("/addStudentForm")
    public String addStudentForm(){
        return "addStudent";
    }

    // Save student
    @RequestMapping("/saveStudent")
    public String addStudent(@ModelAttribute Student s, Model model){

        studentService.saveStudent(s);
        model.addAttribute("message", "Student added successfully");

        return "success";
    }

    // Show all students
    @RequestMapping("/showStudents")
    public String showStudents(Model model){
        model.addAttribute("students", studentService.getAllStudents());
        return "showStudents";
    }


    // Delete student
    @RequestMapping("/deleteStudent")
    public String deleteStudent(@ModelAttribute Student s, RedirectAttributes redirectAttributes) {

        studentService.deleteStudent(s);

        redirectAttributes.addFlashAttribute("message", "Student deleted successfully");

        return "redirect:/showStudents";
    }

    @RequestMapping("/editStudent")
    public String editStudent(@ModelAttribute Student s, Model model) {

        Student student = studentService.getStudentById(s.getId());

        model.addAttribute("student", student);

        return "updateStudent";
    }


    // Update student
    @RequestMapping("/updateStudent")
    public String updateStudent(@ModelAttribute Student s, Model model) {
        studentService.updateStudent(s);

        model.addAttribute("message", "Student updated successfully");
        return "success";
    }

}
