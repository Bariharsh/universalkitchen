<script>
  import { onMount } from 'svelte';
  import { fly, fade } from 'svelte/transition';
  import { ShieldCheck, Settings2, X } from '@lucide/svelte';

  let showPopup = false;
  let showDetails = false;

  onMount(() => {
    // Check if the user has already made a choice
    const consent = localStorage.getItem('uk-cookie-consent');
    if (!consent) {
      setTimeout(() => {
        showPopup = true;
      }, 1500);
    }
  });

  const acceptCookies = () => {
    localStorage.setItem('uk-cookie-consent', 'accepted');
    showPopup = false;
  };

  const rejectCookies = () => {
    localStorage.setItem('uk-cookie-consent', 'rejected');
    showPopup = false;
  };
</script>

{#if showPopup}
  <!-- Backdrop Blur overlay for an ultra-premium feel -->
  <div 
    class="fixed inset-0 z-[100] pointer-events-none bg-black/10 backdrop-blur-[2px]" 
    transition:fade={{ duration: 600 }}
  ></div>

  <!-- The Consent Bar -->
  <div 
    class="fixed bottom-0 left-0 w-full z-[101] flex justify-center items-end p-4 md:p-8 pointer-events-none"
  >
    <div 
      class="w-full max-w-5xl bg-white/80 backdrop-blur-2xl shadow-2xl shadow-wood-dark/10 rounded-2xl md:rounded-[2rem] border border-white/40 p-1 pointer-events-auto"
      in:fly={{ y: 100, duration: 1000, delay: 300, opacity: 0, easing: (t) => 1 - Math.pow(1 - t, 4) }}
      out:fly={{ y: 100, duration: 600, opacity: 0 }}
    >
      <div class="relative bg-white/50 rounded-xl md:rounded-[1.75rem] p-6 md:p-10 border border-wood-light/20 flex flex-col md:flex-row items-center gap-8 md:gap-16">
        
        <!-- Left Side: Content -->
        <div class="flex-1 flex flex-col items-start w-full">
          <div class="flex items-center gap-3 mb-4">
            <ShieldCheck size={20} class="text-wood-dark/70" />
            <h4 class="font-serif tracking-wide text-xs uppercase text-wood-dark font-semibold">Privacy & Architecture</h4>
          </div>
          <h2 class="text-2xl md:text-3xl font-serif text-text-main mb-3 leading-tight">Elevated Browsing Experience.</h2>
          <p class="text-text-muted font-light leading-relaxed max-w-2xl text-sm md:text-base">
            Universal Kitchen uses cookies to curate an exquisite, personalized digital environment. By accepting, you allow us to align our architectural inspiration perfectly with your preferences.
          </p>
        </div>

        <!-- Right Side: Actions -->
        <div class="flex flex-col w-full md:w-auto min-w-[280px] gap-3">
          <button 
            on:click={acceptCookies}
            class="w-full bg-text-main text-white py-4 px-8 rounded-full text-sm font-semibold tracking-[0.1em] uppercase hover:bg-wood-dark transition-all duration-500 hover:shadow-lg hover:shadow-wood-dark/20 transform hover:-translate-y-0.5"
          >
            Accept Collection
          </button>
          
          <div class="flex gap-3 w-full">
            <button 
              on:click={rejectCookies}
              class="flex-1 bg-transparent text-text-main/70 py-3 px-4 rounded-full text-xs font-semibold tracking-wider uppercase hover:bg-white hover:text-text-main transition-all duration-300 border border-transparent hover:border-wood-light/30"
            >
              Decline
            </button>
            <button 
              on:click={() => showDetails = !showDetails}
              class="flex-1 flex items-center justify-center gap-2 bg-transparent text-text-main/70 py-3 px-4 rounded-full text-xs font-semibold tracking-wider uppercase hover:bg-white hover:text-text-main transition-all duration-300 border border-transparent hover:border-wood-light/30"
            >
              <Settings2 size={14} /> Preferences
            </button>
          </div>
        </div>

        <!-- Close button top right (mobile mostly) -->
        <button 
          on:click={rejectCookies}
          class="absolute top-4 right-4 p-2 text-text-main/40 hover:text-text-main transition-colors md:hidden"
        >
          <X size={20} />
        </button>
      </div>
    </div>
  </div>
{/if}
