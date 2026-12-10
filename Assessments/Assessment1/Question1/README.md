# Question 1 – Student Performance Analytics and Management System

Java console application to manage student academic records and generate performance analytics using Java 8–21 features (`List.of`, `Map.copyOf`, `Predicate`, Streams API, `Optional`, `Comparator`, method references, and `CompletableFuture`).

## Files

- `Student.java` – Student model with ID, name, department, semester, marks in 3 subjects, total, and percentage.
- `StudentAnalyticsApp.java` – Main application with 10 student records, filtering (>75%), average calculation, topper lookup, department grouping, sorting, `Optional` search, and async department report.

## How to Compile and Run

```powershell
cd Assessments/Assessment1/Question1
javac -d out Student.java StudentAnalyticsApp.java
java -cp out StudentAnalyticsApp
```
