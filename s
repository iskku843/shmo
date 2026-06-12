<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>مكتب شموخ الأسمري للمحاماة والاستشارات القانونية</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700;900&family=Tajawal:wght@300;400;500;700&display=swap" rel="stylesheet">
<style>
  *, *::before, *::after { margin: 0; padding: 0; box-sizing: border-box; }

  :root {
    --gold: #C9A84C;
    --gold-light: #E8C97A;
    --gold-pale: #F5EDD0;
    --dark: #0D0D0D;
    --dark-2: #161616;
    --dark-3: #1E1E1E;
    --dark-4: #2A2A2A;
    --text-main: #F0EAD6;
    --text-muted: #A89E88;
    --text-light: #D4C9A8;
    --border: rgba(201,168,76,0.2);
    --border-strong: rgba(201,168,76,0.5);
  }

  html { scroll-behavior: smooth; }

  body {
    font-family: 'Tajawal', sans-serif;
    background: var(--dark);
    color: var(--text-main);
    overflow-x: hidden;
    cursor: default;
  }

  /* NAV */
  nav {
    position: fixed; top: 0; width: 100%; z-index: 100;
    padding: 1.2rem 5%;
    display: flex; align-items: center; justify-content: space-between;
    background: rgba(13,13,13,0.92);
    backdrop-filter: blur(12px);
    border-bottom: 1px solid var(--border);
    transition: all 0.3s;
  }

  .nav-logo {
    font-family: 'Playfair Display', serif;
    font-size: 1.1rem;
    color: var(--gold);
    letter-spacing: 0.05em;
    line-height: 1.3;
    text-align: right;
  }

  .nav-logo span {
    display: block;
    font-size: 0.65rem;
    color: var(--text-muted);
    font-family: 'Tajawal', sans-serif;
    letter-spacing: 0.15em;
    font-weight: 400;
    text-transform: uppercase;
  }

  .nav-links {
    display: flex; gap: 2.5rem; list-style: none;
  }

  .nav-links a {
    text-decoration: none;
    color: var(--text-muted);
    font-size: 0.85rem;
    font-weight: 400;
    letter-spacing: 0.1em;
    transition: color 0.3s;
    position: relative;
  }

  .nav-links a::after {
    content: '';
    position: absolute; bottom: -4px; right: 0;
    width: 0; height: 1px;
    background: var(--gold);
    transition: width 0.3s;
  }

  .nav-links a:hover { color: var(--gold); }
  .nav-links a:hover::after { width: 100%; }

  .nav-cta {
    padding: 0.5rem 1.5rem;
    border: 1px solid var(--gold);
    color: var(--gold) !important;
    font-size: 0.8rem !important;
  }

  .nav-cta::after { display: none !important; }
  .nav-cta:hover { background: var(--gold) !important; color: var(--dark) !important; }

  /* HERO */
  .hero {
    min-height: 100vh;
    display: flex; align-items: center;
    padding: 0 5%;
    position: relative;
    overflow: hidden;
  }

  .hero-bg {
    position: absolute; inset: 0;
    background:
      radial-gradient(ellipse 60% 80% at 80% 50%, rgba(201,168,76,0.04) 0%, transparent 70%),
      radial-gradient(ellipse 40% 60% at 20% 80%, rgba(201,168,76,0.03) 0%, transparent 60%);
  }

  .hero-lines {
    position: absolute; inset: 0; overflow: hidden;
    opacity: 0.15;
  }

  .hero-lines::before {
    content: '';
    position: absolute;
    top: -20%; left: 55%;
    width: 1px; height: 140%;
    background: linear-gradient(to bottom, transparent, var(--gold), transparent);
    transform: rotate(8deg);
  }

  .hero-lines::after {
    content: '';
    position: absolute;
    top: -20%; left: 65%;
    width: 1px; height: 140%;
    background: linear-gradient(to bottom, transparent, var(--gold), transparent);
    transform: rotate(8deg);
  }

  .hero-content {
    position: relative; z-index: 2;
    max-width: 750px;
    animation: fadeUp 1s ease both;
  }

  @keyframes fadeUp {
    from { opacity: 0; transform: translateY(40px); }
    to { opacity: 1; transform: translateY(0); }
  }

  .hero-eyebrow {
    display: flex; align-items: center; gap: 1rem;
    margin-bottom: 2rem;
  }

  .eyebrow-line {
    width: 50px; height: 1px;
    background: var(--gold);
  }

  .eyebrow-text {
    font-size: 0.7rem;
    letter-spacing: 0.3em;
    color: var(--gold);
    text-transform: uppercase;
    font-weight: 500;
  }

  .hero h1 {
    font-family: 'Playfair Display', serif;
    font-size: clamp(3rem, 7vw, 6rem);
    font-weight: 900;
    line-height: 1.05;
    color: var(--text-main);
    margin-bottom: 0.2rem;
  }

  .hero h1 .accent {
    color: var(--gold);
    display: block;
  }

  .hero-subtitle {
    font-size: clamp(1.1rem, 2vw, 1.4rem);
    color: var(--text-muted);
    font-weight: 300;
    margin: 1.5rem 0 2.5rem;
    line-height: 1.8;
    max-width: 560px;
  }

  .hero-actions {
    display: flex; gap: 1.2rem; flex-wrap: wrap;
  }

  .btn-primary {
    display: inline-block;
    padding: 1rem 2.5rem;
    background: var(--gold);
    color: var(--dark);
    text-decoration: none;
    font-size: 0.85rem;
    font-weight: 700;
    letter-spacing: 0.15em;
    transition: all 0.3s;
    clip-path: polygon(0 0, calc(100% - 12px) 0, 100% 12px, 100% 100%, 12px 100%, 0 calc(100% - 12px));
  }

  .btn-primary:hover {
    background: var(--gold-light);
    transform: translateY(-2px);
  }

  .btn-outline {
    display: inline-block;
    padding: 1rem 2.5rem;
    border: 1px solid var(--border-strong);
    color: var(--text-light);
    text-decoration: none;
    font-size: 0.85rem;
    letter-spacing: 0.1em;
    transition: all 0.3s;
  }

  .btn-outline:hover {
    border-color: var(--gold);
    color: var(--gold);
    transform: translateY(-2px);
  }

  /* STATS BAR */
  .stats-bar {
    background: var(--dark-3);
    border-top: 1px solid var(--border);
    border-bottom: 1px solid var(--border);
    padding: 2rem 5%;
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 1px;
  }

  .stat-item {
    padding: 1rem 2rem;
    text-align: center;
    border-left: 1px solid var(--border);
    animation: fadeUp 0.8s ease both;
  }

  .stat-item:last-child { border-left: none; }

  .stat-num {
    font-family: 'Playfair Display', serif;
    font-size: 2.5rem;
    color: var(--gold);
    font-weight: 700;
    line-height: 1;
    display: block;
  }

  .stat-label {
    font-size: 0.78rem;
    color: var(--text-muted);
    letter-spacing: 0.1em;
    margin-top: 0.4rem;
    display: block;
  }

  /* SECTION STYLES */
  section { padding: 7rem 5%; }

  .section-header {
    margin-bottom: 4rem;
  }

  .section-tag {
    font-size: 0.65rem;
    letter-spacing: 0.35em;
    color: var(--gold);
    text-transform: uppercase;
    display: flex; align-items: center; gap: 0.8rem;
    margin-bottom: 1.2rem;
  }

  .section-tag::before {
    content: '';
    width: 30px; height: 1px;
    background: var(--gold);
  }

  .section-title {
    font-family: 'Playfair Display', serif;
    font-size: clamp(2rem, 4vw, 3rem);
    font-weight: 700;
    line-height: 1.2;
    color: var(--text-main);
  }

  .section-title .gold { color: var(--gold); }

  .section-desc {
    font-size: 1rem;
    color: var(--text-muted);
    line-height: 1.9;
    max-width: 600px;
    margin-top: 1rem;
    font-weight: 300;
  }

  /* SERVICES */
  .services-bg { background: var(--dark-2); }

  .services-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 1.5px;
    background: var(--border);
  }

  .service-card {
    background: var(--dark-2);
    padding: 2.5rem;
    position: relative;
    overflow: hidden;
    transition: all 0.4s;
    cursor: default;
  }

  .service-card::before {
    content: '';
    position: absolute;
    bottom: 0; right: 0;
    width: 0; height: 2px;
    background: var(--gold);
    transition: width 0.4s;
  }

  .service-card:hover { background: var(--dark-3); }
  .service-card:hover::before { width: 100%; }

  .service-icon {
    width: 50px; height: 50px;
    border: 1px solid var(--border-strong);
    display: flex; align-items: center; justify-content: center;
    margin-bottom: 1.5rem;
    font-size: 1.3rem;
    color: var(--gold);
    transition: all 0.3s;
  }

  .service-card:hover .service-icon {
    background: var(--gold);
    color: var(--dark);
    border-color: var(--gold);
  }

  .service-card h3 {
    font-family: 'Playfair Display', serif;
    font-size: 1.2rem;
    color: var(--text-main);
    margin-bottom: 0.8rem;
    font-weight: 700;
  }

  .service-card p {
    font-size: 0.88rem;
    color: var(--text-muted);
    line-height: 1.8;
    font-weight: 300;
  }

  .service-num {
    position: absolute;
    top: 1.5rem; left: 1.5rem;
    font-family: 'Playfair Display', serif;
    font-size: 0.75rem;
    color: var(--border-strong);
    letter-spacing: 0.1em;
  }

  /* ABOUT */
  .about-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 6rem;
    align-items: center;
  }

  .about-visual {
    position: relative;
  }

  .about-frame {
    width: 100%;
    aspect-ratio: 4/5;
    background: var(--dark-3);
    border: 1px solid var(--border);
    position: relative;
    overflow: hidden;
  }

  .about-frame-inner {
    position: absolute; inset: 20px;
    border: 1px solid var(--border);
    display: flex; align-items: center; justify-content: center;
  }

  .about-frame-icon {
    font-size: 5rem;
    color: var(--border);
  }

  .about-badge {
    position: absolute;
    bottom: -20px; right: -20px;
    background: var(--gold);
    color: var(--dark);
    padding: 1.5rem;
    width: 130px; height: 130px;
    display: flex; flex-direction: column;
    align-items: center; justify-content: center;
    text-align: center;
  }

  .about-badge strong {
    font-family: 'Playfair Display', serif;
    font-size: 2.2rem;
    line-height: 1;
    font-weight: 900;
  }

  .about-badge span {
    font-size: 0.65rem;
    letter-spacing: 0.1em;
    text-transform: uppercase;
    margin-top: 0.3rem;
    font-weight: 700;
  }

  .about-text .values {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 1rem;
    margin-top: 2.5rem;
  }

  .value-item {
    padding: 1.2rem;
    border: 1px solid var(--border);
    transition: border-color 0.3s;
  }

  .value-item:hover { border-color: var(--border-strong); }

  .value-item h4 {
    font-size: 0.9rem;
    color: var(--gold);
    margin-bottom: 0.4rem;
    font-weight: 700;
    display: flex; align-items: center; gap: 0.5rem;
  }

  .value-item p {
    font-size: 0.8rem;
    color: var(--text-muted);
    line-height: 1.7;
    font-weight: 300;
  }

  /* TEAM */
  .team-bg { background: var(--dark-2); }

  .team-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 2rem;
  }

  .team-card {
    position: relative;
    overflow: hidden;
    border: 1px solid var(--border);
    transition: border-color 0.4s;
  }

  .team-card:hover { border-color: var(--border-strong); }

  .team-photo {
    width: 100%;
    aspect-ratio: 3/4;
    background: var(--dark-4);
    display: flex; align-items: center; justify-content: center;
    position: relative;
    overflow: hidden;
  }

  .team-photo-icon {
    font-size: 5rem;
    color: var(--border);
  }

  .team-overlay {
    position: absolute; inset: 0;
    background: linear-gradient(to top, var(--dark) 0%, transparent 60%);
  }

  .team-info {
    padding: 1.5rem;
    background: var(--dark-3);
  }

  .team-name {
    font-family: 'Playfair Display', serif;
    font-size: 1.15rem;
    color: var(--text-main);
    margin-bottom: 0.3rem;
    font-weight: 700;
  }

  .team-role {
    font-size: 0.78rem;
    color: var(--gold);
    letter-spacing: 0.1em;
    margin-bottom: 0.8rem;
    font-weight: 500;
  }

  .team-desc {
    font-size: 0.82rem;
    color: var(--text-muted);
    line-height: 1.7;
    font-weight: 300;
  }

  /* PROCESS */
  .process-steps {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 0;
    position: relative;
  }

  .process-steps::before {
    content: '';
    position: absolute;
    top: 28px; right: 12.5%; left: 12.5%;
    height: 1px;
    background: var(--border);
    z-index: 0;
  }

  .process-step {
    text-align: center;
    padding: 0 1.5rem;
    position: relative;
    z-index: 1;
  }

  .step-circle {
    width: 56px; height: 56px;
    border: 1px solid var(--border-strong);
    border-radius: 50%;
    display: flex; align-items: center; justify-content: center;
    margin: 0 auto 1.5rem;
    background: var(--dark);
    position: relative;
    transition: all 0.3s;
  }

  .process-step:hover .step-circle {
    background: var(--gold);
    border-color: var(--gold);
  }

  .step-num {
    font-family: 'Playfair Display', serif;
    font-size: 1.1rem;
    color: var(--gold);
    font-weight: 700;
    transition: color 0.3s;
  }

  .process-step:hover .step-num { color: var(--dark); }

  .step-title {
    font-size: 0.9rem;
    font-weight: 700;
    color: var(--text-main);
    margin-bottom: 0.6rem;
  }

  .step-desc {
    font-size: 0.8rem;
    color: var(--text-muted);
    line-height: 1.7;
    font-weight: 300;
  }

  /* TESTIMONIALS */
  .testimonials-bg { background: var(--dark-2); }

  .testimonials-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 1.5rem;
  }

  .testimonial-card {
    background: var(--dark);
    border: 1px solid var(--border);
    padding: 2rem;
    position: relative;
    transition: border-color 0.3s;
  }

  .testimonial-card:hover { border-color: var(--border-strong); }

  .quote-mark {
    font-family: 'Playfair Display', serif;
    font-size: 4rem;
    color: var(--gold);
    line-height: 0.5;
    margin-bottom: 1rem;
    display: block;
    opacity: 0.4;
  }

  .testimonial-text {
    font-size: 0.88rem;
    color: var(--text-light);
    line-height: 1.9;
    font-weight: 300;
    margin-bottom: 1.5rem;
    font-style: italic;
  }

  .testimonial-author {
    display: flex; align-items: center; gap: 1rem;
    border-top: 1px solid var(--border);
    padding-top: 1rem;
  }

  .author-avatar {
    width: 38px; height: 38px;
    border-radius: 50%;
    background: var(--gold);
    color: var(--dark);
    display: flex; align-items: center; justify-content: center;
    font-size: 0.75rem;
    font-weight: 700;
    flex-shrink: 0;
  }

  .author-name {
    font-size: 0.85rem;
    font-weight: 700;
    color: var(--text-main);
  }

  .author-title {
    font-size: 0.72rem;
    color: var(--text-muted);
    margin-top: 0.1rem;
  }

  /* CONTACT */
  .contact-grid {
    display: grid;
    grid-template-columns: 1fr 1.4fr;
    gap: 5rem;
    align-items: start;
  }

  .contact-info h3 {
    font-family: 'Playfair Display', serif;
    font-size: 1.8rem;
    color: var(--text-main);
    margin-bottom: 1rem;
    font-weight: 700;
  }

  .contact-info p {
    font-size: 0.9rem;
    color: var(--text-muted);
    line-height: 1.9;
    font-weight: 300;
    margin-bottom: 2rem;
  }

  .contact-items {
    display: flex; flex-direction: column; gap: 1.2rem;
  }

  .contact-item {
    display: flex; align-items: center; gap: 1rem;
    padding: 1rem 1.2rem;
    border: 1px solid var(--border);
    transition: border-color 0.3s;
  }

  .contact-item:hover { border-color: var(--border-strong); }

  .contact-item-icon {
    width: 38px; height: 38px;
    border: 1px solid var(--border-strong);
    display: flex; align-items: center; justify-content: center;
    color: var(--gold);
    font-size: 0.9rem;
    flex-shrink: 0;
  }

  .contact-item-text { font-size: 0.85rem; }

  .contact-item-label {
    color: var(--text-muted);
    font-size: 0.7rem;
    letter-spacing: 0.1em;
    display: block;
    margin-bottom: 0.2rem;
  }

  .contact-item-val { color: var(--text-main); font-weight: 500; }

  /* FORM */
  .contact-form {
    background: var(--dark-3);
    border: 1px solid var(--border);
    padding: 2.5rem;
  }

  .form-title {
    font-family: 'Playfair Display', serif;
    font-size: 1.3rem;
    color: var(--text-main);
    margin-bottom: 2rem;
    font-weight: 700;
  }

  .form-row {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 1rem;
    margin-bottom: 1rem;
  }

  .form-group {
    margin-bottom: 1rem;
  }

  .form-group label {
    display: block;
    font-size: 0.72rem;
    letter-spacing: 0.15em;
    color: var(--text-muted);
    text-transform: uppercase;
    margin-bottom: 0.5rem;
  }

  .form-group input,
  .form-group select,
  .form-group textarea {
    width: 100%;
    background: var(--dark-4);
    border: 1px solid var(--border);
    color: var(--text-main);
    padding: 0.8rem 1rem;
    font-family: 'Tajawal', sans-serif;
    font-size: 0.88rem;
    outline: none;
    transition: border-color 0.3s;
    -webkit-appearance: none;
    direction: rtl;
  }

  .form-group input:focus,
  .form-group select:focus,
  .form-group textarea:focus {
    border-color: var(--gold);
  }

  .form-group textarea { resize: vertical; min-height: 120px; }

  .form-group select option { background: var(--dark-4); }

  .form-submit {
    width: 100%;
    padding: 1rem;
    background: var(--gold);
    color: var(--dark);
    border: none;
    font-family: 'Tajawal', sans-serif;
    font-size: 0.9rem;
    font-weight: 700;
    letter-spacing: 0.15em;
    cursor: pointer;
    transition: all 0.3s;
    clip-path: polygon(0 0, calc(100% - 10px) 0, 100% 10px, 100% 100%, 10px 100%, 0 calc(100% - 10px));
  }

  .form-submit:hover {
    background: var(--gold-light);
    transform: translateY(-1px);
  }

  /* FOOTER */
  footer {
    background: var(--dark);
    border-top: 1px solid var(--border);
    padding: 3rem 5% 2rem;
  }

  .footer-grid {
    display: grid;
    grid-template-columns: 2fr 1fr 1fr 1fr;
    gap: 3rem;
    padding-bottom: 2rem;
    border-bottom: 1px solid var(--border);
    margin-bottom: 2rem;
  }

  .footer-brand p {
    font-size: 0.83rem;
    color: var(--text-muted);
    line-height: 1.8;
    font-weight: 300;
    margin-top: 1rem;
  }

  .footer-logo {
    font-family: 'Playfair Display', serif;
    font-size: 1.2rem;
    color: var(--gold);
  }

  .footer-col h4 {
    font-size: 0.72rem;
    letter-spacing: 0.2em;
    color: var(--text-light);
    text-transform: uppercase;
    margin-bottom: 1.2rem;
    font-weight: 500;
  }

  .footer-col ul { list-style: none; }

  .footer-col li {
    margin-bottom: 0.6rem;
  }

  .footer-col a {
    text-decoration: none;
    font-size: 0.83rem;
    color: var(--text-muted);
    transition: color 0.3s;
    font-weight: 300;
  }

  .footer-col a:hover { color: var(--gold); }

  .footer-bottom {
    display: flex; justify-content: space-between; align-items: center;
    font-size: 0.75rem;
    color: var(--text-muted);
  }

  .footer-social {
    display: flex; gap: 0.8rem;
  }

  .social-link {
    width: 34px; height: 34px;
    border: 1px solid var(--border);
    display: flex; align-items: center; justify-content: center;
    color: var(--text-muted);
    text-decoration: none;
    font-size: 0.75rem;
    transition: all 0.3s;
  }

  .social-link:hover {
    border-color: var(--gold);
    color: var(--gold);
  }

  /* DIVIDER */
  .gold-divider {
    width: 60px; height: 2px;
    background: linear-gradient(to left, var(--gold), transparent);
    margin-bottom: 1rem;
  }

  /* SCROLL ANIM */
  .reveal {
    opacity: 0;
    transform: translateY(30px);
    transition: all 0.7s ease;
  }

  .reveal.visible {
    opacity: 1;
    transform: translateY(0);
  }

  @media (max-width: 900px) {
    .services-grid, .team-grid, .testimonials-grid {
      grid-template-columns: 1fr;
    }
    .about-grid, .contact-grid {
      grid-template-columns: 1fr;
      gap: 2rem;
    }
    .process-steps {
      grid-template-columns: 1fr 1fr;
    }
    .stats-bar {
      grid-template-columns: 1fr 1fr;
    }
    .footer-grid {
      grid-template-columns: 1fr 1fr;
    }
    .nav-links { display: none; }
    .form-row { grid-template-columns: 1fr; }
  }
