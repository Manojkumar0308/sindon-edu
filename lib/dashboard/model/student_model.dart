class StudentModel {
  final String name;
  final String studentClass;
  final String? section;
  final String? contact;
  final String? fatherName;
  final String? motherName;
  final String rollNo;
  final String admissionNo;

  final String gender;
  final String? address;
  final String dob;
  final int? dueFee;
  final String month;
  final String amount;
  final String dueDate;
  final String lastPaidMonth;
  final int attendance;
  final int absent;
  final int leave;
  final int avatarIndex;
  final String imageUrl; // 👈 NEW

  StudentModel({
    required this.name,
    required this.studentClass,
    required this.rollNo,
    required this.admissionNo,
    required this.gender,
    required this.dob,
    required this.dueFee,
    required this.lastPaidMonth,
    required this.attendance,
    required this.absent,
    required this.leave,
    required this.avatarIndex,
    required this.imageUrl,
    required this.month,
    required this.amount,
    required this.dueDate, this.fatherName, this.motherName, this.address, this.section, this.contact,
  });
}

final List<StudentModel> dummyStudents = [
  StudentModel(
    name: "Aarav Sharma",
    studentClass: "5-A",
    section: "A",contact: "9889018678",
    fatherName: "Rajesh Sharma",
    motherName: "Kalpana Sharma",
    address: "Flat No.12, Green Park Society,Lucknow,Uttar Pradesh PIN - 226015",
    rollNo: "12",
    admissionNo: "ADM1023",
    gender: "Male",
    dob: "12/05/2014",
    dueFee: 1200,
    lastPaidMonth: "August",
    attendance: 20,
    absent: 2,
    leave: 1,
    avatarIndex: 1,
    imageUrl: "https://randomuser.me/api/portraits/men/32.jpg",
    month: 'September 2025',
    amount: '1200',
    dueDate: '20/09/2025',
  ),
  StudentModel(
    name: "Ananya Sharma",
    studentClass: "3-B",
    section: "B",contact: "9889018678",
    fatherName: "Rajesh Sharma",
    motherName: "Kalpana Sharma",
    address: "Flat No.12, Green Park Society,Lucknow,Uttar Pradesh PIN - 226015",
    rollNo: "8",
    admissionNo: "ADM1045",
    gender: "Female",
    dob: "02/11/2016",
    dueFee: null,
    lastPaidMonth: "September",
    attendance: 22,
    absent: 1,
    leave: 0,
    avatarIndex: 2,
    imageUrl: "https://randomuser.me/api/portraits/women/44.jpg",
    month: '',
    amount: '',
    dueDate: '',
  ),
  StudentModel(
    name: "Vivan Sharma",
    studentClass: "1-A",
    section: "A",contact: "9889018678",
    fatherName: "Rajesh Sharma",
    motherName: "Kalpana Sharma",
    address: "Flat No.12, Green Park Society,Lucknow,Uttar Pradesh PIN - 226015",
    rollNo: "5",
    admissionNo: "ADM1099",
    gender: "Male",
    dob: "20/03/2019",
    dueFee: 800,
    lastPaidMonth: "July",
    attendance: 18,
    absent: 3,
    leave: 2,
    avatarIndex: 3,
    imageUrl: "https://randomuser.me/api/portraits/men/70.jpg",
    month: 'December',
    amount: '800',
    dueDate: '15/12/2025',
  ),
];
