# ShopSphere — Windows quick start
Install JDK 17, Maven 3.9+, Node.js 22 and optionally IntelliJ IDEA / VS Code. Check java -version, mvn -version, node -v, npm -v in a new terminal. Internet is needed for dependencies.
1. Extract ZIP. Double-click START-BACKEND.bat, choose an admin password (8+ characters), wait for port 8080. Keep window open. Admin password is set only when account is first created.
2. Double-click START-FRONTEND.bat. Keep window open. Visit http://localhost:5173.
3. Register a customer, sign in, add products to cart, place a demo COD order, view history. Cart is held in React state and resets on reload. Logout. Sign in as admin@shop.local with the password you chose. Add/edit/delete products and mark orders shipped/delivered. No real payments or shipping.
4. Stop both windows with Ctrl+C. H2 data persists in backend/data. Do not delete it unless you want to reset all data.
## MySQL final demo
Install MySQL Server and Workbench. Run database/setup.sql in Workbench. Stop backend. Open PowerShell in backend and run:
```powershell
$env:DB_USER='root'
$env:DB_PASSWORD='your mysql password'
$env:ADMIN_PASSWORD='choose a strong password'
$env:SPRING_PROFILES_ACTIVE='mysql'
mvn spring-boot:run
```
Restart frontend if needed. MySQL is a separate database; register again. Tables are created automatically. Prices stored as integer paise. JPA uses JDBC underneath; no handwritten JDBC queries.
## Architecture
React components, hooks and React Router -> Vite proxy -> Spring REST controller -> OrderService -> JPA repositories -> H2/MySQL. Spring Security uses session cookies, CSRF tokens, BCrypt and role checks. Orders store item snapshots; checkout validates stock and uses transaction/row locks. Admin inventory edits should not be performed concurrently with checkout in this teaching demo.
## Postman
GET http://localhost:8080/api/csrf; keep cookies and copy token and headerName. POST /api/register JSON {"email":"student@example.com","password":"Student123!"} with token header. POST /api/login using x-www-form-urlencoded username/password and token. GET /api/csrf again after login; use fresh token for POST/PUT/DELETE. GET /api/products; POST /api/orders JSON {"1":1} (replace 1 with actual product ID). GET /api/orders. POST /api/logout with fresh token. Admin endpoints: GET /api/admin/orders; POST /api/admin/products with name,category,price (paise),stock; PUT or DELETE /api/admin/products/{id}; PUT /api/admin/orders/{id} with {"status":"SHIPPED"} then DELIVERED. Customer should receive 403 on admin endpoints.
## Test checklist
Register/login, wrong password, search/filter, cart quantity, checkout and stock reduction, insufficient stock rejection, separate customer order history, admin CRUD, order status, logout, restart persistence. Test MySQL separately. Build frontend with npm run build; backend with mvn clean package. Local demo only; public AWS deployment requires HTTPS, production configuration, secrets management and reverse proxy. No AWS resources provisioned.
## Troubleshooting
Port 8080 or 5173 busy: stop conflicting process. Maven/node not recognized: install and configure PATH, reopen terminal. MySQL access denied: verify password and service. If login fails after restarting, use the original admin password or reset only your disposable demo database. Dependencies must be downloaded on first run.