</style>
</head>
<body>

<!-- NAV -->
<nav>
  <div class="nav-logo">
    مكتب شموخ الأسمري
    <span>للمحاماة والاستشارات القانونية</span>
  </div>
  <ul class="nav-links">
    <li><a href="#services">خدماتنا</a></li>
    <li><a href="#about">عن المكتب</a></li>
    <li><a href="#team">فريق العمل</a></li>
    <li><a href="#testimonials">آراء العملاء</a></li>
    <li><a href="#contact" class="nav-cta">تواصل معنا</a></li>
  </ul>
</nav>

<!-- HERO -->
<section class="hero" id="home">
  <div class="hero-bg"></div>
  <div class="hero-lines"></div>
  <div class="hero-content">
    <div class="hero-eyebrow">
      <div class="eyebrow-line"></div>
      <span class="eyebrow-text">مكتب محاماة واستشارات قانونية</span>
    </div>
    <h1>
      شموخٌ في القانون
      <span class="accent">وثقةٌ في الحقوق</span>
    </h1>
    <p class="hero-subtitle">
      مكتب شموخ الأسمري للمحاماة — نقدّم خدمات قانونية متميزة تجمع بين العمق الأكاديمي والخبرة الميدانية، لحماية حقوقكم وتحقيق مصالحكم في جميع أنحاء المملكة العربية السعودية.
    </p>
    <div class="hero-actions">
      <a href="#contact" class="btn-primary">احجز استشارة مجانية</a>
      <a href="#services" class="btn-outline">استكشف خدماتنا</a>
    </div>
  </div>
