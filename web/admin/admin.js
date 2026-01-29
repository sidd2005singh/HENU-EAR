function login() {
    const username = document.getElementById('username').value;
    const password = document.getElementById('password').value;

    if (username === 'henuear' && password === '123abc') {
        document.getElementById('login').style.display = 'none';
        document.getElementById('dashboard').style.display = 'block';
        loadDashboard();
    } else {
        alert('Invalid credentials');
    }
}

function loadDashboard() {
    // Demo data
    document.getElementById('totalUsers').textContent = '1';
    document.getElementById('premiumUsers').textContent = '1';
    document.getElementById('totalConversations').textContent = '0';

    const usersList = document.getElementById('usersList');
    usersList.innerHTML = `
        <h2>Users</h2>
        <table style="width:100%; border-collapse: collapse;">
            <tr style="background:#A5AE79; color:white;">
                <th style="padding:10px;">Name</th>
                <th>Email</th>
                <th>Mobile</th>
                <th>Status</th>
            </tr>
            <tr>
                <td style="padding:10px;">Siddharth Singh</td>
                <td>sidd9352@henuear.com</td>
                <td>8094100513</td>
                <td>Premium</td>
            </tr>
        </table>
    `;
}