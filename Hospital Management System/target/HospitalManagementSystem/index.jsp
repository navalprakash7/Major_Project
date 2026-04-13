<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Hospital Management</title>

<%@include file="component/all_css.jsp"%>

<style>
.hero-section {
    background: linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)), url('img/img3.webp');
    background-size: cover;
    background-position: center;
    height: 450px;
    display: flex;
    align-items: center;
    color: white;
    text-shadow: 2px 2px 4px rgba(0,0,0,0.5);
    margin-bottom: 50px;
}

.feature-icon {
    font-size: 2.5rem;
    color: var(--primary-color);
    margin-bottom: 15px;
}

.section-title {
    position: relative;
    padding-bottom: 15px;
    margin-bottom: 40px;
}

.section-title::after {
    content: '';
    position: absolute;
    bottom: 0;
    left: 50%;
    transform: translateX(-50%);
    width: 60px;
    height: 4px;
    background-color: var(--primary-color);
    border-radius: 2px;
}
</style>

</head>

<body>

<%@include file="component/navbar.jsp"%>

<!-- Hero Section -->
<div class="hero-section text-center">
    <div class="container">
        <h1 class="display-3 fw-bold mb-3">Your Health, Our Priority</h1>
        <p class="lead mb-4">Experience world-class healthcare with our expert doctors and modern facilities.</p>
        <a href="user_appointment.jsp" class="btn btn-primary btn-lg shadow">Book Appointment <i class="fas fa-arrow-right ms-2"></i></a>
    </div>
</div>

<!-- Features -->
<div class="container mb-5">
    <h2 class="text-center section-title">Why Choose Us?</h2>
    <div class="row g-4">

        <div class="col-md-3">
            <div class="card paint-card h-100 text-center p-4">
                <div class="feature-icon"><i class="fas fa-shield-alt"></i></div>
                <h5 class="fw-bold">100% Safety</h5>
                <p class="text-muted small">We maintain the highest standards of safety and hygiene for all our patients.</p>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card paint-card h-100 text-center p-4">
                <div class="feature-icon"><i class="fas fa-pump-medical"></i></div>
                <h5 class="fw-bold">Clean Environment</h5>
                <p class="text-muted small">Our facilities are regularly sanitized to ensure a germ-free environment.</p>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card paint-card h-100 text-center p-4">
                <div class="feature-icon"><i class="fas fa-user-md"></i></div>
                <h5 class="fw-bold">Expert Doctors</h5>
                <p class="text-muted small">Our team consists of highly qualified specialists with years of experience.</p>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card paint-card h-100 text-center p-4">
                <div class="feature-icon"><i class="fas fa-headset"></i></div>
                <h5 class="fw-bold">24/7 Support</h5>
                <p class="text-muted small">Emergency services and medical support are available round the clock.</p>
            </div>
        </div>

    </div>
</div>

<!-- Stats Section -->
<div class="container-fluid bg-primary text-white py-5 mb-5">
    <div class="container">
        <div class="row text-center g-4">
            <div class="col-md-3">
                <h2 class="fw-bold">50+</h2>
                <p class="mb-0">Expert Doctors</p>
            </div>
            <div class="col-md-3">
                <h2 class="fw-bold">10k+</h2>
                <p class="mb-0">Happy Patients</p>
            </div>
            <div class="col-md-3">
                <h2 class="fw-bold">15+</h2>
                <p class="mb-0">Specializations</p>
            </div>
            <div class="col-md-3">
                <h2 class="fw-bold">24/7</h2>
                <p class="mb-0">Emergency Care</p>
            </div>
        </div>
    </div>
</div>

<!-- Footer -->
<footer class="footer mt-0">
    <div class="container">
        <div class="row">
            <div class="col-md-4 mb-4">
                <h5 class="fw-bold mb-3"><i class="fas fa-hospital-user"></i> MEDI HOME</h5>
                <p class="text-muted">Leading healthcare provider committed to delivering excellence in medical services.</p>
            </div>
            <div class="col-md-4 mb-4">
                <h5 class="fw-bold mb-3">Quick Links</h5>
                <ul class="list-unstyled">
                    <li><a href="index.jsp" class="text-decoration-none text-muted">Home</a></li>
                    <li><a href="user_appointment.jsp" class="text-decoration-none text-muted">Book Appointment</a></li>
                    <li><a href="view_appointment.jsp" class="text-decoration-none text-muted">View Status</a></li>
                </ul>
            </div>
            <div class="col-md-4 mb-4">
                <h5 class="fw-bold mb-3">Contact Info</h5>
                <p class="text-muted mb-1"><i class="fas fa-map-marker-alt me-2"></i> 123 Healthcare St, Medical City</p>
                <p class="text-muted mb-1"><i class="fas fa-phone-alt me-2"></i> +1 234 567 890</p>
                <p class="text-muted mb-1"><i class="fas fa-envelope me-2"></i> info@medihome.com</p>
            </div>
        </div>
        <hr class="bg-secondary">
        <div class="text-center text-muted">
            <p class="mb-0">&copy; 2026 Hospital Management System. All Rights Reserved.</p>
        </div>
    </div>
</footer>

</body>
</html>