</section>

<!-- STATS -->
<div class="stats-bar">
  <div class="stat-item">
    <span class="stat-num">+500</span>
    <span class="stat-label">قضية مُنجزة بنجاح</span>
  </div>
  <div class="stat-item">
    <span class="stat-num">15+</span>
    <span class="stat-label">سنة من الخبرة القانونية</span>
  </div>
  <div class="stat-item">
    <span class="stat-num">98%</span>
    <span class="stat-label">نسبة رضا العملاء</span>
  </div>
  <div class="stat-item">
    <span class="stat-num">12</span>
    <span class="stat-label">محامٍ ومستشار قانوني</span>
  </div>
</div>

<!-- SERVICES -->
<section id="services" class="services-bg">
  <div class="section-header reveal">
    <div class="section-tag">تخصصاتنا القانونية</div>
    <h2 class="section-title">خدمات قانونية شاملة<br>على <span class="gold">أعلى المستويات</span></h2>
    <p class="section-desc">نتخصص في طيف واسع من المجالات القانونية لنكون الشريك الموثوق لكل احتياجاتكم القانونية.</p>
  </div>
  <div class="services-grid reveal">

    <div class="service-card">
      <span class="service-num">01</span>
      <div class="service-icon">⚖️</div>
      <h3>التقاضي والمرافعة</h3>
      <p>تمثيل احترافي أمام المحاكم بكل درجاتها، من المحاكم الابتدائية حتى المحكمة العليا، مع إعداد متكامل لكل ملف قضائي.</p>
    </div>

    <div class="service-card">
      <span class="service-num">02</span>
      <div class="service-icon">🏢</div>
      <h3>قانون الشركات والأعمال</h3>
      <p>تأسيس الشركات، صياغة العقود التجارية، الاندماجات والاستحواذات، وحل النزاعات التجارية خارج وداخل المحاكم.</p>
    </div>

    <div class="service-card">
      <span class="service-num">03</span>
      <div class="service-icon">🏠</div>
      <h3>القضايا العقارية</h3>
      <p>إدارة عقود البيع والإيجار، فض النزاعات العقارية، توثيق الملكيات، والمتابعة أمام هيئات التسوية العقارية.</p>
    </div>

    <div class="service-card">
      <span class="service-num">04</span>
      <div class="service-icon">👨‍👩‍👧</div>
      <h3>الأحوال الشخصية والأسرة</h3>
      <p>قضايا الزواج والطلاق والحضانة والنفقة والميراث، مع التعامل بحساسية واحترافية تامة مع الشؤون الأسرية.</p>
    </div>

    <div class="service-card">
      <span class="service-num">05</span>
      <div class="service-icon">💼</div>
      <h3>قانون العمل والتوظيف</h3>
      <p>الدفاع عن حقوق أصحاب العمل والموظفين، صياغة عقود العمل، نزاعات الفصل التعسفي، والمطالبات أمام المحاكم العمالية.</p>
    </div>

    <div class="service-card">
      <span class="service-num">06</span>
      <div class="service-icon">🛡️</div>
      <h3>الاستشارات القانونية</h3>
      <p>تقديم آراء قانونية متخصصة وشاملة للأفراد والمؤسسات، مع إعداد الدراسات القانونية اللازمة لاتخاذ القرارات.</p>
    </div>

  </div>
