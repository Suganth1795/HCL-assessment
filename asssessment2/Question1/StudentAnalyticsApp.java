import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.concurrent.CompletableFuture;
import java.util.function.Predicate;
import java.util.stream.Collectors;

public class StudentAnalyticsApp {

    public static void main(String[] args) {
        List<Student> students = List.of(
            new Student(101, "Arjun Kumar", "CSE", 6, 88, 91, 85),
            new Student(102, "Divya Bharathi", "ECE", 6, 79, 82, 76),
            new Student(103, "Karthik Raja", "IT", 4, 65, 70, 68),
            new Student(104, "Meena Kumari", "CSE", 6, 94, 90, 95),
            new Student(105, "Praveen Raj", "MECH", 4, 58, 62, 60),
            new Student(106, "Sneha Nair", "ECE", 6, 84, 87, 81),
            new Student(107, "Vigneshwaran S", "IT", 4, 73, 74, 72),
            new Student(108, "Keerthana M", "CSE", 4, 81, 78, 84),
            new Student(109, "Surya Prakash", "MECH", 6, 76, 79, 77),
            new Student(110, "Harini Devi", "IT", 6, 90, 86, 89)
        );

        System.out.println("All Student Records:");
        students.forEach(System.out::println);

        // Filter students scoring more than 75%
        Predicate<Student> above75 = s -> s.getPercentage() > 75.0;
        List<Student> highScorers = students.stream()
            .filter(above75)
            .toList();

        System.out.println("\nStudents Scoring Above 75%:");
        highScorers.forEach(System.out::println);

        // Average total marks across all students
        double avgTotal = students.stream()
            .mapToDouble(Student::getTotalMarks)
            .average()
            .orElse(0.0);
        System.out.printf("\nOverall Average Total Marks: %.2f / 300%n", avgTotal);

        // Student with highest total marks
        Optional<Student> topper = students.stream()
            .max(Comparator.comparingInt(Student::getTotalMarks));
        System.out.println("\nTopper:");
        topper.ifPresentOrElse(
            System.out::println,
            () -> System.out.println("No student records available.")
        );

        // Group students by department
        Map<String, List<Student>> byDept = Map.copyOf(
            students.stream().collect(Collectors.groupingBy(Student::getDepartment))
        );
        System.out.println("\nStudents Grouped by Department:");
        byDept.forEach((dept, list) -> {
            System.out.println(dept + " (" + list.size() + "):");
            list.forEach(s -> System.out.println("  - " + s.getStudentName() + " (" + s.getTotalMarks() + ")"));
        });

        // Sort students by total marks descending
        List<Student> sorted = students.stream()
            .sorted(Comparator.comparingInt(Student::getTotalMarks).reversed())
            .toList();
        System.out.println("\nStudents Sorted by Total Marks (High to Low):");
        sorted.forEach(System.out::println);

        // Optional lookup for missing and existing student IDs
        System.out.println("\nStudent Search:");
        printSearchResult(students, 104);
        printSearchResult(students, 999);

        // Asynchronous department-wise performance report
        CompletableFuture<String> reportFuture = CompletableFuture.supplyAsync(() -> buildDeptReport(byDept));
        String report = reportFuture.join();
        System.out.println("\n" + report);
    }

    private static void printSearchResult(List<Student> students, int id) {
        Optional<Student> match = students.stream()
            .filter(s -> s.getStudentId() == id)
            .findFirst();

        match.ifPresentOrElse(
            s -> System.out.println("Found ID " + id + ": " + s.getStudentName() + " (" + s.getDepartment() + ")"),
            () -> System.out.println("Student with ID " + id + " not found.")
        );
    }

    private static String buildDeptReport(Map<String, List<Student>> byDept) {
        StringBuilder sb = new StringBuilder();
        sb.append("Department-Wise Performance Report:\n");
        sb.append("------------------------------------------------------------\n");

        byDept.keySet().stream().sorted().forEach(dept -> {
            List<Student> list = byDept.get(dept);
            double deptAvg = list.stream()
                .mapToDouble(Student::getPercentage)
                .average()
                .orElse(0.0);

            String topName = list.stream()
                .max(Comparator.comparingInt(Student::getTotalMarks))
                .map(s -> s.getStudentName() + " (" + s.getTotalMarks() + ")")
                .orElse("N/A");

            sb.append(String.format(
                "Dept: %-5s | Students: %d | Avg: %6.2f%% | Topper: %s%n",
                dept, list.size(), deptAvg, topName
            ));
        });

        return sb.toString();
    }
}
