<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="AmitPortfolio.Default" %>

<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width,initial-scale=1">
    <meta name="description" content="Amit Kumar Jayswal â€” Senior .NET Full Stack Developer">
    <meta name="theme-color" content="#06132b">
    <title>Amit Kumar Jayswal | Senior .NET Full Stack Developer</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Space+Grotesk:wght@500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="styles.css">
</head>
<body>
    <div class="scroll-progress" id="progress"></div>
    <svg aria-hidden="true" class="svg-defs" xmlns="http://www.w3.org/2000/svg">
        <symbol id="i-code" viewBox="0 0 24 24">
            <path d="m8 7-5 5 5 5M16 7l5 5-5 5M14 4l-4 16" />
        </symbol>
        <symbol id="i-cloud" viewBox="0 0 24 24">
            <path d="M7 18h11a4 4 0 0 0 .5-8A6.5 6.5 0 0 0 6 8.5 4.8 4.8 0 0 0 7 18Z" />
        </symbol>
        <symbol id="i-users" viewBox="0 0 24 24">
            <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2M9 11a4 4 0 1 0 0-8 4 4 0 0 0 0 8ZM20 21v-2a4 4 0 0 0-3-3.87M16 3.13a4 4 0 0 1 0 7.75" />
        </symbol>
        <symbol id="i-briefcase" viewBox="0 0 24 24">
            <rect x="3" y="7" width="18" height="14" rx="2" />
            <path d="M8 7V5a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2M3 12h18M10 12v2h4v-2" />
        </symbol>
        <symbol id="i-layers" viewBox="0 0 24 24">
            <path d="m12 3 9 5-9 5-9-5 9-5ZM3 12l9 5 9-5M3 16l9 5 9-5" />
        </symbol>
        <symbol id="i-trophy" viewBox="0 0 24 24">
            <path d="M8 21h8M12 17v4M7 4h10v5a5 5 0 0 1-10 0V4ZM7 7H4v2a4 4 0 0 0 4 4M17 7h3v2a4 4 0 0 1-4 4" />
        </symbol>
        <symbol id="i-mail" viewBox="0 0 24 24">
            <rect x="3" y="5" width="18" height="14" rx="2" />
            <path d="m3 7 9 6 9-6" />
        </symbol>
        <symbol id="i-arrow" viewBox="0 0 24 24">
            <path d="M5 12h14M12 5l7 7-7 7" />
        </symbol>
        <symbol id="i-download" viewBox="0 0 24 24">
            <path d="M12 3v12m-5-5 5 5 5-5M4 17v4h16v-4" />
        </symbol>
        <symbol id="i-star" viewBox="0 0 24 24">
            <path d="m12 3 2.8 5.7 6.2.9-4.5 4.4 1.1 6.2-5.6-3-5.6 3 1.1-6.2L3 9.6l6.2-.9L12 3Z" />
        </symbol>
        <symbol id="i-pin" viewBox="0 0 24 24">
            <path d="M20 10c0 5-8 12-8 12S4 15 4 10a8 8 0 1 1 16 0Z" />
            <circle cx="12" cy="10" r="2.5" />
        </symbol>
    </svg>
    <header class="header">
        <a class="brand" href="#home" aria-label="Amit Kumar Jayswal home">
            <img class="brand-logo" src="assets/akj_logo.png" alt="Amit Kumar Jayswal - .NET Full Stack Developer">
        </a>

        <button class="menu-toggle" id="menuToggle" aria-label="Open navigation">â˜°</button>
        <nav id="nav">
            <a class="active" href="#home">Home</a><a href="#about">About Me</a><a href="#experience">Work Experience</a><a href="#education">Education &amp; Certifications</a><a href="#skills">Technical Skills</a><a href="#projects">Projects / Portfolio</a><a href="#achievements">Achievements &amp; Recognition</a><a href="#contact">Contact Me</a>
        </nav>
        <div class="header-actions">
            <a class="button button-small" href="assets/files/Amit_Kumar_Jayswal_CV.pdf" download>
                <svg>
                    <use href="#i-download" />
                </svg>
                Download CV</a>
            <button class="theme-toggle" id="themeToggle" aria-label="Toggle theme">â˜¼</button>
        </div>
    </header>
    <main>
        <section id="home" class="hero section">
            <div class="hero-bg-grid"></div>
            <div class="hero-copy">
                <div class="eyebrow"><span></span>HELLO, I'M</div>
                <h1>Amit Kumar <span>Jayswal</span></h1>
                <h2>Senior .NET Full Stack <span>Developer</span></h2>
                <p class="hero-intro">Senior software developer with 8+ years of experience designing, developing and maintaining scalable web applications and enterprise solutions.</p>
                <div class="hero-highlights">
                    <div>
                        <svg>
                            <use href="#i-code" />
                        </svg><span><b>8+ Years</b><small>Experience</small></span>
                    </div>
                    <div><span class="net-icon">.NET</span><span><b>Full Stack</b><small>Development</small></span></div>
                    <div>
                        <svg>
                            <use href="#i-cloud" />
                        </svg><span><b>Enterprise</b><small>Applications</small></span>
                    </div>
                    <div>
                        <svg>
                            <use href="#i-users" />
                        </svg><span><b>Team</b><small>Leadership</small></span>
                    </div>
                </div>
                <div class="hero-buttons">
                    <a class="button" href="assets/files/Amit_Kumar_Jayswal_CV.pdf" download>
                        <svg>
                            <use href="#i-download" />
                        </svg>
                        Download CV
                    <svg>
                        <use href="#i-arrow" />
                    </svg></a><a class="button button-ghost" href="#projects">â–¦ &nbsp; View My Projects
                        <svg>
                            <use href="#i-arrow" />
                        </svg></a><a class="button button-ghost" href="#contact"><svg><use href="#i-mail" /></svg>
                            Contact Me</a>
                </div>
                <div class="social-links"><a href="https://www.linkedin.com/in/amit-kumar-jayswal-5a0181235" target="_blank" rel="noopener noreferrer">in &nbsp; LinkedIn</a><a href="https://github.com/" target="_blank" rel="noreferrer">â—‰ &nbsp; GitHub</a><span class="open-status"><i></i> Open to opportunities</span></div>
            </div>
            <div class="hero-visual">
                <div class="photo-ring ring-one"></div>
                <div class="photo-ring ring-two"></div>
                <div class="hero-photo">
                    <img src="assets/profile-photo.png" alt="Professional portrait of Amit Kumar Jayswal">
                </div>
                <div class="tech-float tech-dotnet">.NET</div>
                <div class="tech-float tech-aws">aws</div>
                <div class="tech-float tech-angular"><b>A</b><small>Angular</small></div>
                <div class="tech-float tech-sql"><b>â–¤</b><small>SQL Server</small></div>
                <div class="orbit-caption">BUILDING â€¢ SCALING â€¢ DELIVERING</div>
            </div>
            <div class="stats-bar">
                <div>
                    <svg>
                        <use href="#i-briefcase" />
                    </svg><strong>8+</strong><span>Years Experience</span>
                </div>
                <div>
                    <svg>
                        <use href="#i-layers" />
                    </svg><strong>4</strong><span>Industry Domains</span>
                </div>
                <div>
                    <svg>
                        <use href="#i-users" />
                    </svg><strong>5</strong><span>Developers Led</span>
                </div>
                <div>
                    <svg>
                        <use href="#i-trophy" />
                    </svg><strong>4Ã—</strong><span>Employee of the Month</span>
                </div>
            </div>
        </section>

        <section id="about" class="section">
            <div class="section-heading">
                <div class="eyebrow"><span></span>A LITTLE ABOUT ME</div>
                <h2>About <span>Me</span></h2>
            </div>
            <div class="about-layout">
                <div class="about-copy">
                    <p>
                        I am a Senior .NET Full Stack Developer with 8+ years of experience
        in software development, enterprise application development,
        and API development.

                    </p>

                    <p>
                        My technical expertise includes C#, .NET Framework 4.8, .NET 6/7/8,
        ASP.NET Core, Angular, TypeScript, SQL Server, AWS, and Microservices.
        I have worked across Insurance, FinTech, Banking, and Payment Gateway domains.

                    </p>

                    <p>
                        Currently, I am expanding my skills in Generative AI and Agentic AI
        through a professional training program at NIIT, focusing on Python
        for AI applications, Conversational AI Agents, Retrieval-Augmented
        Generation (RAG), and Autonomous Multi-Agent Systems.

                    </p>

                    <p>
                        I enjoy solving complex technical problems, building scalable and
        maintainable applications, optimizing performance, and collaborating
        with development teams to deliver business solutions.

                    </p>

                    <a class="text-link" href="#experience">Explore my experience

                        <svg>
                            <use href="#i-arrow" />
                        </svg>
                    </a>
                </div>
                <div class="about-cards">
                    <article class="glass-card">
                        <span class="icon-tile">
                            <svg>
                                <use href="#i-code" />
                            </svg></span><div>
                                <h3>Full Stack Development</h3>
                                <p>C#, .NET, Angular, SQL Server</p>
                            </div>
                    </article>
                    <article class="glass-card">
                        <span class="icon-tile">
                            <svg>
                                <use href="#i-cloud" />
                            </svg></span><div>
                                <h3>Cloud &amp; DevOps</h3>
                                <p>AWS, Docker, CI/CD</p>
                            </div>
                    </article>
                    <article class="glass-card">
                        <span class="icon-tile">
                            <svg>
                                <use href="#i-layers" />
                            </svg></span><div>
                                <h3>Scalable Solutions</h3>
                                <p>Microservices, REST APIs</p>
                            </div>
                    </article>
                    <article class="glass-card">
                        <span class="icon-tile">
                            <svg>
                                <use href="#i-users" />
                            </svg></span><div>
                                <h3>Team Collaboration</h3>
                                <p>Code reviews, mentoring, delivery</p>
                            </div>
                    </article>
                </div>
                <div class="recognition-card">
                    <svg class="big-trophy">
                        <use href="#i-trophy" />
                    </svg><h3>Recognition</h3>
                    <p><b>4Ã—</b> Employee of the Month</p>
                    <p><b>â˜…</b> Employee of the Year</p>
                    <p><b>âœ¦</b> HackFest Winner</p>
                </div>
            </div>
        </section>

        <section id="experience" class="section section-alt">
            <div class="section-heading">
                <div class="eyebrow"><span></span>CAREER JOURNEY</div>
                <h2>Work <span>Experience</span></h2>
                <p class="section-subtitle">My professional journey in software development</p>
            </div>
            <div class="experience-grid">
                <article class="experience-card">
                    <div class="company-mark freelancer">âœ¦</div>
                    <small>OCT 2025 â€“ PRESENT</small><h3>Freelancer</h3>
                    <h4>Full Stack .NET Developer</h4>
                    <p>Developing client-based web applications and microservices using C#, ASP.NET Core, Angular, SQL Server, EF Core, AWS and Docker.</p>
                </article>
                <article class="experience-card">
                    <div class="company-mark exl">EXL</div>
                    <small>JUN 2025 â€“ AUG 2025</small><h3>EXL Services</h3>
                    <h4>Senior Consultant C1</h4>
                    <p>Led and coordinated a team of 5 developers in the FinTech domain, including code reviews, test coordination and defect resolution.</p>
                </article>
                <article class="experience-card">
                    <div class="company-mark gradatim">G</div>
                    <small>FEB 2023 â€“ JAN 2024</small><h3>Gradatim IT Ventures</h3>
                    <h4>Senior Product Development Engineer</h4>
                    <p>Developed insurance domain applications and coordinated a team of 2 developers.</p>
                </article>
                <article class="experience-card">
                    <div class="company-mark nearby">N</div>
                    <small>JUN 2016 â€“ OCT 2022</small><h3>NearBy Technologies</h3>
                    <h4>Senior Software Developer</h4>
                    <p>Worked across Insurance, FinTech, Banking and Payment Gateway domains.</p>
                </article>
            </div>
        </section>

        <section id="education" class="section">
            <div class="section-heading">
                <div class="eyebrow"><span></span>LEARNING &amp; GROWTH</div>
                <h2>Education &amp; <span>Certifications</span></h2>
                <p class="section-subtitle">Academic qualifications and professional learning</p>
            </div>
            <div class="education-grid education-list">
                <article class="education-card">
                    <span class="education-icon">MBA</span><div>
                        <small>2023</small><h3>MBA (IT)</h3>
                        <p>JECRC University, Jaipur</p>
                        <span class="education-type">Postgraduate Degree</span>
                    </div>
                </article>
                <article class="education-card">
                    <span class="education-icon">NIIT</span><div>
                        <small>2015</small><h3>GNIIT (Software Engineer)</h3>
                        <p>National Institute of Information Technology, Chennai</p>
                        <span class="education-type">Professional Programme</span>
                    </div>
                </article>
                <article class="education-card">
                    <span class="education-icon">HSC</span><div>
                        <small>2010</small><h3>Higher Secondary Certificate (HSC)</h3>
                        <p>Rajasthan Board</p>
                        <span class="education-type">Senior Secondary</span>
                    </div>
                </article>
                <article class="education-card">
                    <span class="education-icon">SSC</span><div>
                        <small>2008</small><h3>Secondary School Certificate (SSC)</h3>
                        <p>Rajasthan Board</p>
                        <span class="education-type">Secondary</span>
                    </div>
                </article>
            </div>
            <div class="certification-strip">
                <span class="certification-mark">âœ¦</span><div>
                    <small>PROFESSIONAL CERTIFICATION</small><h3>GNIIT (Software Engineer)</h3>
                    <p>National Institute of Information Technology (NIIT)</p>
                </div>
                <span class="certification-status">Completed</span>
            </div>
            <%--</section>--%>

            <div class="certification-strip ai-training-strip">
                <span class="certification-mark">AI</span><div>
                    <small>PROFESSIONAL DEVELOPMENT &amp; TRAINING</small>
                    <h3>Generative AI &amp; Agentic AI Program | NIIT</h3>
                    <p><strong>Building Agentic AI Systems</strong> Â· In Progress</p>
                    <p><strong>Coursework:</strong> Python for AI Embedded Applications (AI240); Build Intelligent Conversational Agents (AI405); Build RAG Based Systems (AI406); Build Autonomous Multi Agent Systems (AI407); Capstone Project: Engineer an Autonomous Agentic AI System (AI408).</p>
                    <p><strong>Focus Areas:</strong> Generative AI, Python for AI Applications, Conversational AI Agents, RAG, Autonomous Multi-Agent Systems, Agentic AI.</p>
                </div>
                <span class="certification-status">In Progress</span>
            </div>
        </section>


        <section id="skills" class="section section-alt">
            <div class="section-heading">
                <div class="eyebrow"><span></span>MY TOOLKIT</div>
                <h2>Technical <span>Skills</span></h2>
                <p class="section-subtitle">A broad toolkit across backend, frontend, cloud, architecture and delivery</p>
            </div>
            <div class="skill-grid skill-grid-detailed">
                <article class="skill-card skill-card-detailed">
                    <div class="skill-icon skill-icon-01">{ }</div>
                    <div class="skill-card-copy">
                        <span class="skill-number">01 / 12</span><h3>Programming Languages</h3>
                        <p>C#, Python, JavaScript, TypeScript</p>
                    </div>
                </article>
                <article class="skill-card skill-card-detailed">
                    <div class="skill-icon skill-icon-02">.NET</div>
                    <div class="skill-card-copy">
                        <span class="skill-number">02 / 12</span><h3>.NET & Backend Technologies</h3>
                        <p>.NET Framework 4.8, .NET 6/7/8, ASP.NET, ASP.NET Core, ASP.NET Core Web API, RESTful APIs, WCF, Windows Services</p>
                    </div>
                </article>
                <article class="skill-card skill-card-detailed">
                    <div class="skill-icon skill-icon-03">A</div>
                    <div class="skill-card-copy">
                        <span class="skill-number">03 / 12</span><h3>Frontend Technologies</h3>
                        <p>Angular 15+, HTML5, CSS3, Bootstrap, jQuery</p>
                    </div>
                </article>
                <article class="skill-card skill-card-detailed">
                    <div class="skill-icon skill-icon-04">â–¤</div>
                    <div class="skill-card-copy">
                        <span class="skill-number">04 / 12</span><h3>Database & ORM</h3>
                        <p>SQL Server, T-SQL, Stored Procedures, Database Design, Query Optimization, Entity Framework, EF Core, LINQ, ADO.NET</p>
                    </div>
                </article>
                <article class="skill-card skill-card-detailed">
                    <div class="skill-icon skill-icon-05">âŒ˜</div>
                    <div class="skill-card-copy">
                        <span class="skill-number">05 / 12</span><h3>Architecture & Design</h3>
                        <p>Microservices, Clean Architecture, N-Tier Architecture, MVC, Repository Pattern, Dependency Injection, SOLID Principles, Design Patterns, API Gateway</p>
                    </div>
                </article>
                <article class="skill-card skill-card-detailed">
                    <div class="skill-icon skill-icon-06">â˜</div>
                    <div class="skill-card-copy">
                        <span class="skill-number">06 / 12</span><h3>Cloud & DevOps</h3>
                        <p>AWS (S3, Lambda, EC2, CloudWatch), Docker, CI/CD</p>
                    </div>
                </article>
                <article class="skill-card skill-card-detailed">
                    <div class="skill-icon skill-icon-07">â—‡</div>
                    <div class="skill-card-copy">
                        <span class="skill-number">07 / 12</span><h3>Security</h3>
                        <p>JWT Authentication, OAuth 2.0, Authentication & Authorization</p>
                    </div>
                </article>
                <article class="skill-card skill-card-detailed">
                    <div class="skill-icon skill-icon-08">âš™</div>
                    <div class="skill-card-copy">
                        <span class="skill-number">08 / 12</span><h3>Testing & Tools</h3>
                        <p>Unit Testing, Test Scenarios, Code Reviews, Git, Bitbucket, Visual Studio, VS Code, Postman, Swagger, JIRA, IIS</p>
                    </div>
                </article>
                <article class="skill-card skill-card-detailed">
                    <div class="skill-icon skill-icon-09">â†—</div>
                    <div class="skill-card-copy">
                        <span class="skill-number">09 / 12</span><h3>Performance & Reliability</h3>
                        <p>Caching, Logging, Performance Optimization</p>
                    </div>
                </article>
                <article class="skill-card skill-card-detailed">
                    <div class="skill-icon skill-icon-10">â—·</div>
                    <div class="skill-card-copy">
                        <span class="skill-number">10 / 12</span><h3>Methodologies</h3>
                        <p>Agile/Scrum, Software Development Life Cycle (SDLC)</p>
                    </div>
                </article>
                <article class="skill-card skill-card-detailed">
                    <div class="skill-icon skill-icon-11">âœ§</div>
                    <div class="skill-card-copy">
                        <span class="skill-number">11 / 12</span><h3>AI Productivity Tools</h3>
                        <p>ChatGPT, Google Gemini, GitHub Copilot</p>
                    </div>
                </article>
                <article class="skill-card skill-card-detailed">
                    <div class="skill-icon skill-icon-11">âœ§</div>
                    <div class="skill-card-copy">
                        <span class="skill-number">12 / 12</span><h3>AI & Generative AI (Coursework)</h3>
                        <p>Generative AI, Agentic AI, Conversational AI, Retrieval-Augmented Generation (RAG), Multi-Agent Systems</p>
                    </div>
                </article>

            </div>
        </section>

        <section id="projects" class="section">
            <div class="section-heading">
                <div class="eyebrow"><span></span>SELECTED WORK</div>
                <h2>Projects / <span>Portfolio</span></h2>
                <p class="section-subtitle">Eight application projects across e-commerce, utility billing, insurance, banking and fintech</p>
            </div>
            <div class="project-grid project-grid-six">
                <article class="project-card">
                    <div class="project-art art-blue">
                        <span>01</span><div class="project-symbol">ðŸ›’</div>
                        <div class="project-art-label">E-COMMERCE Â· ORDER MANAGEMENT</div>
                    </div>
                    <div class="project-content">
                        <small>E-COMMERCE Â· ORDER MANAGEMENT</small><h3>E-Commerce &amp; Order Management System</h3>
                        <p>Web-based shopping platform for product browsing, carts, order placement and tracking, with an admin panel for products, inventory, customers and orders.</p>
                        <div class="tag-list"><span>C#</span><span>ASP.NET Core Web API</span><span>Angular</span><span>SQL Server</span></div>
                        <button class="text-link project-detail" data-project="ecommerce">
                            View project details
                            <svg>
                                <use href="#i-arrow" />
                            </svg></button>
                    </div>
                </article>
                <article class="project-card">
                    <div class="project-art art-teal">
                        <span>02</span><div class="project-symbol">â–¤</div>
                        <div class="project-art-label">UTILITY BILLING Â· WEB APPLICATION</div>
                    </div>
                    <div class="project-content">
                        <small>UTILITY BILLING Â· WEB APPLICATION</small><h3>Utility Billing System</h3>
                        <p>Web-based system for customer information, utility consumption, bill generation, payment tracking and billing records.</p>
                        <div class="tag-list"><span>C#</span><span>ASP.NET Core Web API</span><span>Angular</span><span>Azure</span></div>
                        <button class="text-link project-detail" data-project="utility">
                            View project details
                            <svg>
                                <use href="#i-arrow" />
                            </svg></button>
                    </div>
                </article>
                <article class="project-card">
                    <div class="project-art art-purple">
                        <span>03</span><div class="project-symbol">âœš</div>
                        <div class="project-art-label">GROUP HEALTH Â· INSURANCE</div>
                    </div>
                    <div class="project-content">
                        <small>GROUP HEALTH Â· INSURANCE</small><h3>Health Insurance Service</h3>
                        <p>Group health insurance platform with secure microservices-based REST APIs for third-party integrations and a responsive operations portal.</p>
                        <div class="tag-list"><span>ASP.NET Core 6</span><span>Angular 19</span><span>Microservices</span><span>AWS</span></div>
                        <button class="text-link project-detail" data-project="health">
                            View project details
                            <svg>
                                <use href="#i-arrow" />
                            </svg></button>
                    </div>
                </article>
                <article class="project-card">
                    <div class="project-art art-blue">
                        <span>04</span><div class="project-symbol">âœº</div>
                        <div class="project-art-label">LIFE INSURANCE Â· ENTERPRISE</div>
                    </div>
                    <div class="project-content">
                        <small>LIFE INSURANCE Â· ENTERPRISE</small><h3>Sun Life Insurance Service</h3>
                        <p>Life insurance management system supporting policy purchase, policy management and claim processing.</p>
                        <div class="tag-list"><span>ASP.NET Core 6</span><span>Angular 17</span><span>SQL Server</span><span>AWS</span></div>
                        <button class="text-link project-detail" data-project="sunlife">
                            View project details
                            <svg>
                                <use href="#i-arrow" />
                            </svg></button>
                    </div>
                </article>
                <article class="project-card">
                    <div class="project-art art-teal">
                        <span>05</span><div class="project-symbol">â–§</div>
                        <div class="project-art-label">GOVERNMENT SERVICES Â· PAN</div>
                    </div>
                    <div class="project-content">
                        <small>GOVERNMENT SERVICES Â· PAN</small><h3>PAN Card Service</h3>
                        <p>PAN card registration and update system integrated with UTIITS APIs for PAN-related services.</p>
                        <div class="tag-list"><span>C#</span><span>ASP.NET 4.8</span><span>Web API</span><span>AWS</span></div>
                        <button class="text-link project-detail" data-project="pan">
                            View project details
                            <svg>
                                <use href="#i-arrow" />
                            </svg></button>
                    </div>
                </article>
                <article class="project-card">
                    <div class="project-art art-purple">
                        <span>06</span><div class="project-symbol">â‚¹</div>
                        <div class="project-art-label">BANKING Â· MICRO ATM</div>
                    </div>
                    <div class="project-content">
                        <small>BANKING Â· MICRO ATM</small><h3>Micro ATM Service</h3>
                        <p>Micro ATM platform supporting cash withdrawals, balance enquiries and automated KYC processing through NPCI and banking APIs.</p>
                        <div class="tag-list"><span>ASP.NET Core 6</span><span>Web API</span><span>SQL Server</span><span>AWS</span></div>
                        <button class="text-link project-detail" data-project="microatm">
                            View project details
                            <svg>
                                <use href="#i-arrow" />
                            </svg></button>
                    </div>
                </article>
                <article class="project-card">
                    <div class="project-art art-blue">
                        <span>07</span><div class="project-symbol">â‡„</div>
                        <div class="project-art-label">FINTECH Â· MONEY TRANSFER</div>
                    </div>
                    <div class="project-content">
                        <small>FINTECH Â· MONEY TRANSFER</small><h3>Money Transfer Service</h3>
                        <p>Digital money transfer platform integrated with NPCI and banking APIs for secure transaction processing.</p>
                        <div class="tag-list"><span>ASP.NET Core 6</span><span>Angular 15</span><span>Windows Service</span><span>AWS</span></div>
                        <button class="text-link project-detail" data-project="moneytransfer">
                            View project details
                            <svg>
                                <use href="#i-arrow" />
                            </svg></button>
                    </div>
                </article>
                <article class="project-card">
                    <div class="project-art art-teal">
                        <span>08</span><div class="project-symbol">â—Ž</div>
                        <div class="project-art-label">FINTECH Â· AEPS</div>
                    </div>
                    <div class="project-content">
                        <small>FINTECH Â· AEPS</small><h3>Aadhaar Enabled Payment System (AEPS)</h3>
                        <p>AEPS platform supporting biometric cash withdrawal and balance enquiry transactions.</p>
                        <div class="tag-list"><span>ASP.NET Core 6</span><span>Angular 15</span><span>SQL Server</span><span>AWS</span></div>
                        <button class="text-link project-detail" data-project="aeps">
                            View project details
                            <svg>
                                <use href="#i-arrow" />
                            </svg></button>
                    </div>
                </article>
            </div>
            <p class="disclaimer">Project details are presented at a high level. No confidential client information is displayed.</p>
        </section>

        <section id="achievements" class="section section-alt">
            <div class="section-heading">
                <div class="eyebrow"><span></span>MILESTONES</div>
                <h2>Achievements &amp; <span>Recognition</span></h2>
            </div>
            <div class="achievement-grid">
                <article>
                    <div class="achievement-icon">â˜…</div>
                    <strong>4Ã—</strong><h3>Employee of the Month</h3>
                    <p>Recognized four times</p>
                </article>
                <article>
                    <div class="achievement-icon">ðŸ†</div>
                    <strong>01</strong><h3>Employee of the Year</h3>
                    <p>Professional recognition</p>
                </article>
                <article>
                    <div class="achievement-icon">âœ¦</div>
                    <strong>WIN</strong><h3>HackFest Winner</h3>
                    <p>Internal innovation event</p>
                </article>
                <article>
                    <div class="achievement-icon">â†—</div>
                    <strong>35%</strong><h3>API Response Improvement</h3>
                    <p>Performance improvement</p>
                </article>
            </div>
        </section>

        <section id="contact" class="section">
            <div class="section-heading">
                <div class="eyebrow"><span></span>LET'S CONNECT</div>
                <h2>Contact <span>Me</span></h2>
                <p class="section-subtitle">Have an opportunity or project in mind? Let's talk.</p>
            </div>
            <div class="contact-layout">
                <div class="contact-info">
                    <h3>Let's build something great.</h3>
                    <p>Open to discussing Senior .NET Developer and Senior .NET Full Stack Developer opportunities.</p>
                    <div class="contact-item">
                        <span class="icon-tile">
                            <svg>
                                <use href="#i-mail" />
                            </svg></span><div><small>EMAIL</small><b><a href="mailto:amitkumarJayswal037@gmail.com">amitkumarJayswal037@gmail.com</a></b></div>
                    </div>
                    <div class="contact-item">
                        <span class="icon-tile">
                            <svg>
                                <use href="#i-pin" />
                            </svg></span><div><small>LOCATION</small><b>Vapi, Gujarat, India Â· Open to relocation</b></div>
                    </div>
                    <div class="contact-item">
                        <span class="icon-tile">in</span><div><small>LINKEDIN</small><b><a href="https://www.linkedin.com/in/amit-kumar-jayswal-5a0181235" target="_blank" rel="noopener noreferrer">linkedin.com/in/amit-kumar-jayswal-5a0181235</a></b></div>
                    </div>
                </div>
                <form id="contactForm" class="contact-form">
                    <div class="form-row">
                        <label>Your Name<input id="visitorName" required placeholder="Enter your name"></label><label>Email Address<input id="visitorEmail" type="email" required placeholder="you@example.com"></label>
                    </div>
                    <label>Subject<input id="visitorSubject" required placeholder="What is this regarding?"></label><label>Message<textarea id="visitorMessage" rows="5" required placeholder="Write your message..."></textarea></label>
                    <button class="button" type="submit">
                        Submit Request
                        <svg>
                            <use href="#i-arrow" />
                        </svg></button><p id="formStatus" class="form-status">Your enquiry will be sent securely. Your email address will be included as the Reply-To address.</p>
                </form>
            </div>
        </section>
    </main>
    <footer>
        <a class="brand" href="#home">A<span>K</span></a><p>Designed &amp; built with care by Amit Kumar Jayswal.</p>
        <a class="back-top" href="#home" aria-label="Back to top">â†‘</a><small>Â© <span id="year"></span>Amit Kumar Jayswal. All rights reserved.</small>
    </footer>
    <div class="modal" id="projectModal">
        <div class="modal-backdrop" data-close></div>
        <div class="modal-panel">
            <button class="modal-close" data-close>Ã—</button><div class="eyebrow"><span></span>PROJECT OVERVIEW</div>
            <h2 id="modalTitle"></h2>
            <p id="modalDescription"></p>
            <b>Technology stack</b><p id="modalStack" class="modal-stack"></p>
            <b>Key contributions</b><ul id="modalContributions" class="modal-contributions"></ul>
        </div>
    </div>
    <script src="script.js"></script>
</body>
</html>
