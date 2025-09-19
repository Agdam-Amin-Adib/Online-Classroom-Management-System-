document.addEventListener('DOMContentLoaded', function() {
    initializeApp();
});

function initializeApp() {
    setupEventListeners();
    
    setCurrentDate();
    
    initializeModals();
    
    initializeFormValidations();
}

function setupEventListeners() {
    const loginForm = document.getElementById('loginForm');
    if (loginForm) {
        loginForm.addEventListener('submit', handleLogin);
    }
    const registerForm = document.getElementById('registerForm');
    if (registerForm) {
        registerForm.addEventListener('submit', handleRegister);
    }
}

document.addEventListener('DOMContentLoaded', function() {
    console.log('Validation script loaded');
    
    // Login Form Validation
    const loginForm = document.getElementById('loginForm');
    if (loginForm) {
        console.log('Login form found');
        loginForm.addEventListener('submit', function(e) {
            let isValid = true;
            const email = document.getElementById('email').value.trim();
            const password = document.getElementById('password').value.trim();
            
            clearErrors();
            
            if (email === '') {
                displayError('email', 'Email address is required');
                isValid = false;
            } else if (!isValidEmail(email)) {
                displayError('email', 'Please enter a valid email address');
                isValid = false;
            }
            
            if (password === '') {
                displayError('password', 'Password is required');
                isValid = false;
            }
            
            if (!isValid) {
                console.log('Validation failed, preventing form submission');
                e.preventDefault();
            } else {
                console.log('Form validated successfully');
            }
        });
    }
});

