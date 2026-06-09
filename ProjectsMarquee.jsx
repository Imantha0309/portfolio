import React, { useState } from 'react';
import './ProjectsMarquee.css';

const ProjectsMarquee = () => {
  const [hoveredRow, setHoveredRow] = useState(null);

  const projects = [
    {
      id: 1,
      title: "Habit Tracker Android App",
      description: "Minimal dashboard UI with streaks, habits, and daily flow.",
      tags: ["Kotlin", "SQLite"],
      emoji: "📱",
      color: "#ec4899",
      buttons: [
        { label: "GitHub", url: "https://github.com/Imantha0309/HabitTracker", type: "github" }
      ]
    },
    {
      id: 2,
      title: "Smart Campus Operations Hub",
      description: "Full-stack web app for campus facilities, bookings & maintenance.",
      tags: ["Spring Boot", "REST API", "JPA/Hibernate", "MySQL", "React"],
      emoji: "🏫",
      color: "#5aa7ff",
      buttons: [
        { label: "GitHub", url: "https://github.com/shashithh/PAF-Project", type: "github" }
      ]
    },
    {
      id: 3,
      title: "UniLife OS",
      description: "Centralized web app for students to manage tasks, groups, collaboration & expenses.",
      tags: ["Node.js", "Express.js", "MongoDB", "React"],
      emoji: "🎓",
      color: "#f59e0b",
      buttons: [
        { label: "GitHub", url: "https://github.com/shashithh/unilife-os", type: "github" }
      ]
    },
    {
      id: 4,
      title: "EC Healthcare Portal",
      description: "Frontend-forward architecture for healthcare management.",
      tags: ["JavaScript", "HTML", "CSS", "Shell"],
      emoji: "🏥",
      color: "#10b981",
      buttons: [
        { label: "Live Demo", url: "https://imantha0309.github.io/doctor-reports-and-feed-pack-portal/", type: "demo" },
        { label: "GitHub", url: "https://github.com/Imantha0309/doctor-reports-and-feed-pack-portal", type: "github" }
      ]
    },
    {
      id: 5,
      title: "Online Library Management System",
      description: "Spring Boot app for managing library operations.",
      tags: ["Java", "HTML", "CSS", "JavaScript"],
      emoji: "📚",
      color: "#8b5cf6",
      buttons: [
        { label: "Live Demo", url: "https://imantha0309.github.io/online-library-management-system/", type: "demo" },
        { label: "GitHub", url: "https://github.com/Imantha0309/online-library-management-system", type: "github" }
      ]
    },
    {
      id: 6,
      title: "Vintage Web Design UI",
      description: "Front-end implementation of a vintage-style Lankan studio site.",
      tags: ["HTML", "CSS", "JavaScript"],
      emoji: "🎨",
      color: "#06b6d4",
      buttons: [
        { label: "Live Demo", url: "https://imantha0309.github.io/vintage-web-design-ui/", type: "demo" },
        { label: "GitHub", url: "https://github.com/Imantha0309/vintage-web-design-ui", type: "github" }
      ]
    },
    {
      id: 7,
      title: "Figma Web UI",
      description: "Web UI designed in Figma with animation and responsive design.",
      tags: ["Figma"],
      emoji: "🎯",
      color: "#ef4444",
      buttons: [
        { label: "Live Demo", url: "https://www.figma.com/proto/aDKdmzJKXkCaXXunxi2rT0/Untitled?node-id=0-1&t=WxbLhYAkSIeNx2we-1", type: "demo" },
        { label: "Figma", url: "https://www.figma.com/design/aDKdmzJKXkCaXXunxi2rT0/Untitled?node-id=0-1&t=WxbLhYAkSIeNx2we-1", type: "github" }
      ]
    },
    {
      id: 8,
      title: "SLTB App UI",
      description: "Concept CTS mobile app UI in Figma with animation.",
      tags: ["UI/UX", "Figma", "Mobile"],
      emoji: "🚌",
      color: "#14b8a6",
      buttons: [
        { label: "Live Demo", url: "https://www.figma.com/proto/IHEt4U8dqez7xFikyNjh5G/Untitled?node-id=0-1&t=MlP4vzSQej8wg7gi-1", type: "demo" },
        { label: "Figma", url: "https://www.figma.com/design/IHEt4U8dqez7xFikyNjh5G/Untitled?node-id=0-1&t=MlP4vzSQej8wg7gi-1", type: "github" }
      ]
    }
  ];

  // Split projects into two rows
  const row1Projects = projects.slice(0, 4);
  const row2Projects = projects.slice(4, 8);

  const ProjectCard = ({ project }) => (
    <div className="project-card" style={{ '--accent-color': project.color }}>
      <div className="project-image">
        <span className="project-emoji">{project.emoji}</span>
      </div>
      <div className="project-content">
        <h3 className="project-title">{project.title}</h3>
        <p className="project-description">{project.description}</p>
        <div className="project-tags">
          {project.tags.map((tag, index) => (
            <span key={index} className="tag">{tag}</span>
          ))}
        </div>
        <div className="project-buttons">
          {project.buttons.map((button, index) => (
            <a
              key={index}
              href={button.url}
              target="_blank"
              rel="noopener noreferrer"
              className={`btn btn-${button.type}`}
            >
              {button.label}
            </a>
          ))}
        </div>
      </div>
    </div>
  );

  return (
    <div className="projects-marquee">
      {/* Row 1 - Scrolls Left */}
      <div 
        className={`marquee-row marquee-left ${hoveredRow === 1 ? 'paused' : ''}`}
        onMouseEnter={() => setHoveredRow(1)}
        onMouseLeave={() => setHoveredRow(null)}
      >
        <div className="marquee-track">
          {row1Projects.map(project => (
            <ProjectCard key={`row1-a-${project.id}`} project={project} />
          ))}
          {/* Duplicate for seamless loop */}
          {row1Projects.map(project => (
            <ProjectCard key={`row1-b-${project.id}`} project={project} />
          ))}
        </div>
      </div>

      {/* Row 2 - Scrolls Right */}
      <div 
        className={`marquee-row marquee-right ${hoveredRow === 2 ? 'paused' : ''}`}
        onMouseEnter={() => setHoveredRow(2)}
        onMouseLeave={() => setHoveredRow(null)}
      >
        <div className="marquee-track">
          {row2Projects.map(project => (
            <ProjectCard key={`row2-a-${project.id}`} project={project} />
          ))}
          {/* Duplicate for seamless loop */}
          {row2Projects.map(project => (
            <ProjectCard key={`row2-b-${project.id}`} project={project} />
          ))}
        </div>
      </div>
    </div>
  );
};

export default ProjectsMarquee;
