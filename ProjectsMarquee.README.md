# ProjectsMarquee Component

A beautiful, smooth infinite scrolling marquee component for displaying portfolio projects with bi-directional animation.

## Features

✨ **Bi-directional Scrolling**
- Row 1: Scrolls left (40s loop)
- Row 2: Scrolls right (35s loop)

🎯 **Interactive**
- Hover over any card to pause that row's animation
- Smooth hover effects with border highlights
- Responsive button interactions

🎨 **Dark Theme Design**
- Background: `#0d1117`
- Cards: `#161b22`
- Borders: `#30363d`
- Text: `#e6edf3` / `#8b949e`

📱 **Fully Responsive**
- Desktop: 380px cards
- Tablet: 300px cards
- Mobile: 260px cards
- Adjusts animation speed on smaller screens

♿ **Accessible**
- Respects `prefers-reduced-motion`
- Semantic HTML structure
- Proper ARIA attributes

## Installation

1. Copy `ProjectsMarquee.jsx` and `ProjectsMarquee.css` to your project
2. Import the component in your React app

```jsx
import ProjectsMarquee from './ProjectsMarquee';
```

## Usage

### Basic Usage

```jsx
import React from 'react';
import ProjectsMarquee from './components/ProjectsMarquee';

function App() {
  return (
    <div className="App">
      <ProjectsMarquee />
    </div>
  );
}

export default App;
```

### Full Page Example

```jsx
import React from 'react';
import ProjectsMarquee from './components/ProjectsMarquee';
import './App.css';

function Portfolio() {
  return (
    <div className="portfolio">
      <header>
        <h1>My Portfolio</h1>
        <p>Full-Stack Developer & UI/UX Designer</p>
      </header>

      <section className="hero">
        {/* Your hero section */}
      </section>

      {/* Projects Marquee */}
      <ProjectsMarquee />

      <section className="about">
        {/* Your about section */}
      </section>

      <footer>
        {/* Your footer */}
      </footer>
    </div>
  );
}

export default Portfolio;
```

## Customization

### Modify Project Data

Edit the `projects` array in `ProjectsMarquee.jsx`:

```jsx
const projects = [
  {
    id: 1,
    title: "Your Project Title",
    description: "Brief description of your project (2 lines max)",
    tags: ["React", "Node.js", "MongoDB"],
    emoji: "🚀",
    color: "#5aa7ff",
    buttons: [
      { label: "Live Demo", url: "https://example.com", type: "demo" },
      { label: "GitHub", url: "https://github.com/username/repo", type: "github" }
    ]
  },
  // Add more projects...
];
```

### Change Animation Speed

In `ProjectsMarquee.css`, modify the animation duration:

```css
/* Slower */
.marquee-left .marquee-track {
  animation: scrollLeft 50s linear infinite;
}

/* Faster */
.marquee-left .marquee-track {
  animation: scrollLeft 25s linear infinite;
}
```

### Change Colors

Update the color variables in `ProjectsMarquee.css`:

```css
.projects-marquee {
  background: #your-bg-color;
}

.project-card {
  background: #your-card-bg;
  border: 1px solid #your-border-color;
}
```

### Add Real Images

Replace the emoji placeholder with actual project screenshots:

```jsx
const ProjectCard = ({ project }) => (
  <div className="project-card" style={{ '--accent-color': project.color }}>
    <div className="project-image">
      {project.image ? (
        <img src={project.image} alt={project.title} />
      ) : (
        <span className="project-emoji">{project.emoji}</span>
      )}
    </div>
    {/* Rest of card... */}
  </div>
);
```

Then add an `image` field to your project data:

```jsx
{
  id: 1,
  title: "My Project",
  image: "/images/project-screenshot.png", // Add this
  // ...
}
```

## Project Data Structure

```typescript
interface Project {
  id: number;
  title: string;
  description: string;
  tags: string[];
  emoji: string;
  color: string; // Hex color for accent
  buttons: Array<{
    label: string;
    url: string;
    type: 'demo' | 'github';
  }>;
}
```

## Browser Support

- ✅ Chrome/Edge (latest)
- ✅ Firefox (latest)
- ✅ Safari (latest)
- ✅ Mobile browsers

## Performance

- Uses CSS `will-change` for optimized animations
- Hardware-accelerated transforms
- Efficient re-renders with React hooks
- Smooth 60fps scrolling

## Technical Details

### How the Seamless Loop Works

The component duplicates each row's content in the DOM:

```
[Card1] [Card2] [Card3] [Card4] [Card1] [Card2] [Card3] [Card4]
```

The animation translates from 0 to -50%, creating a seamless loop since the second half is identical to the first.

### Animation Keyframes

```css
/* Scroll Left (Row 1) */
@keyframes scrollLeft {
  0% { transform: translateX(0); }
  100% { transform: translateX(-50%); }
}

/* Scroll Right (Row 2) */
@keyframes scrollRight {
  0% { transform: translateX(-50%); }
  100% { transform: translateX(0); }
}
```

## Troubleshooting

### Cards appear jumpy
- Ensure the duplicate content is exactly the same
- Check that `gap` values match in both halves

### Animation pauses unexpectedly
- Check if `prefers-reduced-motion` is enabled
- Verify hover state management

### Cards overflow on mobile
- Adjust `min-width` in responsive media queries
- Reduce `gap` values for smaller screens

## Integration with Existing Portfolio

If you're migrating from the vanilla HTML/CSS/JS version:

1. Keep your existing vanilla version
2. Create a new React app or integrate into existing React setup
3. Replace the vanilla marquee section with `<ProjectsMarquee />`
4. Copy over project data from your HTML

## Credits

Created for Imantha Ushan's portfolio website.

## License

Free to use and modify for personal portfolios.
