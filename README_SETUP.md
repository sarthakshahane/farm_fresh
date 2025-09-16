# Farm Fresh Organic Farm Website - Setup Instructions

## Overview
This is a Java web application built with JSP and servlets for an organic farming website. The application includes user authentication, product catalog, and farm information.

## Prerequisites
1. **Java Development Kit (JDK) 8 or higher** ✅ (Installed - Java 23.0.2)
2. **Apache Tomcat Server** (Required for JSP/Servlet applications)
3. **MySQL Database** (Required for user authentication and data storage)

## Setup Instructions

### Step 1: Install Apache Tomcat
1. Download Apache Tomcat from: https://tomcat.apache.org/download-90.cgi
2. Extract to a directory (e.g., `C:\apache-tomcat-9.0.xx`)
3. Set environment variable `CATALINA_HOME` to the Tomcat directory
4. Add `%CATALINA_HOME%\bin` to your PATH

### Step 2: Install MySQL Database
1. Download MySQL from: https://dev.mysql.com/downloads/mysql/
2. Install MySQL Server
3. Start MySQL service
4. Create database using the provided script:
   ```bash
   mysql -u root -p < database_setup.sql
   ```

### Step 3: Configure Database Connection
The database configuration is in `src/main/java/com/univ/db/DBConfig.java`:
- Database: `jdbc_connect`
- Host: `localhost:3306`
- Username: `root`
- Password: (set your MySQL root password)

### Step 4: Build and Deploy the Application

#### Option A: Using Eclipse IDE
1. Open Eclipse IDE
2. Import the project as "Existing Projects into Workspace"
3. Right-click project → Properties → Project Facets
4. Enable "Dynamic Web Module" and "Java"
5. Set Target Runtime to your Tomcat installation
6. Right-click project → Run As → Run on Server

#### Option B: Manual Deployment
1. Compile Java files:
   ```bash
   javac -cp "path/to/tomcat/lib/*" src/main/java/com/univ/**/*.java
   ```

2. Create WAR file:
   ```bash
   jar -cvf FarmFresh.war -C src/main/webapp .
   ```

3. Deploy to Tomcat:
   - Copy `FarmFresh.war` to `%CATALINA_HOME%/webapps/`
   - Start Tomcat: `%CATALINA_HOME%/bin/startup.bat`

### Step 5: Access the Application
1. Start Tomcat server
2. Open browser and navigate to: `http://localhost:8080/FarmFresh/`
3. The application will redirect to login page

## Default Login Credentials
- **Username:** `admin`
- **Password:** `admin123`

## Application Features
- ✅ **Homepage** - Complete organic farm information
- ✅ **About Us** - Farm history and mission
- ✅ **Products** - Organic vegetable and fruit catalog
- ✅ **Services** - Farming services information
- ✅ **Team** - Farm team members
- ✅ **Blog** - Farming articles and tips
- ✅ **Contact** - Farm contact information
- ✅ **User Authentication** - Login/Registration system
- ✅ **Admin Panel** - Administrative interface

## File Structure
```
Farm_fresh/
├── src/main/java/com/univ/
│   ├── DAO/           # Data Access Objects
│   ├── DTO/           # Data Transfer Objects
│   ├── db/            # Database configuration
│   └── serv/          # Servlets
├── src/main/webapp/
│   ├── *.jsp          # JSP pages
│   ├── css/           # Stylesheets
│   ├── js/            # JavaScript files
│   ├── img/           # Images
│   └── WEB-INF/       # Web configuration
└── database_setup.sql # Database setup script
```

## Troubleshooting

### Common Issues:
1. **Database Connection Error**: Ensure MySQL is running and credentials are correct
2. **JSP Compilation Error**: Check Tomcat installation and Java version compatibility
3. **404 Error**: Verify WAR file deployment and context path
4. **Login Issues**: Check database connection and user table data

### Logs Location:
- Tomcat logs: `%CATALINA_HOME%/logs/`
- Application logs: Check Tomcat console output

## Development Notes
- The application uses Jakarta EE (formerly Java EE) servlet API
- Database operations are handled through DAO pattern
- Session management is implemented for user authentication
- Responsive design with Bootstrap CSS framework

## Support
For technical support or questions about the application setup, please refer to the application logs or contact the development team.
