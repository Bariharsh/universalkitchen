<script>
  import { onMount } from 'svelte';
  import gsap from 'gsap';
  import { ScrollTrigger } from 'gsap/dist/ScrollTrigger';

  const teamMembers = [
    { name: "Afsal", role: "Site Supervisor", img: "https://i.pravatar.cc/300?img=11" },
    { name: "Shafeedha", role: "Interior Designer", img: "https://i.pravatar.cc/300?img=5" },
    { name: "Shona", role: "HR", img: "https://i.pravatar.cc/300?img=9" },
    { name: "Pranila", role: "Operation Manager", img: "https://i.pravatar.cc/300?img=10" },
    { name: "Rizwana", role: "Social Media Manager", img: "https://i.pravatar.cc/300?img=20" },
    { name: "Rahima Roshan", role: "Office Administrator", img: "https://i.pravatar.cc/300?img=24" },
    { name: "Rusla", role: "Project Coordinator", img: "https://i.pravatar.cc/300?img=28" }
  ];

  let teamSection;

  onMount(() => {
    if (typeof window !== 'undefined') {
      gsap.registerPlugin(ScrollTrigger);

      const cards = teamSection.querySelectorAll('.team-card');

      gsap.fromTo(cards,
        { y: 50, opacity: 0 },
        {
          y: 0,
          opacity: 1,
          duration: 0.8,
          stagger: 0.1,
          ease: 'power2.out',
          scrollTrigger: {
            trigger: teamSection,
            start: 'top 80%',
          }
        }
      );
    }
  });
</script>

<section bind:this={teamSection} class="py-24 md:py-32 bg-wood-light/20" id="team">
  <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 text-center">
    
    <div class="mb-20">
      <h2 class="text-wood-dark font-semibold tracking-[0.15em] uppercase mb-4 text-xs">Our People</h2>
      <h3 class="text-5xl md:text-6xl font-serif text-text-main leading-tight">Master Artisans & Visionaries</h3>
      <p class="text-text-muted mt-6 max-w-2xl mx-auto font-light leading-relaxed">
        Meet the dedicated studio of architects, designers, and craftsmen working in unison to bring your dream spaces to life.
      </p>
    </div>

    <div class="flex flex-wrap justify-center gap-8 md:gap-12">
      {#each teamMembers as member}
        <div class="team-card flex flex-col items-center group">
          <div class="relative w-32 h-32 md:w-40 md:h-40 rounded-full overflow-hidden mb-4 border-4 border-white shadow-lg transition-transform duration-500 group-hover:-translate-y-2 group-hover:shadow-xl group-hover:border-wood-light">
            <img 
              src={member.img} 
              alt={member.name} 
              class="w-full h-full object-cover transition-transform duration-700 group-hover:scale-110 grayscale group-hover:grayscale-0"
            />
          </div>
          <h4 class="text-lg font-semibold text-text-main group-hover:text-wood-dark transition-colors">{member.name}</h4>
          <p class="text-sm text-text-muted font-light">{member.role}</p>
        </div>
      {/each}
    </div>

  </div>
</section>