</section>

<!-- ABOUT -->
<section id="about">
  <div class="about-grid">
    <div class="about-visual reveal">
      <div class="about-frame">
        <div class="about-frame-inner">
          <div style="text-align:center; color: var(--text-muted);">
            <div style="font-size:4rem; margin-bottom:1rem; opacity:0.4;">⚖️</div>
            <div style="font-family:'Playfair Display',serif; font-size:1.1rem; color:var(--gold); opacity:0.6;">مكتب شموخ الأسمري</div>
          </div>
        </div>
        <div class="about-badge">
          <strong>2009</strong>
          <span>تأسس عام</span>
        </div>
      </div>
    </div>
    <div class="about-text reveal">
      <div class="section-tag">قصتنا</div>
      <h2 class="section-title">شموخ الأسمري<br><span class="gold">رسالة ورؤية</span></h2>
      <div class="gold-divider"></div>
      <p class="section-desc">
        تأسس مكتب شموخ الأسمري للمحاماة عام 2009 على يد المحامية الأستاذة شموخ الأسمري، خريجة كلية الحقوق بجامعة الملك عبدالعزيز، بهدف واضح: تقديم خدمة قانونية متميزة تجمع الأمانة بالكفاءة.
      </p>
      <p class="section-desc" style="margin-top:1rem;">
        على مدى أكثر من خمسة عشر عامًا، نمى المكتب ليصبح من أبرز المكاتب القانونية في المملكة، محافظًا على قيمه الراسخة في تحقيق العدالة وصون حقوق موكليه.
      </p>
      <div class="values">
        <div class="value-item">
          <h4>✦ النزاهة</h4>
          <p>الشفافية التامة مع الموكل في كل خطوة من خطوات القضية.</p>
        </div>
        <div class="value-item">
          <h4>✦ الكفاءة</h4>
          <p>فريق من خيرة المحامين ذوي الخبرة والتخصص الدقيق.</p>
        </div>
        <div class="value-item">
          <h4>✦ الالتزام</h4>
          <p>التفرغ التام لكل قضية وتحقيق أعلى نتائج ممكنة.</p>
        </div>
        <div class="value-item">
          <h4>✦ السرية</h4>
          <p>ضمان سرية المعلومات وحماية خصوصية الموكل.</p>
        </div>
      </div>
    </div>
  </div>
