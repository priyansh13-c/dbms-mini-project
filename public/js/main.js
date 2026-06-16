// Utility function for API calls
async function apiCall(endpoint, method = 'GET', data = null) {
    const options = {
        method,
        headers: {
            'Content-Type': 'application/json'
        }
    };

    if (data) {
        options.body = JSON.stringify(data);
    }

    try {
        const response = await fetch(`/api${endpoint}`, options);
        const result = await response.json();
        
        if (!response.ok) {
            throw new Error(result.error || 'API Error');
        }
        
        return result;
    } catch (error) {
        console.error('API Call Failed:', error);
        throw error;
    }
}

// Show error or success messages
function showMessage(elementId, message, isError = false) {
    const el = document.getElementById(elementId);
    if (el) {
        el.textContent = message;
        el.className = isError ? 'error-msg' : 'success-msg';
        el.classList.remove('hidden');
        setTimeout(() => el.classList.add('hidden'), 5000);
    }
}

// Logout handler
async function handleLogout() {
    try {
        await apiCall('/auth/logout', 'POST');
        window.location.href = '/';
    } catch (error) {
        alert('Logout failed: ' + error.message);
    }
}

// Check session / Redirect if not logged in
// This is simple client-side protection, server also protects routes.
function checkAuth(role) {
    const userId = localStorage.getItem('userId');
    const userRole = localStorage.getItem('role');
    
    if (!userId || userRole !== role) {
        window.location.href = role === 'admin' ? '/admin-login.html' : '/';
    }
}
