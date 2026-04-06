Review.destroy_all
Enrollment.destroy_all
Course.destroy_all
TeacherProfile.destroy_all
Teacher.destroy_all
Student.destroy_all

students = Student.create!([
  { name: "Olivia", email: "olivia@test.com", password: "123456", password_confirmation: "123456" },
  { name: "Mike", email: "mike@test.com", password: "123456", password_confirmation: "123456" },
  { name: "Peter", email: "peter@test.com", password: "123456", password_confirmation: "123456" },
  { name: "John", email: "john@test.com", password: "123456", password_confirmation: "123456" }
])

teachers = Teacher.create!([
  { name: "Dr. Smith" },
  { name: "Dr. Johnson" },
  { name: "Dr. Lee" }
])

TeacherProfile.create!([
  { gender: "Male", age: 45, teacher: teachers[0] },
  { gender: "Female", age: 50, teacher: teachers[1] },
  { gender: "Male", age: 40, teacher: teachers[2] }
])

courses = Course.create!([
  { title: "Operating system", description: "This course focuses on the fundamental principles of operating systems, including process and thread management, memory allocation, file systems, and device I/O control.", teacher: teachers[0] },
  { title: "Web Development", description: "This course covers front-end technologies like HTML, CSS, and JavaScript.", teacher: teachers[1] },
  { title: "Database", description: "This course introduces the basic principles of databases, including data models, relational databases, and SQL query design.", teacher: teachers[2] }
])

Enrollment.create!([
  { student: students[0], course: courses[0] },
  { student: students[0], course: courses[1] },

  { student: students[1], course: courses[1] },
  { student: students[1], course: courses[2] },

  { student: students[2], course: courses[0] },
  { student: students[2], course: courses[2] }
])

Review.create!([
  { content: "Great course!", rating: 5, student: students[0], course: courses[0] },
  { content: "Very useful", rating: 4, student: students[1], course: courses[1] },
  { content: "A bit difficult", rating: 3, student: students[2], course: courses[2] }
])