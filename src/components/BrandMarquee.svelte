<script>
  // Simple typographic SVG logos to maintain a premium, clean monochrome look.
  const brands = [
    { name: "Bosch", font: "font-sans font-bold", tracking: "tracking-normal" },
    { name: "Rehau", font: "font-sans font-semibold", tracking: "tracking-widest" },
    { name: "Faber", font: "font-serif font-bold", tracking: "tracking-wide" },
    { name: "Kaff", font: "font-sans font-black", tracking: "tracking-tighter" },
    { name: "Hafele", font: "font-sans font-medium", tracking: "tracking-normal" },
    { name: "Blum", font: "font-sans font-bold", tracking: "tracking-tight" },
    { name: "Ebco", font: "font-sans font-semibold", tracking: "tracking-wide" },
    { name: "Merino", font: "font-serif font-medium", tracking: "tracking-normal" },
    { name: "Century", font: "font-sans font-bold", tracking: "tracking-widest uppercase text-sm" },
    { name: "Hettich", font: "font-sans font-bold", tracking: "tracking-normal" },
    { name: "Kessebohmer", font: "font-sans font-medium", tracking: "tracking-tight" },
  ];
</script>

<section class="py-16 bg-white border-y border-wood-light/30 overflow-hidden" id="partners">
  <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 mb-10 text-center">
    <h3 class="text-xs font-semibold tracking-[0.2em] text-wood-dark uppercase">Curated Hardware Partners</h3>
  </div>

  <div class="relative w-full flex overflow-x-hidden">
    <!-- Gradient Masks for smooth fade on edges -->
    <div class="absolute inset-y-0 left-0 w-24 md:w-48 bg-gradient-to-r from-white to-transparent z-10 pointer-events-none"></div>
    <div class="absolute inset-y-0 right-0 w-24 md:w-48 bg-gradient-to-l from-white to-transparent z-10 pointer-events-none"></div>
    
    <div class="animate-marquee flex whitespace-nowrap items-center">
      {#each [...brands, ...brands] as brand}
        <div class="mx-12 md:mx-16 flex items-center justify-center opacity-40 hover:opacity-100 transition-opacity duration-300 grayscale cursor-pointer">
          <span class={`text-2xl md:text-3xl text-text-main ${brand.font} ${brand.tracking}`}>
            {brand.name}
          </span>
        </div>
      {/each}
    </div>
  </div>
</section>

<style>
  .animate-marquee {
    animation: marquee 30s linear infinite;
  }
  
  .animate-marquee:hover {
    animation-play-state: paused;
  }

  @keyframes marquee {
    0% { transform: translateX(0%); }
    100% { transform: translateX(-50%); }
  }
</style>
