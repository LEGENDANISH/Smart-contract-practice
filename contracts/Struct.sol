// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract StudentManagement {
    struct Student {
        uint studentId;
        string name;
        uint age;
    }

    mapping(uint => Student) public students;
    uint public studentCount = 0;

    function addStudent(string memory _name, uint _age) public {
        studentCount++;
        students[studentCount] = Student(studentCount, _name, _age);
    }

    function getStudent(uint _studentId)
        public
        view
        returns (string memory, uint)
    {
        require(
            _studentId > 0 && _studentId <= studentCount,
            "Student does not exist"
        );

        Student storage student = students[_studentId];
        return (student.name, student.age);
    }
}
