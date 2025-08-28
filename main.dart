import 'dart:io';

void main() {
print("Enter Student name: ");
String? name = stdin.readLineSync();

try {
print("Enter Assignment score: ");
double assignment = double.parse(stdin.readLineSync()!);

print("Enter Midterm score: ");
double midterm = double.parse(stdin.readLineSync()!);

print("Enter Final Exam score: ");
double finalExam = double.parse(stdin.readLineSync()!);


const double passingGrade = 60.0;
const double assignmentWeight = 0.2;
const double midtermWeight = 0.3;
const double finalExamWeight = 0.5;


double finalGrade = (assignment * assignmentWeight) +
(midterm * midtermWeight) +
(finalExam * finalExamWeight);


print("Assignment Score: ${assignment.toStringAsFixed(1)}");
print("Midterm Score: ${midterm.toStringAsFixed(1)}");
print("Final Exam Score: ${finalExam.toStringAsFixed(1)}");
print("Final Grade: ${finalGrade.toStringAsFixed(1)}");


if (finalGrade >= passingGrade) {
print("Passed!");
} else {
print("Failed.") ;
}
} catch (e) {
print("Error: Please enter valid numeric scores only.");
}
}