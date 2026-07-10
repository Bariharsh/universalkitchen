<script>
  import { onMount } from 'svelte';
  import gsap from 'gsap';
  import { ScrollTrigger } from 'gsap/dist/ScrollTrigger';
  import { Search } from '@lucide/svelte';

  const galleryItems = [
    {
      title: "L-Shape Modular Kitchen",
      image: "https://images.unsplash.com/photo-1556912172-45b7abe8b7e1?auto=format&fit=crop&w=800&q=80",
      span: "col-span-1 md:col-span-2 row-span-2"
    },
    {
      title: "U-Shape Modular Kitchen",
      image: "https://images.unsplash.com/photo-1600566753086-00f18efc2291?auto=format&fit=crop&w=800&q=80",
      span: "col-span-1"
    },
    {
      title: "I-Shape / Straight Kitchen",
      image: "https://images.unsplash.com/photo-1600607686527-6fb886090705?auto=format&fit=crop&w=800&q=80",
      span: "col-span-1"
    }
  ];

  let gallerySection;

  onMount(() => {
    if (typeof window !== 'undefined') {
      gsap.registerPlugin(ScrollTrigger);

      const items = gallerySection.querySelectorAll('.gallery-item');

      gsap.fromTo(items,
        { opacity: 0, scale: 0.95, y: 50 },
        {
          opacity: 1,
          scale: 1,
          y: 0,
          duration: 0.8,
          stagger: 0.15,
          ease: 'power3.out',
          scrollTrigger: {
            trigger: gallerySection,
            start: 'top 75%',
          }
        }
      );

      // Handle hover animations with GSAP (optional, CSS handles this cleanly but JS adds fine control)
      // I'll stick to CSS for the simple hover scale and overlay fade as it's highly performant, 
      // but I'll add GSAP magnetic cursor effect to the 'View Project' badge if needed.
    }
  });
</script>

<section bind:this={gallerySection} class="py-24 md:py-32 bg-white" id="gallery">
  <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
    
    <div class="flex flex-col md:flex-row justify-between items-end mb-16">
      <div class="max-w-2xl">
        <h2 class="text-wood-dark font-semibold tracking-[0.15em] uppercase mb-4 text-xs">Our Portfolio</h2>
        <h3 class="text-5xl md:text-6xl font-serif font-bold text-text-main leading-tight">Symphony of Spaces</h3>
      </div>
      <a href="#portfolio" class="mt-8 md:mt-0 text-wood-dark font-medium hover:text-text-main transition-colors border-b border-wood-dark hover:border-text-main pb-1 uppercase text-xs tracking-wider">
        View Full Gallery
      </a>
    </div>

    <div class="grid grid-cols-1 md:grid-cols-3 gap-6 h-auto md:h-[600px]">
      {#each galleryItems as item}
        <div class="gallery-item relative overflow-hidden rounded-2xl group cursor-pointer h-72 md:h-full {item.span}">
          <!-- Background Image -->
          <img 
            src={item.image} 
            alt={item.title} 
            class="w-full h-full object-cover transition-transform duration-1000 ease-out group-hover:scale-110"
          />
          
          <!-- Dark Overlay -->
          <div class="absolute inset-0 bg-text-main/0 group-hover:bg-text-main/50 transition-colors duration-500 ease-in-out"></div>
          
          <!-- Hover Content -->
          <div class="absolute inset-0 flex flex-col justify-center items-center opacity-0 group-hover:opacity-100 transition-opacity duration-500 ease-in-out">
            <div class="bg-white/20 backdrop-blur-md border border-white/30 text-white rounded-full p-4 mb-4 transform translate-y-4 group-hover:translate-y-0 transition-all duration-500 delay-100">
              <Search size={24} />
            </div>
            <h4 class="text-white text-xl font-medium tracking-wide transform translate-y-4 group-hover:translate-y-0 transition-all duration-500 delay-150">
              View Project
            </h4>
            <p class="text-white/80 mt-2 font-light transform translate-y-4 group-hover:translate-y-0 transition-all duration-500 delay-200">
              {item.title}
            </p>
          </div>
        </div>
      {/each}
    </div>

  </div>
</section>
