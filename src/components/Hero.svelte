<script>
  import { onMount, onDestroy } from 'svelte';
  import { gsap } from 'gsap';
  import { ScrollTrigger } from 'gsap/ScrollTrigger';

  const slides = [
    {
      image: "https://images.unsplash.com/photo-1556910103-1c02745a872f?w=1920&q=80",
      subtitle: "Universal Kitchen Signature",
      title1: "The Art of",
      title2: "Culinary Spaces",
      desc: "Bespoke. Beautiful. Universal. We design and craft architectural kitchens and wardrobes that elevate your everyday living."
    },
    {
      image: "https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=1920&q=80",
      subtitle: "Modern Minimalism",
      title1: "Effortless",
      title2: "Elegance",
      desc: "Clean lines and intelligent storage solutions that transform your kitchen into a serene oasis of productivity."
    },
    {
      image: "https://images.unsplash.com/photo-1595526114101-9669dc60db79?w=1920&q=80",
      subtitle: "Architectural Wardrobes",
      title1: "Redefine",
      title2: "Your Space",
      desc: "Premium wardrobe systems crafted with precision, maximizing space while reflecting your personal style."
    }
  ];

  let currentSlide = 0;
  let heroSection;
  let intervalId;
  let textWrapper;

  const nextSlide = () => {
    gsap.to(textWrapper, {
      opacity: 0,
      x: -20,
      duration: 0.5,
      ease: "power2.inOut",
      onComplete: () => {
        currentSlide = (currentSlide + 1) % slides.length;
        gsap.fromTo(textWrapper, 
          { opacity: 0, x: -20 }, 
          { opacity: 1, x: 0, duration: 0.8, ease: "power2.out", delay: 0.1 }
        );
      }
    });
  };

  const startAutoPlay = () => {
    intervalId = setInterval(nextSlide, 7000); // 7 seconds for a calmer, more luxurious pace
  };

  onMount(() => {
    if (typeof window !== 'undefined') {
      gsap.registerPlugin(ScrollTrigger);
      
      gsap.fromTo(textWrapper,
        { opacity: 0, x: -40 },
        { opacity: 1, x: 0, duration: 1.2, ease: "power3.out", delay: 0.8 } // Delayed to wait for preloader
      );

      startAutoPlay();
    }
  });

  onDestroy(() => {
    if (intervalId) clearInterval(intervalId);
  });
</script>

<section bind:this={heroSection} class="relative h-[100svh] w-full flex flex-col-reverse lg:flex-row bg-[#FDFBF7] overflow-hidden">
  
  <!-- Left Content Area (Editorial Style) -->
  <div class="w-full lg:w-[45%] h-[50vh] lg:h-full flex flex-col justify-center px-8 sm:px-16 lg:px-24 relative z-20 bg-[#FDFBF7]">
    <!-- Decorative architectural line -->
    <div class="hidden lg:block absolute left-12 top-1/4 w-[1px] h-32 bg-wood-dark/20"></div>
    
    <div bind:this={textWrapper} class="relative">
      <h2 class="text-[10px] md:text-xs font-semibold tracking-[0.3em] text-wood-medium uppercase mb-6 md:mb-8 font-sans flex items-center gap-4">
        <span class="w-12 h-[1px] bg-wood-medium/50 hidden sm:block"></span>
        {slides[currentSlide].subtitle}
      </h2>
      
      <h1 class="text-5xl sm:text-6xl md:text-7xl xl:text-[5.5rem] font-serif text-text-main leading-[1.05] mb-6 md:mb-8 tracking-tight">
        <span class="block">{slides[currentSlide].title1}</span>
        <span class="block text-wood-dark italic font-light">{slides[currentSlide].title2}</span>
      </h1>
      
      <p class="text-base sm:text-lg text-text-muted mb-10 max-w-md font-light leading-relaxed">
        {slides[currentSlide].desc}
      </p>
      
      <div class="flex items-center gap-8">
        <button class="group relative overflow-hidden bg-text-main text-white px-8 py-4 font-medium flex items-center justify-center transition-all hover:bg-wood-dark">
          <span class="relative z-10 tracking-[0.1em] text-xs uppercase flex items-center gap-3">
            Discover More
            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="group-hover:translate-x-1 transition-transform"><path d="M5 12h14"/><path d="m12 5 7 7-7 7"/></svg>
          </span>
        </button>
        
        <!-- Elegant Slide Counter -->
        <div class="hidden sm:flex items-center gap-4 font-serif text-xl text-wood-dark">
          <span class="w-6 text-right">0{currentSlide + 1}</span>
          <span class="w-16 h-[1px] bg-wood-dark/30"></span>
          <span class="text-text-muted text-base">0{slides.length}</span>
        </div>
      </div>
    </div>
  </div>

  <!-- Right Image Area (Immersive) -->
  <div class="w-full lg:w-[55%] h-[50vh] lg:h-full relative overflow-hidden bg-wood-light/20">
    {#each slides as slide, index}
      <div class="absolute inset-0 z-0 transition-opacity duration-1000 ease-in-out {currentSlide === index ? 'opacity-100 z-10' : 'opacity-0 z-0'}">
        <img 
          src={slide.image}
          alt="Showcase"
          class="absolute inset-0 w-full h-full object-cover object-center transition-transform duration-[20000ms] ease-out {currentSlide === index ? 'scale-110' : 'scale-100'}"
        />
        <!-- Very subtle inner vignette for architectural depth -->
        <div class="absolute inset-0 shadow-[inset_0_0_100px_rgba(0,0,0,0.1)] pointer-events-none"></div>
      </div>
    {/each}
  </div>
</section>
