// FAQ Toggle Functionality
document.addEventListener('DOMContentLoaded', function() {
    const faqItems = document.querySelectorAll('.faq-item');
    
    faqItems.forEach(item => {
        const question = item.querySelector('.faq-question');
        
        question.addEventListener('click', () => {
            const isActive = item.classList.contains('active');
            
            // Close all FAQ items
            faqItems.forEach(faqItem => {
                faqItem.classList.remove('active');
            });
            
            // Open clicked item if it wasn't active
            if (!isActive) {
                item.classList.add('active');
            }
        });
    });
});

// Smooth scroll for navigation links
document.querySelectorAll('a[href^="#"]').forEach(anchor => {
    anchor.addEventListener('click', function (e) {
        e.preventDefault();
        const target = document.querySelector(this.getAttribute('href'));
        if (target) {
            const offsetTop = target.offsetTop - 80; // Account for fixed navbar
            window.scrollTo({
                top: offsetTop,
                behavior: 'smooth'
            });
        }
    });
});

// Navbar scroll effect
let lastScroll = 0;
const navbar = document.querySelector('.navbar');

window.addEventListener('scroll', () => {
    const currentScroll = window.pageYOffset;
    
    if (currentScroll > 100) {
        navbar.style.background = 'rgba(26, 26, 26, 0.98)';
        navbar.style.boxShadow = '0 2px 20px rgba(0, 0, 0, 0.3)';
    } else {
        navbar.style.background = 'rgba(26, 26, 26, 0.95)';
        navbar.style.boxShadow = '0 2px 10px rgba(0, 0, 0, 0.1)';
    }
    
    lastScroll = currentScroll;
});

// Intersection Observer for fade-in animations
const observerOptions = {
    threshold: 0.1,
    rootMargin: '0px 0px -50px 0px'
};

const observer = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
        if (entry.isIntersecting) {
            entry.target.style.opacity = '1';
            entry.target.style.transform = 'translateY(0)';
        }
    });
}, observerOptions);

// Observe elements for animation
document.querySelectorAll('.feature-card, .faq-item, .term-item, .gallery-item').forEach(el => {
    el.style.opacity = '0';
    el.style.transform = 'translateY(30px)';
    el.style.transition = 'opacity 0.6s ease, transform 0.6s ease';
    observer.observe(el);
});

// 백링크 동적 생성 - gnhp1부터 gnhp1000까지 모든 사이트 링크
document.addEventListener('DOMContentLoaded', function() {
    const backlinksContainer = document.getElementById('backlinksContainer');
    if (!backlinksContainer) return;
    
    // gnhp1부터 gnhp1000까지 모든 링크 생성
    for (let i = 1; i <= 1000; i++) {
        const link = document.createElement('a');
        link.href = `https://gnhp${i}.netlify.app/`;
        link.textContent = `강남하이퍼블릭 ${i}`;
        link.title = `강남 하이퍼블릭 ${i} - 강남역 하이퍼블릭 | 서울 하이퍼블릭 | 강남 룸싸롱 | 강남 룸빵 | 강남 터치룸`;
        link.target = '_blank'; // 새 탭에서 열기
        link.rel = 'nofollow noopener noreferrer'; // SEO 및 보안
        link.className = 'backlink-item';
        
        // 클릭 이벤트 확인 (디버깅용)
        link.addEventListener('click', function(e) {
            // 링크가 정상적으로 작동하는지 확인
            console.log(`링크 클릭: ${this.href}`);
        });
        
        backlinksContainer.appendChild(link);
    }
});