</section>

<!-- TEAM -->
<section id="team" class="team-bg">
  <div class="section-header reveal">
    <div class="section-tag">كفاءات قانونية</div>
    <h2 class="section-title">فريق <span class="gold">متخصص ومتميز</span></h2>
    <p class="section-desc">يضم المكتب نخبة من المحامين والمستشارين القانونيين المؤهلين تأهيلًا عاليًا.</p>
  </div>
  <div class="team-grid reveal">

    <div class="team-card">
      <div class="team-photo">
        <div class="team-photo-icon">👩‍⚖️</div>
        <div class="team-overlay"></div>
      </div>
      <div class="team-info">
        <div class="team-name">أ. شموخ الأسمري</div>
        <div class="team-role">المؤسسة والمحامية الرئيسية</div>
        <p class="team-desc">محامية متخصصة في قانون الأعمال والنزاعات التجارية، حاملة لماجستير القانون من جامعة الملك عبدالعزيز.</p>
      </div>
    </div>

    <div class="team-card">
      <div class="team-photo">
        <div class="team-photo-icon">👨‍⚖️</div>
        <div class="team-overlay"></div>
      </div>
      <div class="team-info">
        <div class="team-name">أ. فيصل الحارثي</div>
        <div class="team-role">مستشار قانوني أول</div>
        <p class="team-desc">متخصص في قانون الأسرة والأحوال الشخصية، بخبرة تمتد لأكثر من عشر سنوات أمام المحاكم.</p>
      </div>
    </div>

    <div class="team-card">
      <div class="team-photo">
        <div class="team-photo-icon">👩‍⚖️</div>
        <div class="team-overlay"></div>
      </div>
      <div class="team-info">
        <div class="team-name">أ. ريم القحطاني</div>
        <div class="team-role">محامية - قانون العمل</div>
        <p class="team-desc">متخصصة في نزاعات العمل وتمثيل الشركات أمام المحاكم العمالية في جميع أنحاء المملكة.</p>
      </div>
    </div>

  </div>
