<script>
  import { onMount } from 'svelte';
  import { gsap } from 'gsap';

  let preloader;
  let textElement;
  let lineElement;

  onMount(() => {
    if (typeof window !== 'undefined') {
      const tl = gsap.timeline();

      // Lock scroll while loading
      document.body.style.overflow = 'hidden';

      tl.to(textElement, {
        opacity: 1,
        y: 0,
        duration: 1,
        ease: 'power3.out',
        delay: 0.2
      })
      .to(lineElement, {
        scaleX: 1,
        duration: 1.2,
        ease: 'expo.inOut'
      })
      .to(textElement, {
        opacity: 0,
        y: -20,
        duration: 0.6,
        ease: 'power2.in'
      }, "-=0.2")
      .to(preloader, {
        yPercent: -100,
        duration: 0.8,
        ease: 'power4.inOut',
        onComplete: () => {
          document.body.style.overflow = '';
        }
      });
    }
  });
</script>

<div bind:this={preloader} class="fixed inset-0 z-[100] bg-text-main flex flex-col items-center justify-center">
  <div class="overflow-hidden">
    <h1 bind:this={textElement} class="text-4xl md:text-5xl font-serif text-white opacity-0 translate-y-8">
      Universal<span class="text-wood-medium italic">Kitchen</span>
    </h1>
  </div>
  <div class="w-48 h-[2px] bg-white/20 mt-8 overflow-hidden rounded-full">
    <div bind:this={lineElement} class="w-full h-full bg-wood-medium origin-left scale-x-0 rounded-full"></div>
  </div>
</div>
