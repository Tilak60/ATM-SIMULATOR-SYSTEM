# ATM Simulator System

A comprehensive ATM (Automated Teller Machine) banking system simulation built with Java Swing and MySQL database integration.

## 🏧 Features

### **User Authentication**
- Secure login with card number and PIN
- New user registration with comprehensive forms
- Multi-step signup process (3 pages)

### **Banking Operations**
- **Deposit Money** - Add funds to account
- **Cash Withdrawal** - Withdraw money with balance verification
- **Fast Cash** - Quick withdrawal with preset amounts
- **Balance Enquiry** - Check current account balance
- **Mini Statement** - View recent transaction history
- **PIN Change** - Update account PIN securely

### **Account Management**
- Multiple account types (Savings, Current, Fixed Deposit, Recurring)
- Personal information storage
- Transaction history tracking
- Real-time balance updates

## 🛠️ Technology Stack

- **Frontend:** Java Swing (GUI)
- **Backend:** Core Java
- **Database:** MySQL/MariaDB
- **Libraries:** 
  - MySQL JDBC Driver
  - JCalendar (Date Picker)

## 📋 Prerequisites

- Java Development Kit (JDK) 8 or higher
- MySQL/MariaDB Server
- MySQL JDBC Driver
- JCalendar Library

## ⚙️ Installation & Setup

### 1. Clone the Repository
```bash
git clone https://github.com/Tilak60/ATM-SIMULATOR-SYSTEM.git
cd ATM-SIMULATOR-SYSTEM
```

### 2. Database Setup
```sql
CREATE DATABASE bankmanagementsystem;
USE bankmanagementsystem;

-- Run the database_setup.sql file to create all required tables
```

### 3. Configure Database Connection
Update the database credentials in `src/ASimulatorSystem/Conn.java`:
```java
c = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/bankmanagementsystem?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC",
    "root", 
    "your_password"
);
```

### 4. Add Required Libraries
- Place `mysql-connector-j-x.x.x.jar` in the `lib/` folder
- Place `jcalendar-x.x.jar` in the `lib/` folder

### 5. Compile and Run
```bash
# Compile
javac -cp "lib/*" src/ASimulatorSystem/*.java

# Run
java -cp "src;lib/*" ASimulatorSystem.Login
```

## 🚀 Usage

### **Test Login Credentials**
- **Card Number:** `1234567890123456`
- **PIN:** `1234`

### **Creating New Account**
1. Click "SIGN UP" on the login screen
2. Fill out personal details (Page 1)
3. Complete additional information (Page 2)
4. Select account type and services (Page 3)
5. Receive your new card number and PIN

## 📁 Project Structure

```
ATM-Simulator-System/
├── src/
│   └── ASimulatorSystem/
│       ├── Login.java          # Main login screen
│       ├── Signup.java         # Registration Page 1
│       ├── Signup2.java        # Registration Page 2
│       ├── Signup3.java        # Registration Page 3
│       ├── Transactions.java   # Main transaction menu
│       ├── Deposit.java        # Deposit functionality
│       ├── Withdrawl.java      # Withdrawal functionality
│       ├── FastCash.java       # Fast cash feature
│       ├── BalanceEnquiry.java # Balance check
│       ├── MiniStatement.java  # Transaction history
│       ├── Pin.java            # PIN change
│       ├── Conn.java           # Database connection
│       └── icons/              # UI icons and images
├── lib/                        # External libraries
├── database_setup.sql          # Database schema
└── README.md
```

## 🗄️ Database Schema

### Tables Created:
- **signup** - Personal details
- **signuptwo** - Additional information
- **signupthree** - Account details
- **login** - Authentication credentials
- **bank** - Transaction records

## 🎯 Key Features Implemented

- ✅ Professional ATM-like GUI interface
- ✅ Secure user authentication
- ✅ Real-time database operations
- ✅ Transaction history tracking
- ✅ Multiple account types support
- ✅ Error handling and validation
- ✅ Responsive design

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

## 👨‍💻 Author

**Tilak Sancheti**
- GitHub: [@Tilak60](https://github.com/Tilak60)

## 🙏 Acknowledgments

- Original project concept from banking system simulation
- Java Swing documentation and community
- MySQL documentation and tutorials

---

⭐ **If you found this project helpful, please give it a star!** ⭐
