<script>
  import { onMount } from 'svelte';
  import gsap from 'gsap';
  import { ScrollTrigger } from 'gsap/dist/ScrollTrigger';
  import { ArrowRight } from '@lucide/svelte';

  const services = [
    {
      title: "Custom Kitchens",
      description: "Where culinary artistry meets architectural precision. We craft bespoke L-shape, U-shape, and linear kitchens tailored to the exact rhythm of your home and lifestyle.",
      image: "https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=800&q=80",
      link: "#custom-kitchens"
    },
    {
      title: "Architectural Wardrobes",
      description: "Redefine your personal space. Our premium wardrobes blend intelligent interior configuration with flawless exterior finishes, creating a sanctuary for your wardrobe.",
      image: "https://images.unsplash.com/photo-1595526114101-9669dc60db79?auto=format&fit=crop&w=800&q=80",
      link: "#architectural-wardrobes"
    }
  ];

  let sectionElement;
  
  onMount(() => {
    if (typeof window !== 'undefined') {
      gsap.registerPlugin(ScrollTrigger);
      
      const cards = sectionElement.querySelectorAll('.service-card');
      
      gsap.fromTo(cards, 
        { y: 100, opacity: 0 },
        {
          y: 0,
          opacity: 1,
          duration: 1,
          stagger: 0.2,
          ease: 'power3.out',
          scrollTrigger: {
            trigger: sectionElement,
            start: 'top 80%',
          }
        }
      );
    }
  });
</script>

<section bind:this={sectionElement} class="py-24 md:py-32 bg-wood-light/20" id="services">
  <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
    
    <!-- Section Header -->
    <div class="text-center max-w-3xl mx-auto mb-20">
      <h2 class="text-wood-dark font-semibold tracking-[0.15em] uppercase mb-4 text-xs">Masterpieces of Form and Function</h2>
      <h3 class="text-5xl md:text-6xl font-serif text-text-main leading-tight">Elevating Every Dimension.</h3>
    </div>

    <!-- Cards -->
    <div class="grid grid-cols-1 md:grid-cols-2 gap-8 md:gap-12">
      {#each services as service}
        <div class="service-card group relative bg-white rounded-3xl overflow-hidden shadow-lg shadow-wood-dark/5 hover:shadow-2xl hover:shadow-wood-dark/10 transition-shadow duration-500 flex flex-col h-full border border-wood-light/50">
          
          <!-- Image Container -->
          <div class="relative h-72 md:h-96 w-full overflow-hidden">
            <img 
              src={service.image} 
              alt={service.title} 
              class="w-full h-full object-cover transition-transform duration-700 ease-out group-hover:scale-105"
            />
            <!-- Gradient Overlay -->
            <div class="absolute inset-0 bg-gradient-to-t from-text-main/80 via-transparent to-transparent opacity-60"></div>
          </div>

          <!-- Content -->
          <div class="p-8 md:p-10 flex flex-col flex-grow relative bg-white">
            <h4 class="text-2xl font-bold text-text-main mb-4">{service.title}</h4>
            <p class="text-text-muted mb-8 font-light leading-relaxed flex-grow">{service.description}</p>
            
            <a href={service.link} class="inline-flex items-center text-wood-dark font-semibold hover:text-text-main transition-colors duration-300 w-max group/link">
              Explore {service.title.split(' ')[1]}
              <ArrowRight size={18} class="ml-2 transform group-hover/link:translate-x-1 transition-transform" />
            </a>
          </div>
        </div>
      {/each}
    </div>

  </div>
</section>