</section>

<!-- PROCESS -->
<section id="process">
  <div class="section-header reveal" style="text-align:center; max-width:600px; margin:0 auto 4rem;">
    <div class="section-tag" style="justify-content:center;">منهجيتنا في العمل</div>
    <h2 class="section-title">كيف نتعامل <span class="gold">مع قضيتك</span></h2>
  </div>
  <div class="process-steps reveal">
    <div class="process-step">
      <div class="step-circle"><span class="step-num">01</span></div>
      <div class="step-title">الاستشارة الأولى</div>
      <p class="step-desc">جلسة مجانية لدراسة وضعك القانوني وتقييم القضية بشكل دقيق وشامل.</p>
    </div>
    <div class="process-step">
      <div class="step-circle"><span class="step-num">02</span></div>
      <div class="step-title">التحليل والدراسة</div>
      <p class="step-desc">دراسة معمقة للمستندات والوقائع وإعداد الاستراتيجية القانونية المناسبة.</p>
    </div>
    <div class="process-step">
      <div class="step-circle"><span class="step-num">03</span></div>
      <div class="step-title">المتابعة والتنفيذ</div>
      <p class="step-desc">تمثيلك أمام المحاكم والجهات المعنية مع تحديثات دورية بمستجدات القضية.</p>
    </div>
    <div class="process-step">
      <div class="step-circle"><span class="step-num">04</span></div>
      <div class="step-title">تحقيق النتائج</div>
      <p class="step-desc">الحصول على أفضل النتائج الممكنة وضمان تنفيذ الأحكام وحماية حقوقك.</p>
    </div>
  </div>
