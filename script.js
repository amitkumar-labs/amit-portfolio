const nav=document.getElementById('nav'),menuToggle=document.getElementById('menuToggle'),links=[...document.querySelectorAll('#nav a')],sections=[...document.querySelectorAll('main section[id]')];
menuToggle.addEventListener('click',()=>nav.classList.toggle('open'));
links.forEach(link=>link.addEventListener('click',()=>nav.classList.remove('open')));
const observer=new IntersectionObserver(entries=>entries.forEach(entry=>{if(entry.isIntersecting)links.forEach(link=>link.classList.toggle('active',link.hash==='#'+entry.target.id));}),{rootMargin:'-25% 0px -60% 0px'});sections.forEach(section=>observer.observe(section));
addEventListener('scroll',()=>{const max=document.documentElement.scrollHeight-innerHeight;document.getElementById('progress').style.width=(max?scrollY/max*100:0)+'%';},{passive:true});
document.getElementById('themeToggle').addEventListener('click',()=>{document.body.classList.toggle('light');localStorage.setItem('ak-theme',document.body.classList.contains('light')?'light':'dark');});
if(localStorage.getItem('ak-theme')==='light')document.body.classList.add('light');
document.getElementById('year').textContent=new Date().getFullYear();
const projects={
ecommerce:{title:'E-Commerce & Order Management System',description:'Developed a web-based E-Commerce application that allows customers to browse products, manage shopping carts, place orders, and track order status. The system also provides an admin panel to manage products, inventory, customers, and orders.',stack:'C#, ASP.NET Core Web API, Angular, SQL Server, Entity Framework Core, JWT Authentication, AWS',contributions:['Developed RESTful APIs using ASP.NET Core Web API.','Designed responsive and user-friendly interfaces using Angular.','Implemented product catalog, shopping cart, and order management.','Integrated JWT-based authentication and role-based authorization.','Developed SQL Server database operations using Entity Framework Core.','Integrated payment gateway APIs for online payment processing.','Implemented order tracking and inventory management functionalities.','Supported application deployment and maintenance on AWS.']},
utility:{title:'Utility Billing System',description:'Developed a web-based Utility Billing System to manage customer information, utility consumption, bill generation, payment tracking, and billing records. The system helps automate billing operations and improve payment management.',stack:'C#, ASP.NET Core Web API, Angular, SQL Server, Entity Framework Core, Azure',contributions:['Developed RESTful APIs using ASP.NET Core Web API.','Designed responsive UI components using Angular.','Implemented customer management and billing functionalities.','Integrated SQL Server for data storage and management.','Implemented bill generation, payment tracking, and billing history.','Supported application deployment and maintenance on Azure.']},
health:{title:'Health Insurance Service',description:'Developed a group health insurance platform with secure Microservices-based REST APIs for third-party integrations and a responsive web portal for insurance operations.',stack:'C#, ASP.NET 4.8, ASP.NET Core 6, Web API, REST APIs, Angular 19, TypeScript, SQL Server, AWS, Microservices',contributions:['Developed scalable full-stack modules using ASP.NET Core, Web API, Angular, and TypeScript.','Built secure Microservices and REST APIs with Authentication & Authorization for third-party integrations.','Optimized SQL queries and stored procedures to improve database and application performance.','Participated in deployment, production support, troubleshooting, and application maintenance.']},
sunlife:{title:'Sun Life Insurance Service',description:'Developed a life insurance management system supporting policy purchase, policy management, and claim processing.',stack:'C#, ASP.NET 4.8, ASP.NET Core 6, Web API, REST APIs, Angular 17, TypeScript, SQL Server, AWS',contributions:['Developed end-to-end full-stack application modules using ASP.NET Core, Web API, Angular, and SQL Server.','Improved API performance by 35% through SQL query optimization and database indexing.','Prepared Design Documents (DDD), technical documentation, and test scenarios.','Supported deployment, debugging, issue resolution, production support, and application maintenance.']},
pan:{title:'PAN Card Service',description:'Developed a PAN card registration and update system integrated with UTIITS APIs for PAN-related services.',stack:'C#, ASP.NET 4.8, Web API, REST APIs, SQL Server, HTML5, CSS3, AWS',contributions:['Developed backend services and REST APIs and integrated third-party UTIITS APIs.','Optimized SQL queries, stored procedures, and database operations to improve application performance.','Improved API response time by 35% through backend and database optimization.','Performed testing, debugging, troubleshooting, deployment, and production support.']},
microatm:{title:'Micro ATM Service',description:'Developed a Micro ATM platform supporting cash withdrawal, balance enquiry, and automated KYC processing through NPCI and banking APIs.',stack:'C#, ASP.NET 4.8, ASP.NET Core 6, Web API, REST APIs, SQL Server, AWS',contributions:['Developed secure transaction processing modules and REST APIs using .NET.','Created a Windows Service for automated KYC document synchronization and background processing.','Optimized LINQ and SQL queries to improve application and database performance.','Supported deployment, troubleshooting, production support, and application maintenance.']},
moneytransfer:{title:'Money Transfer Service',description:'Developed a digital money transfer platform integrated with NPCI and banking APIs for secure transaction processing.',stack:'C#, ASP.NET 4.8, ASP.NET Core 6, Web API, REST APIs, Angular 15, TypeScript, SQL Server, AWS',contributions:['Developed secure RESTful Web APIs and Angular-based user interfaces for transaction processing.','Implemented transaction tracking, retry mechanisms, and transaction status management.','Created a Windows Service for automated processing and pending transaction updates.','Optimized backend operations and supported production stability, troubleshooting, and application maintenance.']},
aeps:{title:'Aadhaar Enabled Payment System (AEPS)',description:'Developed an Aadhaar Enabled Payment System (AEPS) supporting biometric cash withdrawal and balance enquiry transactions.',stack:'C#, ASP.NET 4.8, ASP.NET Core 6, Web API, REST APIs, Angular 15, TypeScript, SQL Server, AWS',contributions:['Developed secure biometric transaction processing modules and Web APIs using .NET.','Optimized SQL and LINQ queries to improve application and database performance.','Prepared technical documentation and test scenarios to support development and testing activities.','Performed debugging, troubleshooting, deployment, production support, and application maintenance.']}
};
const modal=document.getElementById('projectModal');document.querySelectorAll('.project-detail').forEach(button=>button.addEventListener('click',()=>{const item=projects[button.dataset.project];document.getElementById('modalTitle').textContent=item.title;document.getElementById('modalDescription').textContent=item.description;document.getElementById('modalStack').textContent=item.stack;const list=document.getElementById('modalContributions');list.replaceChildren(...item.contributions.map(value=>{const li=document.createElement('li');li.textContent=value;return li;}));modal.classList.add('open');}));document.querySelectorAll('[data-close]').forEach(button=>button.addEventListener('click',()=>modal.classList.remove('open')));document.addEventListener('keydown',event=>{if(event.key==='Escape')modal.classList.remove('open');});

