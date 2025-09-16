@echo off
echo ========================================
echo Farm Fresh Organic Farm - Setup Script
echo ========================================
echo.

echo Checking Java installation...
java -version
if %errorlevel% neq 0 (
    echo ERROR: Java is not installed or not in PATH
    echo Please install Java JDK 8 or higher
    pause
    exit /b 1
)
echo Java is installed ✓
echo.

echo Checking for Tomcat installation...
where tomcat >nul 2>&1
if %errorlevel% neq 0 (
    echo WARNING: Tomcat is not installed or not in PATH
    echo Please install Apache Tomcat and add it to your PATH
    echo Download from: https://tomcat.apache.org/download-90.cgi
    echo.
) else (
    echo Tomcat is installed ✓
)
echo.

echo Checking for MySQL installation...
where mysql >nul 2>&1
if %errorlevel% neq 0 (
    echo WARNING: MySQL is not installed or not in PATH
    echo Please install MySQL and add it to your PATH
    echo Download from: https://dev.mysql.com/downloads/mysql/
    echo.
) else (
    echo MySQL is installed ✓
    echo.
    echo To set up the database, run:
    echo mysql -u root -p ^< database_setup.sql
    echo.
)
echo.

echo ========================================
echo Setup Instructions:
echo ========================================
echo 1. Install Apache Tomcat (if not already installed)
echo 2. Install MySQL (if not already installed)
echo 3. Set up database using database_setup.sql
echo 4. Deploy the application to Tomcat
echo 5. Access at http://localhost:8080/FarmFresh/
echo.
echo For detailed instructions, see README_SETUP.md
echo.
echo Default login credentials:
echo Username: admin
echo Password: admin123
echo.
pause
