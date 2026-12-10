public class Student {
    private final int studentId;
    private final String studentName;
    private final String department;
    private final int semester;
    private final int subject1;
    private final int subject2;
    private final int subject3;

    public Student(int studentId, String studentName, String department, int semester,
                   int subject1, int subject2, int subject3) {
        this.studentId = studentId;
        this.studentName = studentName;
        this.department = department;
        this.semester = semester;
        this.subject1 = subject1;
        this.subject2 = subject2;
        this.subject3 = subject3;
    }

    public int getStudentId() {
        return studentId;
    }

    public String getStudentName() {
        return studentName;
    }

    public String getDepartment() {
        return department;
    }

    public int getSemester() {
        return semester;
    }

    public int getSubject1() {
        return subject1;
    }

    public int getSubject2() {
        return subject2;
    }

    public int getSubject3() {
        return subject3;
    }

    public int getTotalMarks() {
        return subject1 + subject2 + subject3;
    }

    public double getPercentage() {
        return getTotalMarks() / 3.0;
    }

    @Override
    public String toString() {
        return String.format(
            "ID: %d | Name: %-16s | Dept: %-4s | Sem: %d | Marks: [%d, %d, %d] | Total: %d | Avg: %.2f%%",
            studentId, studentName, department, semester,
            subject1, subject2, subject3, getTotalMarks(), getPercentage()
        );
    }
}
