<script>
  import { onMount, onDestroy } from 'svelte';
  import { gsap } from 'gsap';

  const slides = [
    {
      image: "https://wsrv.nl/?url=images.unsplash.com/photo-1556910103-1c02745a872f&w=1920&q=80",
      subtitle: "01 // Signature Collection",
      title: "Architectural",
      titleItalic: "Kitchens",
      desc: "Mastering the intersection of raw material and refined geometry to craft culinary spaces that transcend utility."
    },
    {
      image: "https://wsrv.nl/?url=images.unsplash.com/photo-1600585154340-be6161a56a0c&w=1920&q=80",
      subtitle: "02 // Modern Minimalism",
      title: "Effortless",
      titleItalic: "Elegance",
      desc: "Clean lines and intelligent storage solutions that transform your home into a serene oasis of productivity."
    },
    {
      image: "https://wsrv.nl/?url=images.unsplash.com/photo-1595526114101-9669dc60db79&w=1920&q=80",
      subtitle: "03 // Custom Storage",
      title: "Bespoke",
      titleItalic: "Wardrobes",
      desc: "Premium wardrobe systems crafted with precision, maximizing space while reflecting your absolute personal style."
    }
  ];

  let currentSlide = 0;
  let intervalId;
  let heroSection;
  let progressLine;

  const SLIDE_DURATION = 8000;

  const animateSlideIn = (index) => {
    if (!heroSection) return;
    
    const titles1 = gsap.utils.toArray('.slide-title-1', heroSection);
    const titles2 = gsap.utils.toArray('.slide-title-2', heroSection);
    const descs = gsap.utils.toArray('.slide-desc', heroSection);

    const tl = gsap.timeline();
    
    // Reset progress bar
    gsap.set(progressLine, { scaleX: 0, transformOrigin: "left center" });
    
    if (titles1[index] && titles2[index] && descs[index]) {
      tl.fromTo(titles1[index], 
        { y: "100%" }, 
        { y: "0%", duration: 1.2, ease: "expo.out" },
        0.2
      )
      .fromTo(titles2[index], 
        { y: "100%" }, 
        { y: "0%", duration: 1.2, ease: "expo.out" },
        0.3
      )
      .fromTo(descs[index],
        { opacity: 0, y: 20 },
        { opacity: 1, y: 0, duration: 1, ease: "power2.out" },
        0.5
      );
    }

    // Animate progress bar for the duration of the slide
    gsap.to(progressLine, {
      scaleX: 1,
      duration: SLIDE_DURATION / 1000,
      ease: "none"
    });
  };

  const animateSlideOut = (index, nextIndex) => {
    if (!heroSection) return;
    
    const titles1 = gsap.utils.toArray('.slide-title-1', heroSection);
    const titles2 = gsap.utils.toArray('.slide-title-2', heroSection);
    const descs = gsap.utils.toArray('.slide-desc', heroSection);

    const tl = gsap.timeline({
      onComplete: () => {
        currentSlide = nextIndex;
        animateSlideIn(nextIndex);
      }
    });

    if (titles1[index] && titles2[index] && descs[index]) {
      tl.to(titles1[index], { y: "-100%", duration: 0.8, ease: "expo.in" }, 0)
        .to(titles2[index], { y: "-100%", duration: 0.8, ease: "expo.in" }, 0.1)
        .to(descs[index], { opacity: 0, y: -20, duration: 0.6, ease: "power2.in" }, 0);
    }
  };

  const nextSlide = () => {
    const nextIndex = (currentSlide + 1) % slides.length;
    animateSlideOut(currentSlide, nextIndex);
  };

  const goToSlide = (index) => {
    if (index === currentSlide) return;
    clearInterval(intervalId);
    animateSlideOut(currentSlide, index);
    startAutoPlay();
  };

  const startAutoPlay = () => {
    intervalId = setInterval(nextSlide, SLIDE_DURATION);
  };

  onMount(() => {
    if (typeof window !== 'undefined') {
      // Set initial states to prevent FOUC before animation starts
      const titles1 = gsap.utils.toArray('.slide-title-1', heroSection);
      const titles2 = gsap.utils.toArray('.slide-title-2', heroSection);
      const descs = gsap.utils.toArray('.slide-desc', heroSection);
      
      gsap.set(titles1, { y: "100%" });
      gsap.set(titles2, { y: "100%" });
      gsap.set(descs, { opacity: 0, y: 20 });

      setTimeout(() => {
        animateSlideIn(0);
        startAutoPlay();
      }, 300);
    }
  });

  onDestroy(() => {
    if (intervalId) clearInterval(intervalId);
  });
</script>

