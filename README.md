# Student Management Smart Contract

Introduction to Blockchain Technology, Assignment 4 (Section B).

A Solidity contract that stores student records (id, name, age, department) and only allows a record to be read or updated if that student exists.

Contract: [contracts/StudentManagement.sol](contracts/StudentManagement.sol)

## Functions

| Function | What it does | Fails when |
|---|---|---|
| `addStudent(id, name, age, department)` | Stores a new student | The id is already used: `Student already exists` |
| `updateStudent(id, name, age, department)` | Changes the name, age and department | The id is not found: `Student does not exist` |
| `getStudent(id)` | Returns the student's details | The id is not found: `Student does not exist` |

## Run it in Remix

1. Open [Remix](https://remix.ethereum.org) and create `StudentManagement.sol` with the contract code.
2. Compile with Solidity 0.8.20 or later.
3. In **Deploy & Run Transactions**, choose **Remix VM** and click **Deploy**.
4. Call `addStudent` with `1, Ali, 21, Computer Science`.
5. Call `getStudent` with `1` to see the record.
6. Call `updateStudent` with `1, Ali, 22, Software Engineering`, then `getStudent` again to see the change.

## Screenshots

### Student added
![addStudent transaction succeeded](screenshots/01-add-student.png)

### Data retrieved after adding
![getStudent returns the added record](screenshots/02-get-after-add.png)

### Student updated
![updateStudent transaction succeeded](screenshots/03-update-student.png)

### Data retrieved after updating
![getStudent returns the updated record](screenshots/04-get-after-update.png)

### Missing student rejected
![getStudent reverts for an id that does not exist](screenshots/05-missing-student-rejected.png)

`getStudent(99)` reverts with `Student does not exist`, shown in the terminal at the bottom. The values still visible in the left panel are Remix's leftover output from the previous call for id 1.
