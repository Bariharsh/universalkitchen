<script>
  import { onMount } from 'svelte';
  import gsap from 'gsap';
  import { ScrollTrigger } from 'gsap/dist/ScrollTrigger';
  import { ArrowRight } from '@lucide/svelte';

  const blogPosts = [
    {
      title: "Maintaining Your Modular Kitchen: A Complete Guide",
      date: "Oct 12, 2023",
      category: "Maintenance",
      image: "https://images.unsplash.com/photo-1584622650111-993a426fbf0a?auto=format&fit=crop&w=800&q=80",
      link: "#"
    },
    {
      title: "Best Modular Kitchen Layouts for Small Spaces",
      date: "Nov 05, 2023",
      category: "Design",
      image: "https://images.unsplash.com/photo-1600489000022-c2086d79f9d4?auto=format&fit=crop&w=800&q=80",
      link: "#"
    },
    {
      title: "The Future of Cooking in Kerala: Smart Kitchens",
      date: "Dec 18, 2023",
      category: "Trends",
      image: "https://images.unsplash.com/photo-1556911220-e15b29be8c8f?auto=format&fit=crop&w=800&q=80",
      link: "#"
    }
  ];

  let blogSection;

  onMount(() => {
    if (typeof window !== 'undefined') {
      gsap.registerPlugin(ScrollTrigger);

      const cards = blogSection.querySelectorAll('.blog-card');

      gsap.fromTo(cards,
        { y: 60, opacity: 0 },
        {
          y: 0,
          opacity: 1,
          duration: 0.8,
          stagger: 0.2,
          ease: 'power3.out',
          scrollTrigger: {
            trigger: blogSection,
            start: 'top 80%',
          }
        }
      );
    }
  });
</script>

<section bind:this={blogSection} class="py-24 md:py-32 bg-white" id="blog">
  <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
    
    <div class="flex flex-col md:flex-row justify-between items-end mb-16">
      <div>
        <h2 class="text-wood-dark font-semibold tracking-[0.15em] uppercase mb-4 text-xs">Insights & Inspiration</h2>
        <h3 class="text-5xl md:text-6xl font-serif text-text-main leading-tight">The Design Diaries</h3>
      </div>
      <a href="#blog" class="mt-8 md:mt-0 px-8 py-3 border border-text-main rounded-full text-text-main hover:bg-text-main hover:text-white transition-colors duration-300 font-medium text-xs tracking-wider uppercase">
        Read All Journals
      </a>
    </div>

    <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
      {#each blogPosts as post}
        <a href={post.link} class="blog-card group block">
          <div class="relative h-64 w-full rounded-2xl overflow-hidden mb-6 shadow-md">
            <img 
              src={post.image} 
              alt={post.title} 
              class="w-full h-full object-cover transition-transform duration-700 ease-out group-hover:scale-105"
            />
            <div class="absolute top-4 left-4 bg-white/90 backdrop-blur-sm px-3 py-1 rounded-full text-xs font-semibold text-wood-dark">
              {post.category}
            </div>
          </div>
          
          <div class="text-sm text-text-muted mb-2 font-medium">{post.date}</div>
          <h4 class="text-xl font-bold text-text-main mb-3 leading-snug group-hover:text-wood-dark transition-colors line-clamp-2">
            {post.title}
          </h4>
          
          <div class="flex items-center text-wood-dark font-medium text-sm group-hover:text-text-main transition-colors">
            Read Article
            <ArrowRight size={16} class="ml-1 transform group-hover:translate-x-1 transition-transform" />
          </div>
        </a>
      {/each}
    </div>

  </div>
</section>