// Contact form: calls the ASP.NET Framework Web Forms PageMethod.
const contactForm = document.getElementById('contactForm');
contactForm.addEventListener('submit', async (event) => {
  event.preventDefault();
  const status = document.getElementById('formStatus');
  const button = contactForm.querySelector('button[type="submit"]');
  const payload = {
    name: document.getElementById('visitorName').value.trim(),
    email: document.getElementById('visitorEmail').value.trim(),
    subject: document.getElementById('visitorSubject').value.trim(),
    message: document.getElementById('visitorMessage').value.trim()
  };
  if (!payload.name || !payload.email || !payload.subject || !payload.message) {
    status.textContent = 'Please complete all fields.'; return;
  }
  const emailInput = document.getElementById('visitorEmail');
  if (!emailInput.checkValidity() || !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(payload.email)) {
    status.textContent = 'Please enter a valid email address.'; emailInput.focus(); return;
  }
  button.disabled = true;
  button.innerHTML = 'Sending Request…';
  status.textContent = 'Sending your enquiry securely…';
  try {
    const response = await fetch('Default.aspx/SubmitContact', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json; charset=utf-8' },
      body: JSON.stringify(payload)
    });
    const result = await response.json().catch(() => ({}));
    if (!response.ok) {
      const serverMessage = result && result.Message;
      throw new Error(serverMessage || 'We could not send your request. Please try again later.');
    }
    const data = result.d || result;
    if (!data.success) throw new Error(data.message || 'Unable to send your request.');
    status.textContent = data.message || 'Thank you! Your request has been sent successfully.';
    contactForm.reset();
  } catch (error) {
    status.textContent = error.message || 'Unable to send your request. Please try again later.';
  } finally {
    button.disabled = false;
    button.innerHTML = 'Submit Request <svg><use href="#i-arrow"/></svg>';
  }
});
