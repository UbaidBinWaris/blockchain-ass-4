// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract StudentManagement {
    struct Student {
        uint id;
        string name;
        uint age;
        string department;
    }

    // Private on purpose: a public mapping would return empty data
    // for students that do not exist instead of reverting.
    mapping(uint => Student) private students;
    mapping(uint => bool) private exists;

    event StudentAdded(uint indexed id, string name, uint age, string department);
    event StudentUpdated(uint indexed id, string name, uint age, string department);

    modifier studentExists(uint _id) {
        require(exists[_id], "Student does not exist");
        _;
    }

    function addStudent(
        uint _id,
        string memory _name,
        uint _age,
        string memory _department
    ) public {
        require(!exists[_id], "Student already exists");

        students[_id] = Student(_id, _name, _age, _department);
        exists[_id] = true;

        emit StudentAdded(_id, _name, _age, _department);
    }

    function updateStudent(
        uint _id,
        string memory _name,
        uint _age,
        string memory _department
    ) public studentExists(_id) {
        Student storage student = students[_id];
        student.name = _name;
        student.age = _age;
        student.department = _department;

        emit StudentUpdated(_id, _name, _age, _department);
    }

    function getStudent(uint _id)
        public
        view
        studentExists(_id)
        returns (uint id, string memory name, uint age, string memory department)
    {
        Student storage student = students[_id];
        return (student.id, student.name, student.age, student.department);
    }
}