<section bind:this={heroSection} class="relative h-[100svh] w-full overflow-hidden bg-black">
  
  <!-- Immersive Fullscreen Backgrounds -->
  {#each slides as slide, index}
    <div 
      class="absolute inset-0 z-0 transition-opacity duration-1500 ease-in-out {currentSlide === index ? 'opacity-100 z-10' : 'opacity-0 z-0'}"
    >
      <img 
        src={slide.image}
        alt="Showcase"
        class="absolute inset-0 w-full h-full object-cover object-center transition-transform duration-[25000ms] ease-out {currentSlide === index ? 'scale-110' : 'scale-100'}"
      />
      <!-- Dramatic Cinematic Gradient Overlay -->
      <div class="absolute inset-0 bg-gradient-to-t from-black/80 via-black/20 to-transparent"></div>
    </div>
  {/each}

  <!-- Avant-Garde Typography & Content -->
  <div class="absolute inset-0 z-20 flex flex-col justify-end pb-24 md:pb-32 px-6 md:px-16 lg:px-24">
    <div class="max-w-7xl mx-auto w-full flex flex-col md:flex-row justify-between items-end gap-12">
      
      <!-- Left: Massive Titles -->
      <div class="w-full md:w-2/3 relative">
        {#each slides as slide, index}
          <div class="absolute bottom-0 left-0 w-full {currentSlide === index ? 'pointer-events-auto' : 'pointer-events-none invisible'}">
            
            <p class="text-[10px] md:text-xs font-semibold tracking-[0.4em] text-white/60 uppercase mb-6 md:mb-8 font-sans">
              {slide.subtitle}
            </p>
            
            <h1 class="text-6xl sm:text-7xl md:text-8xl lg:text-[7rem] xl:text-[9rem] font-serif text-white leading-[0.9] tracking-tight">
              <div class="overflow-hidden pb-2">
                <div class="slide-title-1" style="transform: translateY(100%);">{slide.title}</div>
              </div>
              <div class="overflow-hidden pb-4">
                <div class="slide-title-2 text-white/80 italic font-light ml-0 md:ml-12 lg:ml-24" style="transform: translateY(100%);">{slide.titleItalic}</div>
              </div>
            </h1>

          </div>
        {/each}
        
        <!-- Invisible spacer to maintain height -->
        <div class="invisible pointer-events-none">
          <p class="text-[10px] uppercase mb-8">Spacer</p>
          <h1 class="text-6xl sm:text-7xl md:text-8xl lg:text-[7rem] xl:text-[9rem] leading-[0.9]">
            <div class="pb-2">Architectural</div>
            <div class="pb-4 ml-24">Kitchens</div>
          </h1>
        </div>
      </div>

      <!-- Right: Description & CTA -->
      <div class="w-full md:w-1/3 flex flex-col justify-end gap-12 pb-4 relative z-30">
        <div class="relative w-full max-w-sm">
          {#each slides as slide, index}
            <div class="absolute top-0 left-0 w-full {currentSlide === index ? 'pointer-events-auto' : 'pointer-events-none invisible'}">
              <p class="slide-desc text-sm md:text-base text-white/70 font-light leading-relaxed opacity-0">
                {slide.desc}
              </p>
            </div>
          {/each}
          
          <!-- Invisible spacer for description -->
          <div class="invisible pointer-events-none text-sm md:text-base leading-relaxed">
            Mastering the intersection of raw material and refined geometry to craft culinary spaces that transcend utility.
            <br/><br/>
          </div>
        </div>

        <!-- Ultra-Minimalist CTA -->
        <div class="flex items-center gap-6 group cursor-pointer w-max pointer-events-auto">
          <span class="text-[10px] tracking-[0.3em] text-white uppercase group-hover:text-white/70 transition-colors">Experience Portfolio</span>
          <div class="w-12 h-[1px] bg-white group-hover:w-20 transition-all duration-500 ease-out relative">
            <div class="absolute right-0 top-1/2 -translate-y-1/2 w-2 h-2 border-t border-r border-white rotate-45 transform translate-x-1/2"></div>
          </div>
        </div>
      </div>

    </div>
  </div>

  <!-- Minimalist Animated Progress Bar -->
  <div class="absolute bottom-0 left-0 w-full h-[2px] bg-white/10 z-30">
    <div bind:this={progressLine} class="h-full bg-white w-full scale-x-0 origin-left"></div>
  </div>

  <!-- Numbered Navigation -->
  <div class="absolute top-32 right-6 md:right-16 lg:right-24 z-30 flex flex-col gap-4">
    {#each slides as _, index}
      <button 
        class="text-xs font-sans tracking-widest transition-all duration-500 {currentSlide === index ? 'text-white scale-110' : 'text-white/30 hover:text-white/60 scale-100'}"
        on:click={() => goToSlide(index)}
        aria-label="Go to slide {index + 1}"
      >
        0{index + 1}
      </button>
    {/each}
  </div>

</section>
