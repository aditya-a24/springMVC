package service;

import entity.Student;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.Persistence;
import jakarta.persistence.TypedQuery;

import java.util.List;

public class StudentService {


    EntityManager em = Persistence.createEntityManagerFactory("myPersistenceUnit").createEntityManager();

    public void saveStudent(Student s) {

        EntityTransaction et = em.getTransaction();
        et.begin();
        em.persist(s);
        et.commit();
    }


    public List<Student> getAllStudents(){

        TypedQuery<Student> query = em.createQuery("SELECT s FROM Student s", Student.class);

        return query.getResultList();
    }

    public void deleteStudent(Student s) {
        EntityTransaction et = em.getTransaction();
        et.begin();
        Student s1 = em.find(Student.class, s.getId());
        if(s1 != null){
            em.remove(s1);
        }
        et.commit();
    }

    public Student getStudentById(Integer id) {
        return em.find(Student.class, id);
    }

    public void updateStudent(Student s) {
        EntityTransaction et = em.getTransaction();
        et.begin();
        Student s1 = em.find(Student.class, s.getId());
        s1.setName(s.getName());
        et.commit();
    }
}