</section>

<!-- TESTIMONIALS -->
<section id="testimonials" class="testimonials-bg">
  <div class="section-header reveal">
    <div class="section-tag">ماذا يقول عملاؤنا</div>
    <h2 class="section-title">ثقة مبنية على <span class="gold">نتائج حقيقية</span></h2>
  </div>
  <div class="testimonials-grid reveal">

    <div class="testimonial-card">
      <span class="quote-mark">"</span>
      <p class="testimonial-text">تعاملت مع مكتب شموخ الأسمري في قضية تجارية بالغة التعقيد. أبهرني مستوى الاحترافية والتفاني في العمل. النتيجة فاقت توقعاتي بكل المقاييس.</p>
      <div class="testimonial-author">
        <div class="author-avatar">خأ</div>
        <div>
          <div class="author-name">خالد الأحمدي</div>
          <div class="author-title">مدير تنفيذي — شركة الأحمدي للتجارة</div>
        </div>
      </div>
    </div>

    <div class="testimonial-card">
      <span class="quote-mark">"</span>
      <p class="testimonial-text">في أصعب مرحلة من حياتي العائلية، وجدت في الأستاذة شموخ ليس فقط محامية كفؤة، بل إنسانة تفهم وتقدر الظروف. الحمد لله انتهت القضية بأفضل نتيجة.</p>
      <div class="testimonial-author">
        <div class="author-avatar">نم</div>
        <div>
          <div class="author-name">نورة المطيري</div>
          <div class="author-title">موكلة في قضية أسرية</div>
        </div>
      </div>
    </div>

    <div class="testimonial-card">
      <span class="quote-mark">"</span>
      <p class="testimonial-text">شركتنا تتعامل مع المكتب منذ سبع سنوات في كل شؤوننا القانونية. الثقة والشفافية والكفاءة هي العنوان. لن نفكر في التعامل مع جهة أخرى أبدًا.</p>
      <div class="testimonial-author">
        <div class="author-avatar">سغ</div>
        <div>
          <div class="author-name">سعد الغامدي</div>
          <div class="author-title">الرئيس التنفيذي — مجموعة الغامدي</div>
        </div>
      </div>
    </div>

  </div>
</section>

