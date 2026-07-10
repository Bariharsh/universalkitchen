<script>
  import { onMount, onDestroy } from 'svelte';
  import { gsap } from 'gsap';
  import { ScrollTrigger } from 'gsap/ScrollTrigger';
  import { ArrowRight } from '@lucide/svelte';

  const slides = [
    {
      image: "https://images.unsplash.com/photo-1556910103-1c02745a872f?auto=format&fit=crop&w=1920&q=80",
      subtitle: "Universal Kitchen Signature",
      title1: "The Art of",
      title2: "Culinary Spaces",
      desc: "Bespoke. Beautiful. Universal. We design and craft architectural kitchens and wardrobes that elevate your everyday living."
    },
    {
      image: "https://images.unsplash.com/photo-1556909212-d5b604d0c90d?auto=format&fit=crop&w=1920&q=80",
      subtitle: "Modern Minimalism",
      title1: "Effortless",
      title2: "Elegance",
      desc: "Clean lines and intelligent storage solutions that transform your kitchen into a serene oasis of productivity."
    },
    {
      image: "https://images.unsplash.com/photo-1600566752355-35792bedcfea?auto=format&fit=crop&w=1920&q=80",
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
    // Animate text out
    gsap.to(textWrapper, {
      opacity: 0,
      y: 20,
      duration: 0.5,
      onComplete: () => {
        currentSlide = (currentSlide + 1) % slides.length;
        // Animate text in
        gsap.fromTo(textWrapper, 
          { opacity: 0, y: 20 }, 
          { opacity: 1, y: 0, duration: 0.8, ease: "power2.out", delay: 0.1 }
        );
      }
    });
  };

  const goToSlide = (index) => {
    if (index === currentSlide) return;
    clearInterval(intervalId);
    
    gsap.to(textWrapper, {
      opacity: 0,
      y: 20,
      duration: 0.5,
      onComplete: () => {
        currentSlide = index;
        gsap.fromTo(textWrapper, 
          { opacity: 0, y: 20 }, 
          { opacity: 1, y: 0, duration: 0.8, ease: "power2.out", delay: 0.1 }
        );
      }
    });
    
    startAutoPlay();
  };

  const startAutoPlay = () => {
    intervalId = setInterval(nextSlide, 6000); // Change slide every 6 seconds
  };

  onMount(() => {
    if (typeof window !== 'undefined') {
      gsap.registerPlugin(ScrollTrigger);
      
      // Initial text reveal
      gsap.fromTo(textWrapper,
        { opacity: 0, y: 40 },
        { opacity: 1, y: 0, duration: 1.2, ease: "power3.out", delay: 0.5 }
      );

      startAutoPlay();
    }
  });

  onDestroy(() => {
    if (intervalId) clearInterval(intervalId);
  });
</script>

<section bind:this={heroSection} class="relative h-screen w-full overflow-hidden bg-text-main flex items-center justify-center">
  
  <!-- Background Images (Crossfade & Scale) -->
  {#each slides as slide, index}
    <div 
      class="absolute inset-0 z-0 transition-opacity duration-1000 ease-in-out {currentSlide === index ? 'opacity-100 z-10' : 'opacity-0 z-0'}"
    >
      <img 
        src={slide.image}
        alt="Background slide"
        class="absolute inset-0 w-full h-full object-cover object-center transition-transform duration-[10000ms] ease-linear {currentSlide === index ? 'scale-110' : 'scale-100'}"
      />
      <!-- Dark overlay to ensure text is always highly visible -->
      <div class="absolute inset-0 bg-black/60"></div>
    </div>
  {/each}

  <!-- Content -->
  <div class="relative z-20 max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 w-full mt-16 md:mt-0">
    <div bind:this={textWrapper} class="max-w-3xl">
      <h2 class="text-xs md:text-sm font-semibold tracking-[0.2em] text-wood-medium uppercase mb-6 font-sans">
        {slides[currentSlide].subtitle}
      </h2>
      
      <h1 class="text-6xl md:text-8xl font-serif text-white leading-[1.1] mb-6">
        <div>{slides[currentSlide].title1}</div>
        <div class="text-wood-medium italic">{slides[currentSlide].title2}</div>
      </h1>
      
      <p class="text-lg md:text-xl text-gray-200 mb-12 max-w-xl font-light leading-relaxed">
        {slides[currentSlide].desc}
      </p>
      
      <div class="flex flex-col sm:flex-row gap-5">
        <button class="group relative overflow-hidden bg-wood-medium text-text-main px-8 py-4 rounded-full font-semibold flex items-center justify-center gap-3 shadow-xl transition-shadow hover:shadow-2xl">
          <span class="relative z-10 flex items-center gap-2 tracking-wide text-sm uppercase">
            Schedule a Consultation
            <ArrowRight size={16} class="group-hover:translate-x-1 transition-transform" />
          </span>
          <div class="absolute inset-0 bg-white translate-y-[100%] group-hover:translate-y-0 transition-transform duration-500 ease-in-out"></div>
        </button>
        
        <button class="bg-transparent text-white border border-white/30 px-8 py-4 rounded-full font-medium hover:border-white hover:bg-white/10 transition-colors duration-300 flex items-center justify-center tracking-wide text-sm uppercase">
          View Portfolio
        </button>
      </div>
    </div>
  </div>

  <!-- Pagination Dots -->
  <div class="absolute bottom-12 left-0 right-0 z-30 flex justify-center gap-4">
    {#each slides as _, index}
      <button 
        class="w-16 h-1 rounded-full transition-all duration-500 {currentSlide === index ? 'bg-wood-medium' : 'bg-white/30 hover:bg-white/50'}"
        on:click={() => goToSlide(index)}
        aria-label="Go to slide {index + 1}"
      ></button>
    {/each}
  </div>
</section>

<style>
  /* Ensure the text is readable above the background */
  h1, h2, p {
    text-shadow: 0 4px 20px rgba(0, 0, 0, 0.4);
  }
</style>
