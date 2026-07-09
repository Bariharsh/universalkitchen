<script>
  import { onMount } from 'svelte';
  import gsap from 'gsap';
  import { ScrollTrigger } from 'gsap/dist/ScrollTrigger';
  import { ArrowRight } from '@lucide/svelte';

  let heroSection;
  let bgImage;
  let textWrapper;
  let primaryBtn;
  let secondaryBtn;
  
  onMount(() => {
    // Register ScrollTrigger
    if (typeof window !== 'undefined') {
      gsap.registerPlugin(ScrollTrigger);
      
      // Parallax effect for background
      gsap.to(bgImage, {
        y: '30%',
        ease: 'none',
        scrollTrigger: {
          trigger: heroSection,
          start: 'top top',
          end: 'bottom top',
          scrub: true
        }
      });

      // Text reveal animation
      const splitText = (selector) => {
        const elements = document.querySelectorAll(selector);
        elements.forEach(el => {
          const text = el.innerText;
          el.innerHTML = text.split(' ').map(word => 
            `<span class="inline-block overflow-hidden"><span class="inline-block translate-y-[100%] opacity-0 word-anim">${word}</span></span>`
          ).join(' ');
        });
      };

      splitText('.reveal-text');
      
      const tl = gsap.timeline();
      
      tl.to('.word-anim', {
        y: '0%',
        opacity: 1,
        duration: 1,
        stagger: 0.1,
        ease: 'power4.out',
        delay: 0.2
      })
      .fromTo('.fade-in-up', 
        { y: 30, opacity: 0 },
        { y: 0, opacity: 1, duration: 0.8, stagger: 0.2, ease: 'power3.out' },
        "-=0.5"
      );

      // Button magnetic and spring effects
      const setupButton = (btn) => {
        btn.addEventListener('mousemove', (e) => {
          const rect = btn.getBoundingClientRect();
          const x = e.clientX - rect.left - rect.width / 2;
          const y = e.clientY - rect.top - rect.height / 2;
          
          gsap.to(btn, {
            x: x * 0.2,
            y: y * 0.2,
            duration: 0.3,
            ease: 'power2.out'
          });
        });
        
        btn.addEventListener('mouseleave', () => {
          gsap.to(btn, {
            x: 0,
            y: 0,
            duration: 0.7,
            ease: 'elastic.out(1, 0.3)'
          });
        });

        btn.addEventListener('mousedown', () => {
          gsap.to(btn, { scale: 0.95, duration: 0.1 });
        });
        
        btn.addEventListener('mouseup', () => {
          gsap.to(btn, { scale: 1, duration: 0.5, ease: 'elastic.out(1, 0.3)' });
        });
      };

      if (primaryBtn) setupButton(primaryBtn);
      if (secondaryBtn) setupButton(secondaryBtn);
    }
  });
</script>

<section bind:this={heroSection} class="relative h-screen w-full overflow-hidden bg-wood-light flex items-center justify-center">
  <!-- Parallax Background -->
  <div class="absolute inset-0 z-0 overflow-hidden">
    <div 
      bind:this={bgImage}
      class="absolute inset-[-10%] w-[120%] h-[120%] bg-cover bg-center"
      style="background-image: url('https://images.unsplash.com/photo-1556910103-1c02745a872f?q=80&w=2000&auto=format&fit=crop');"
    ></div>
    <!-- Overlay to ensure text readability -->
    <div class="absolute inset-0 bg-gradient-to-r from-bg-main/95 via-bg-main/80 to-bg-main/40"></div>
  </div>

  <!-- Content -->
  <div class="relative z-10 max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 w-full">
    <div bind:this={textWrapper} class="max-w-3xl">
      <h2 class="text-sm md:text-base font-semibold tracking-wider text-wood-dark uppercase mb-4 fade-in-up">
        Welcome to Universal Kitchen
      </h2>
      
      <h1 class="text-5xl md:text-7xl font-bold font-sans text-text-main leading-tight mb-6">
        <div class="reveal-text">Elegant Kitchens,</div>
        <div class="reveal-text text-wood-dark">Effortless Living</div>
      </h1>
      
      <p class="text-xl md:text-2xl text-text-muted mb-10 max-w-2xl fade-in-up font-light">
        Live Cozy. Cook Modern. Experience premium modular designs crafted for your unique lifestyle.
      </p>
      
      <div class="flex flex-col sm:flex-row gap-4 fade-in-up">
        <button 
          bind:this={primaryBtn}
          class="group relative overflow-hidden bg-wood-dark text-white px-8 py-4 rounded-full font-medium flex items-center justify-center gap-2 shadow-xl shadow-wood-dark/20"
        >
          <span class="relative z-10 flex items-center gap-2">
            Book Free Consultation
            <ArrowRight size={18} class="group-hover:translate-x-1 transition-transform" />
          </span>
          <div class="absolute inset-0 bg-text-main translate-y-[100%] group-hover:translate-y-0 transition-transform duration-500 ease-in-out"></div>
        </button>
        
        <button 
          bind:this={secondaryBtn}
          class="bg-white text-text-main border border-wood-light/50 px-8 py-4 rounded-full font-medium hover:bg-wood-light/30 transition-colors duration-300 shadow-sm flex items-center justify-center"
        >
          Explore Gallery
        </button>
      </div>
    </div>
  </div>
</section>

<style>
  /* Optional component-scoped styles */
</style>
