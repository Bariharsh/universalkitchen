<script>
  import { Menu, X, ChevronDown } from '@lucide/svelte';
  import { onMount } from 'svelte';
  import gsap from 'gsap';

  let isOpen = false;
  let isScrolled = false;
  let servicesOpen = false;
  let navElement;

  function toggleMenu() {
    isOpen = !isOpen;
  }

  function toggleServices() {
    servicesOpen = !servicesOpen;
  }

  onMount(() => {
    const handleScroll = () => {
      isScrolled = window.scrollY > 50;
    };
    
    window.addEventListener('scroll', handleScroll);
    
    // Magnetic effect on nav links
    const links = document.querySelectorAll('.nav-link');
    links.forEach(link => {
      link.addEventListener('mousemove', (e) => {
        const position = link.getBoundingClientRect();
        const x = e.clientX - position.left - position.width / 2;
        const y = e.clientY - position.top - position.height / 2;
        
        gsap.to(link, {
          x: x * 0.3,
          y: y * 0.3,
          duration: 0.3,
          ease: 'power2.out'
        });
      });
      
      link.addEventListener('mouseleave', () => {
        gsap.to(link, {
          x: 0,
          y: 0,
          duration: 0.7,
          ease: 'elastic.out(1, 0.3)'
        });
      });
    });

    return () => {
      window.removeEventListener('scroll', handleScroll);
    };
  });
</script>

<nav 
  bind:this={navElement}
  class={`fixed w-full z-50 transition-all duration-300 ${isScrolled ? 'bg-white/90 backdrop-blur-md shadow-sm py-4' : 'bg-transparent py-6'}`}
>
  <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
    <div class="flex justify-between items-center">
      <!-- Logo -->
      <div class="flex-shrink-0 flex items-center">
        <a href="/" class="text-2xl font-bold font-sans text-wood-dark tracking-tighter">
          Universal<span class="text-text-main font-light">Kitchen</span>
        </a>
      </div>

      <!-- Desktop Menu -->
      <div class="hidden md:flex items-center space-x-8">
        <a href="/" class="nav-link text-text-main hover:text-wood-dark transition-colors text-sm font-medium">Home</a>
        <a href="#about" class="nav-link text-text-main hover:text-wood-dark transition-colors text-sm font-medium">About Us</a>
        
        <!-- Services Dropdown -->
        <div class="relative group">
          <button class="nav-link text-text-main hover:text-wood-dark transition-colors text-sm font-medium flex items-center gap-1">
            Our Services
            <ChevronDown size={14} />
          </button>
          
          <div class="absolute left-0 mt-2 w-48 bg-white border border-wood-light/30 rounded-xl shadow-xl opacity-0 invisible group-hover:opacity-100 group-hover:visible transition-all duration-300 translate-y-2 group-hover:translate-y-0">
            <div class="py-2">
              <a href="#modular-kitchen" class="block px-4 py-2 text-sm text-text-muted hover:bg-wood-light/20 hover:text-wood-dark transition-colors">Modular Kitchen</a>
              <a href="#modular-wardrobe" class="block px-4 py-2 text-sm text-text-muted hover:bg-wood-light/20 hover:text-wood-dark transition-colors">Modular Wardrobe</a>
            </div>
          </div>
        </div>
        
        <a href="#gallery" class="nav-link text-text-main hover:text-wood-dark transition-colors text-sm font-medium">Gallery</a>
        <a href="#blog" class="nav-link text-text-main hover:text-wood-dark transition-colors text-sm font-medium">Blog</a>
      </div>

      <!-- Desktop CTA -->
      <div class="hidden md:flex items-center">
        <a href="#contact" class="px-6 py-2.5 bg-wood-dark text-white text-sm font-medium rounded-full hover:bg-text-main transition-all duration-300 shadow-md hover:shadow-lg transform hover:-translate-y-0.5">
          Contact Us
        </a>
      </div>

      <!-- Mobile menu button -->
      <div class="md:hidden flex items-center">
        <button on:click={toggleMenu} class="text-text-main hover:text-wood-dark focus:outline-none p-2">
          {#if isOpen}
            <X size={24} />
          {:else}
            <Menu size={24} />
          {/if}
        </button>
      </div>
    </div>
  </div>

  <!-- Mobile Menu -->
  {#if isOpen}
    <div class="md:hidden bg-white border-t border-wood-light/20 shadow-lg absolute w-full">
      <div class="px-2 pt-2 pb-3 space-y-1 sm:px-3">
        <a href="/" class="block px-3 py-2 text-base font-medium text-text-main hover:text-wood-dark hover:bg-wood-light/10 rounded-md">Home</a>
        <a href="#about" class="block px-3 py-2 text-base font-medium text-text-main hover:text-wood-dark hover:bg-wood-light/10 rounded-md">About Us</a>
        
        <button on:click={toggleServices} class="w-full text-left px-3 py-2 text-base font-medium text-text-main hover:text-wood-dark hover:bg-wood-light/10 rounded-md flex justify-between items-center">
          Our Services
          <ChevronDown size={16} class={`transform transition-transform ${servicesOpen ? 'rotate-180' : ''}`} />
        </button>
        
        {#if servicesOpen}
          <div class="pl-6 space-y-1">
            <a href="#modular-kitchen" class="block px-3 py-2 text-sm font-medium text-text-muted hover:text-wood-dark">Modular Kitchen</a>
            <a href="#modular-wardrobe" class="block px-3 py-2 text-sm font-medium text-text-muted hover:text-wood-dark">Modular Wardrobe</a>
          </div>
        {/if}
        
        <a href="#gallery" class="block px-3 py-2 text-base font-medium text-text-main hover:text-wood-dark hover:bg-wood-light/10 rounded-md">Gallery</a>
        <a href="#blog" class="block px-3 py-2 text-base font-medium text-text-main hover:text-wood-dark hover:bg-wood-light/10 rounded-md">Blog</a>
        <a href="#contact" class="block px-3 py-2 text-base font-medium text-wood-dark font-bold hover:bg-wood-light/10 rounded-md">Contact Us</a>
      </div>
    </div>
  {/if}
</nav>