<!-- CONTACT -->
<section id="contact">
  <div class="section-header reveal">
    <div class="section-tag">ابدأ اليوم</div>
    <h2 class="section-title">نحن هنا <span class="gold">لخدمتكم</span></h2>
  </div>
  <div class="contact-grid reveal">

    <div class="contact-info">
      <h3>تواصلوا معنا</h3>
      <p>نحرص على الرد على جميع الاستفسارات في أسرع وقت ممكن. استشارتكم الأولى مجانية ومُلزمة بالسرية التامة.</p>
      <div class="contact-items">
        <div class="contact-item">
          <div class="contact-item-icon">📍</div>
          <div class="contact-item-text">
            <span class="contact-item-label">العنوان</span>
            <span class="contact-item-val">جدة، حي الروضة — برج الأعمال، الطابق 14</span>
          </div>
        </div>
        <div class="contact-item">
          <div class="contact-item-icon">📞</div>
          <div class="contact-item-text">
            <span class="contact-item-label">الهاتف</span>
            <span class="contact-item-val" dir="ltr">+966 12 XXX XXXX</span>
          </div>
        </div>
        <div class="contact-item">
          <div class="contact-item-icon">✉️</div>
          <div class="contact-item-text">
            <span class="contact-item-label">البريد الإلكتروني</span>
            <span class="contact-item-val">info@shumukh-law.sa</span>
          </div>
        </div>
        <div class="contact-item">
          <div class="contact-item-icon">🕐</div>
          <div class="contact-item-text">
            <span class="contact-item-label">ساعات العمل</span>
            <span class="contact-item-val">الأحد – الخميس: 8 ص – 6 م</span>
          </div>
        </div>
      </div>
    </div>

    <div class="contact-form">
      <div class="form-title">احجز استشارتك المجانية</div>
      <div class="form-row">
        <div class="form-group">
          <label>الاسم الكامل</label>
          <input type="text" placeholder="الاسم الكامل">
        </div>
        <div class="form-group">
          <label>رقم الجوال</label>
          <input type="tel" placeholder="+966 5X XXX XXXX" dir="ltr">
        </div>
      </div>
      <div class="form-group">
        <label>البريد الإلكتروني</label>
        <input type="email" placeholder="email@example.com" dir="ltr">
      </div>
      <div class="form-group">
        <label>نوع القضية / الاستشارة</label>
        <select>
          <option value="">اختر التخصص المناسب</option>
          <option>قانون الأعمال والشركات</option>
          <option>القضايا العقارية</option>
          <option>الأحوال الشخصية والأسرة</option>
          <option>قانون العمل</option>
          <option>التقاضي والمرافعة</option>
          <option>استشارة قانونية عامة</option>
        </select>
      </div>
      <div class="form-group">
        <label>تفاصيل القضية</label>
        <textarea placeholder="اشرح باختصار طبيعة قضيتك أو استشارتك القانونية..."></textarea>
      </div>
      <button class="form-submit">إرسال الطلب ←</button>
    </div>

  </div>
</section>

<!-- FOOTER -->
<footer>
  <div class="footer-grid">
    <div class="footer-brand">
      <div class="footer-logo">مكتب شموخ الأسمري</div>
      <p>مكتب محاماة واستشارات قانونية متخصص، نحمي حقوقكم ونحقق مصالحكم بكل أمانة واحترافية في المملكة العربية السعودية.</p>
    </div>
    <div class="footer-col">
      <h4>خدماتنا</h4>
      <ul>
        <li><a href="#services">قانون الأعمال</a></li>
        <li><a href="#services">القضايا العقارية</a></li>
        <li><a href="#services">الأحوال الشخصية</a></li>
        <li><a href="#services">قانون العمل</a></li>
        <li><a href="#services">الاستشارات</a></li>
      </ul>
    </div>
    <div class="footer-col">
      <h4>المكتب</h4>
      <ul>
        <li><a href="#about">عن المكتب</a></li>
        <li><a href="#team">فريق العمل</a></li>
        <li><a href="#testimonials">آراء العملاء</a></li>
        <li><a href="#process">منهجية العمل</a></li>
      </ul>
    </div>
    <div class="footer-col">
      <h4>التواصل</h4>
      <ul>
        <li><a href="#">جدة، حي الروضة</a></li>
        <li><a href="#">+966 12 XXX XXXX</a></li>
        <li><a href="#">info@shumukh-law.sa</a></li>
        <li><a href="#contact">احجز استشارة</a></li>
      </ul>
    </div>
  </div>
  <div class="footer-bottom">
    <span>© 2024 مكتب شموخ الأسمري للمحاماة. جميع الحقوق محفوظة.</span>
    <div class="footer-social">
      <a href="#" class="social-link">in</a>
      <a href="#" class="social-link">𝕏</a>
      <a href="#" class="social-link">📘</a>
    </div>
  </div>
</footer>

<script>
  // Scroll reveal
  const reveals = document.querySelectorAll('.reveal');
  const observer = new IntersectionObserver((entries) => {
    entries.forEach(e => {
      if (e.isIntersecting) {
        e.target.classList.add('visible');
      }
    });
  }, { threshold: 0.1 });
  reveals.forEach(r => observer.observe(r));

  // Nav scroll effect
  const nav = document.querySelector('nav');
  window.addEventListener('scroll', () => {
    nav.style.padding = window.scrollY > 80 ? '0.8rem 5%' : '1.2rem 5%';
  });

  // Smooth form submit
  document.querySelector('.form-submit').addEventListener('click', function() {
    this.textContent = '✓ تم إرسال الطلب بنجاح';
    this.style.background = '#4a9e68';
    setTimeout(() => {
      this.textContent = 'إرسال الطلب ←';
      this.style.background = '';
    }, 3000);
  });
</script>
</body>
</html>
