<div align="center">

<img src="https://images.unsplash.com/photo-1758691462878-6edc3d3da1be?ixlib=rb-4.1.0&q=80&fm=jpg&crop=entropy&cs=tinysrgb&w=1200&h=420&fit=crop" alt="Doctor consulting with a patient" width="100%" />

# 🏥 Clinic / Doctor Appointment System

**A desktop application to manage patients, doctors, appointments and prescriptions.**

*DBMS Lab · Semester Project*

![C#](https://img.shields.io/badge/C%23-Windows%20Forms-239120?style=for-the-badge&logo=csharp&logoColor=white)
![.NET](https://img.shields.io/badge/.NET-512BD4?style=for-the-badge&logo=dotnet&logoColor=white)
![SQL Server](https://img.shields.io/badge/SQL%20Server-Express-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
![Visual Studio](https://img.shields.io/badge/Visual%20Studio-2022-5C2D91?style=for-the-badge&logo=visualstudio&logoColor=white)
![Status](https://img.shields.io/badge/Status-Completed-14A38B?style=for-the-badge)

[Features](#-features) •
[Screens](#-screens) •
[Database](#-database-design) •
[Setup](#-getting-started) •
[Validation](#-validation-rules) •
[Authors](#-authors)

</div>

---

## 📖 About the Project

The **Clinic / Doctor Appointment System** helps a clinic replace paper registers with a simple, secure and fast desktop application. Receptionists can register patients and book appointments, doctors can record prescriptions, and the admin can view reports for any date range.

The app follows a classic three-layer flow:

```
C# Windows Forms (.NET)  →  ADO.NET  →  SQL Server Express
```

<table>
<tr>
<td width="50%">
<img src="https://images.unsplash.com/photo-1758691461990-03b49d969495?ixlib=rb-4.1.0&q=80&fm=jpg&crop=entropy&cs=tinysrgb&w=800" alt="Doctor writing on a patient chart" />
</td>
<td width="50%">

### Why this project?

- 🗂️ Keeps all patient records in one place
- 📅 Makes booking appointments quick and error-free
- 💊 Stores prescriptions against every appointment
- 📊 Generates reports for any date range
- 🔐 Secure login with role-based access

</td>
</tr>
</table>

---

## ✨ Features

| | Module | What it does |
|---|---|---|
| 👤 | **Patients** | Register, search, edit and delete patient records |
| 🩺 | **Doctors** | Keep doctor details and specializations |
| 📅 | **Appointments** | Book a patient with a doctor and track the status (Booked / Done / Cancelled) |
| 💊 | **Prescriptions** | Record medicines, dosage and notes for each appointment |
| 📊 | **Reports** | Appointments per doctor, patient list and prescriptions for a date range |
| 🔐 | **Login & Roles** | Admin, Receptionist and Doctor see different menu items |

### 🔒 Security

- ✅ **Parameterised queries** (`@u`, `@p`) to prevent SQL injection
- ✅ **Hashed passwords**: the hash is compared, never plain text
- ✅ Role-based menu visibility

---

## 🖥️ Screens

The application has **8 screens**:

| # | Screen | Purpose |
|---|--------|---------|
| 1 | **Login** | Enter username, password and role |
| 2 | **Dashboard** | Summary cards, bar chart and quick actions |
| 3 | **Patient Registration** | Add a new patient |
| 4 | **Patient List** | Search, edit and delete patients |
| 5 | **Doctors** | Add, update and delete doctors |
| 6 | **Appointment Booking** | Choose a patient and a doctor, set date and status |
| 7 | **Prescriptions** | Add medicines for an appointment |
| 8 | **Reports** | Summaries for a date range with PDF export |

<details>
<summary><b>🔑 Screen 1 · Login</b></summary>

| Control | Type | Details / Validation |
|---|---|---|
| Username | TextBox | Required. Trim spaces. Maximum 50 characters |
| Password | TextBox | Required. Hidden characters. Compare the hash |
| Login As | ComboBox | Admin, Receptionist, Doctor. Decides visible menu items |
| LOGIN | Button | Checks the Users table and opens the Dashboard |

![Login](screenshots/01-login.png)
</details>

<details>
<summary><b>📊 Screen 2 · Dashboard</b></summary>

| Control | Type | Details |
|---|---|---|
| Summary cards | Panels + Labels | Patients, today's appointments, doctors and pending items (COUNT queries) |
| Chart | Chart control | Bar chart of appointments per doctor |
| Quick actions | Buttons | Add Patient, Book Appointment, Reports |
| Side menu | Panel + Buttons | Opens every screen. Logout at the bottom |

![Dashboard](screenshots/02-dashboard.png)
</details>

<details>
<summary><b>📝 Screen 3 · Patient Registration</b></summary>

| Control | Type | Details / Validation |
|---|---|---|
| Full Name | TextBox | Required. Letters and spaces only |
| Age | NumericUpDown | Between 0 and 120 |
| Gender | ComboBox | Male, Female, Other |
| Phone | TextBox | Required. Digits only, 11 characters |
| SAVE / CLEAR | Buttons | Save inserts into Patients. Clear resets the fields |

![Patient Registration](screenshots/03-patient-registration.png)
</details>

<details>
<summary><b>📋 Screen 4 · Patient List</b></summary>

| Control | Type | Details |
|---|---|---|
| Search box | TextBox | Search by name or phone using `LIKE` |
| Patient grid | DataGridView | Columns: ID, Name, Age, Gender, Phone |
| Edit | Button | Loads the selected patient for `UPDATE` |
| Delete | Button | Asks for confirmation, then runs `DELETE` |

![Patient List](screenshots/04-patient-list.png)
</details>

<details>
<summary><b>🩺 Screen 5 · Doctor Management</b></summary>

| Control | Type | Details / Validation |
|---|---|---|
| Full Name | TextBox | Required |
| Specialization | ComboBox | General, Dentist, Eye, Child and so on |
| Phone | TextBox | Digits only |
| ADD / UPDATE / DELETE | Buttons | Run `INSERT`, `UPDATE`, `DELETE` on Doctors |
| Doctor grid | DataGridView | Click a row to edit it |

> A doctor who has appointments cannot be deleted (foreign key).

![Doctors](screenshots/05-doctors.png)
</details>

<details>
<summary><b>📅 Screen 6 · Appointment Booking</b></summary>

| Control | Type | Details / Validation |
|---|---|---|
| Patient | ComboBox | Filled from Patients. Required |
| Doctor | ComboBox | Filled from Doctors. Required |
| Date | DateTimePicker | Cannot be in the past |
| Status | ComboBox | Booked, Done, Cancelled |
| Grid | DataGridView | Uses a `JOIN` to show patient and doctor names |

![Appointments](screenshots/06-appointments.png)
</details>

<details>
<summary><b>💊 Screen 7 · Prescriptions</b></summary>

| Control | Type | Details / Validation |
|---|---|---|
| Appointment ID | ComboBox | Select a booked or done appointment |
| Medicine | TextBox | Required. Maximum 100 characters |
| Dosage | TextBox | For example: 1 tablet, twice a day |
| Notes | TextBox | Optional advice. Maximum 200 characters |
| SAVE / DELETE | Buttons | Insert or delete a prescription |

![Prescriptions](screenshots/07-prescriptions.png)
</details>

<details>
<summary><b>📈 Screen 8 · Reports</b></summary>

| Control | Type | Details |
|---|---|---|
| Report Type | ComboBox | Appointments per Doctor, Patient List, Prescriptions |
| From / To | DateTimePickers | Date range for the report |
| Generate | Button | Runs the query and fills the chart and grid |
| Totals label | Label | Total and completed appointments |

![Reports](screenshots/08-reports.png)
</details>

---

## 🗄️ Database Design

| Table | Main columns |
|---|---|
| **Users** | `UserID` (PK), `Username`, `Password`, `Role` |
| **Doctors** | `DoctorID` (PK), `FullName`, `Specialization`, `Phone` |
| **Patients** | `PatientID` (PK), `FullName`, `Age`, `Gender`, `Phone` |
| **Appointments** | `AppointmentID` (PK), `PatientID` (FK), `DoctorID` (FK), `AppointmentDate`, `Status` |
| **Prescriptions** | `PrescriptionID` (PK), `AppointmentID` (FK), `Medicine`, `Dosage`, `Notes` |

```mermaid
erDiagram
    PATIENTS ||--o{ APPOINTMENTS : books
    DOCTORS  ||--o{ APPOINTMENTS : attends
    APPOINTMENTS ||--o{ PRESCRIPTIONS : has

    USERS {
        int UserID PK
        string Username
        string Password
        string Role
    }
    DOCTORS {
        int DoctorID PK
        string FullName
        string Specialization
        string Phone
    }
    PATIENTS {
        int PatientID PK
        string FullName
        int Age
        string Gender
        string Phone
    }
    APPOINTMENTS {
        int AppointmentID PK
        int PatientID FK
        int DoctorID FK
        date AppointmentDate
        string Status
    }
    PRESCRIPTIONS {
        int PrescriptionID PK
        int AppointmentID FK
        string Medicine
        string Dosage
        string Notes
    }
```

### 🔗 Key JOIN query

```sql
SELECT a.AppointmentID,
       p.FullName AS Patient,
       d.FullName AS Doctor,
       a.AppointmentDate,
       a.Status
FROM   Appointments a
JOIN   Patients p ON a.PatientID = p.PatientID
JOIN   Doctors  d ON a.DoctorID  = d.DoctorID
ORDER  BY a.AppointmentDate;
```

---

## 🚀 Getting Started

### Prerequisites

- Windows 10 / 11
- [Visual Studio 2022](https://visualstudio.microsoft.com/) with the **.NET desktop development** workload
- [SQL Server Express](https://www.microsoft.com/sql-server/sql-server-downloads) and SQL Server Management Studio (SSMS)

### Installation

```bash
# 1. Clone the repository
git clone https://github.com/<your-username>/clinic-appointment-system.git
cd clinic-appointment-system
```

1. Open **SSMS** and connect to your SQL Server Express instance.
2. Run `Database/schema.sql` to create the `ClinicDB` database, tables and relationships.
3. Run `Database/sample_data.sql` to insert sample data and demo users.
4. Open `ClinicAppointmentSystem.sln` in **Visual Studio 2022** (NuGet restores `Microsoft.Data.SqlClient` automatically).
5. If your SQL Server instance is not `.\SQLEXPRESS`, change the connection string in `ClinicAppointmentSystem/DataAccess/Db.cs`:

   ```csharp
   private const string DefaultConnectionString =
       @"Data Source=.\SQLEXPRESS;Initial Catalog=ClinicDB;Integrated Security=True;TrustServerCertificate=True;";
   ```

6. Press **F5** to build and run. 🎉

### 🔑 Demo logins

| Username | Password | Login As | Can open |
|---|---|---|---|
| `admin` | `admin123` | Admin | Every screen |
| `reception` | `reception123` | Receptionist | Dashboard, Patients, Patient List, Appointments |
| `doctor` | `doctor123` | Doctor | Dashboard, Patient List (read-only), Appointments, Prescriptions, Reports |

> Passwords are stored as SHA-256 hashes. Photos in the app are loaded from Unsplash at runtime; without internet the screens simply show plain colours.

---

## 📁 Project Structure

```
clinic-appointment-system/
├── README.md
├── LICENSE
├── .gitignore
├── ClinicAppointmentSystem.sln
├── Database/
│   ├── schema.sql              # database, tables, keys, constraints
│   └── sample_data.sql         # demo users, doctors, patients, appointments
├── screenshots/                # screenshots used in this README
└── ClinicAppointmentSystem/
    ├── Program.cs              # Login -> Main window -> Logout loop
    ├── Forms/                  # LoginForm, MainForm + one screen per page
    ├── Models/                 # Patient, Doctor, Appointment
    ├── DataAccess/             # Db.cs (ADO.NET) and Queries.cs (all SQL)
    └── Helpers/                # Validation, Session, PasswordHasher, UI, BarChart, CoverPicture
```

---

## ✅ Validation Rules

- Mandatory fields are not empty
- Phone has digits only, 11 characters
- Age is between 0 and 120
- Appointment date is not in the past
- Patient and doctor exist before booking

Messages are shown to the user with `ErrorProvider`.

---

## 📋 Project Checklist

- [x] Database created with all tables, keys and relationships
- [x] Login works and the role decides the menu
- [x] Every screen can insert, view, update and delete
- [x] One JOIN query shows appointments with names
- [x] Validation messages appear for wrong input
- [x] Screenshots of every form are added to the report

---

<div align="center">

<img src="https://images.unsplash.com/photo-1758691463582-11aea602cd4a?ixlib=rb-4.1.0&q=80&fm=jpg&crop=entropy&cs=tinysrgb&w=1200&h=300&fit=crop" alt="Smiling doctor" width="100%" />

## 👩‍💻 Authors

**Abiha Zahidi** &nbsp;•&nbsp; **Benish Seher**

*DBMS Lab · Semester Project*

⭐ If you like this project, give it a star!

</div>

---

## 🙏 Credits

Photos from [Unsplash](https://unsplash.com):

- [Doctor consults with patient](https://unsplash.com/photos/doctor-consults-with-patient-in-medical-office-iyeUwItlIPk) by [Vitaly Gariev](https://unsplash.com/@silverkblack)
- [Doctor writing on a patient's chart](https://unsplash.com/photos/doctor-writing-on-a-patients-chart-8WYkI3cEZm8) by [Vitaly Gariev](https://unsplash.com/@silverkblack)
- [A smiling doctor with glasses and stethoscope](https://unsplash.com/photos/a-smiling-doctor-with-glasses-and-stethoscope-stands-arms-crossed-XqMo4OlBnh0) by [Vitaly Gariev](https://unsplash.com/@silverkblack)

- [A medication blister pack](https://unsplash.com/photos/white-and-blue-medication-pill-blister-pack-jwWtZrm67VI) by [Christine Sandu](https://unsplash.com/@lenscapewithme) (used in the app's Prescriptions screen)

## 📄 License

Released under the [MIT License](LICENSE). Made as part of a DBMS Lab semester project.
