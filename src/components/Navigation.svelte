<script>
  import { onMount } from 'svelte';
  import { gsap } from 'gsap';

  let isScrolled = false;
  let isMobileMenuOpen = false;
  let navElement;

  const navLinks = [
    { name: 'Home', href: '/' },
    { name: 'About Us', href: '#about' },
    { name: 'Our Services', href: '#services', hasDropdown: true },
    { name: 'Gallery', href: '#gallery' },
    { name: 'Blog', href: '#blog' }
  ];

  onMount(() => {
    if (typeof window !== 'undefined') {
      const handleScroll = () => {
        isScrolled = window.scrollY > 50;
      };
      
      window.addEventListener('scroll', handleScroll);
      handleScroll(); // Check initial state

      // Magnetic effect on nav links
      const magneticElements = document.querySelectorAll('.magnetic');
      
      magneticElements.forEach((el) => {
        el.addEventListener('mousemove', (e) => {
          const rect = el.getBoundingClientRect();
          const x = e.clientX - rect.left - rect.width / 2;
          const y = e.clientY - rect.top - rect.height / 2;
          
          gsap.to(el, {
            x: x * 0.4,
            y: y * 0.4,
            duration: 0.3,
            ease: 'power2.out'
          });
        });

        el.addEventListener('mouseleave', () => {
          gsap.to(el, {
            x: 0,
            y: 0,
            duration: 0.7,
            ease: 'elastic.out(1, 0.3)'
          });
        });
      });
      
      return () => window.removeEventListener('scroll', handleScroll);
    }
  });

  const toggleMobileMenu = () => {
    isMobileMenuOpen = !isMobileMenuOpen;
  };
</script>

<nav bind:this={navElement} class="fixed w-full z-50 transition-all duration-500 {isScrolled ? 'py-4 bg-[#FDFBF7]/95 shadow-sm border-wood-dark/10' : 'py-6 bg-transparent border-transparent'} backdrop-blur-md border-b">
  <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
    <div class="flex justify-between items-center">
      <!-- Logo -->
      <div class="flex-shrink-0 flex items-center">
        <a href="/" class="text-2xl font-bold font-serif tracking-wide transition-colors {isScrolled ? 'text-wood-dark' : 'text-white'}">
          Universal<span class="font-light italic {isScrolled ? 'text-text-main' : 'text-white/80'}">Kitchen</span>
        </a>
      </div>

      <!-- Desktop Menu -->
      <div class="hidden md:flex items-center space-x-8">
        {#each navLinks as link}
          <div class="relative group">
            <a 
              href={link.href} 
              class="magnetic inline-block px-3 py-2 text-sm font-medium tracking-wide transition-colors duration-300 {isScrolled ? 'text-text-muted hover:text-wood-dark' : 'text-white/80 hover:text-white'}"
            >
              <span class="flex items-center gap-1">
                {link.name}
                {#if link.hasDropdown}
                  <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="inline-block transition-transform duration-300 group-hover:rotate-180"><path d="m6 9 6 6 6-6"/></svg>
                {/if}
              </span>
            </a>
            
            <!-- Simple Dropdown Indicator -->
            {#if link.hasDropdown}
              <div class="absolute left-0 mt-2 w-48 bg-white shadow-lg rounded-xl opacity-0 invisible group-hover:opacity-100 group-hover:visible transition-all duration-300 transform translate-y-2 group-hover:translate-y-0 border border-wood-light/30">
                <div class="py-2">
                  <a href="#custom-kitchens" class="block px-4 py-2 text-sm text-text-muted hover:bg-wood-light/20 hover:text-wood-dark">Custom Kitchens</a>
                  <a href="#architectural-wardrobes" class="block px-4 py-2 text-sm text-text-muted hover:bg-wood-light/20 hover:text-wood-dark">Architectural Wardrobes</a>
                </div>
              </div>
            {/if}
          </div>
        {/each}
      </div>

      <!-- CTA Button -->
      <div class="hidden md:block">
        <a 
          href="#contact" 
          class="inline-block px-6 py-2.5 rounded-full text-sm font-medium transition-all duration-300 shadow-sm hover:shadow-md {isScrolled ? 'bg-wood-dark text-white hover:bg-text-main' : 'bg-white text-black hover:bg-white/90'}"
        >
          Contact Us
        </a>
      </div>

      <!-- Mobile menu button -->
      <div class="md:hidden flex items-center">
        <button on:click={toggleMobileMenu} class="p-2 transition-colors {isScrolled ? 'text-text-main' : 'text-white'}">
          {#if isMobileMenuOpen}
            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M18 6 6 18"/><path d="m6 6 12 12"/></svg>
          {:else}
            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="4" x2="20" y1="12" y2="12"/><line x1="4" x2="20" y1="6" y2="6"/><line x1="4" x2="20" y1="18" y2="18"/></svg>
          {/if}
        </button>
      </div>
    </div>
  </div>

  <!-- Mobile Menu Panel -->
  {#if isMobileMenuOpen}
    <div class="md:hidden absolute top-full left-0 w-full bg-white shadow-lg border-b border-wood-light/50 py-4 px-4 flex flex-col space-y-4">
      {#each navLinks as link}
        <a 
          href={link.href} 
          class="text-text-main hover:text-wood-dark font-medium text-lg"
          on:click={() => isMobileMenuOpen = false}
        >
          {link.name}
        </a>
      {/each}
      <a 
        href="#contact" 
        class="bg-wood-dark text-white px-6 py-3 rounded-full text-center font-medium mt-4 hover:bg-text-main transition-colors"
        on:click={() => isMobileMenuOpen = false}
      >
        Contact Us
      </a>
    </div>
  {/if}
</nav>
