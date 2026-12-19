(() => {
 const page=document.querySelector('.home-page');if(!page)return;
 const header=page.querySelector('.login-header'),links=[...page.querySelectorAll('[data-public-section]')];
 const sections=links.map(a=>document.getElementById(a.dataset.publicSection)).filter(Boolean);let scheduled=false;
 const offset=()=>Math.ceil(header.getBoundingClientRect().height)+12;
 function update(){scheduled=false;const y=offset();let active=sections[0];for(const section of sections)if(section.getBoundingClientRect().top<=y+8)active=section;
 if(window.scrollY>0&&window.scrollY+window.innerHeight>=document.documentElement.scrollHeight-3)active=sections.at(-1);
 links.forEach(a=>{if(a.dataset.publicSection===active.id)a.setAttribute('aria-current','location');else a.removeAttribute('aria-current');});}
 function schedule(){if(!scheduled){scheduled=true;requestAnimationFrame(update);}}
 function measure(){page.style.setProperty('--public-nav-offset',offset()+'px');schedule();}
 new ResizeObserver(measure).observe(header);
 const observer=new IntersectionObserver(schedule,{threshold:[0,.1,.5,1]});sections.forEach(s=>observer.observe(s));
 window.addEventListener('scroll',schedule,{passive:true});window.addEventListener('resize',measure);
 function goHash(){const id=decodeURIComponent(location.hash.slice(1)||'beranda');const section=sections.find(s=>s.id===id);if(section){section.scrollIntoView({block:'start',behavior:'instant'});}schedule();}
 links.forEach(a=>a.addEventListener('click',e=>{e.preventDefault();const id=a.dataset.publicSection;history.pushState(null,'','#'+id);const nav=document.getElementById('public-navigation');if(nav.classList.contains('show')){nav.addEventListener('hidden.bs.collapse',goHash,{once:true});bootstrap.Collapse.getOrCreateInstance(nav,{toggle:false}).hide();}else goHash();}));
 window.addEventListener('hashchange',goHash);window.addEventListener('popstate',goHash);window.addEventListener('load',()=>{measure();if(location.hash)goHash();});measure();schedule();
})();
