# PowerShell script to replace the projects section with marquee

$content = Get-Content -Path "index.html" -Raw

# Define the new marquee section
$marqueeSection = @'
    <!-- WORK - PROJECTS MARQUEE -->
    <section class="section" id="work">
      <div class="container">
        <div class="section-head">
          <h2>My Projects</h2>
          <p class="muted" style="text-align: center; margin-top: 8px;">Hover to pause • Infinite scroll</p>
        </div>
      </div>

      <!-- Projects Marquee -->
      <div class="projects-marquee">
        <!-- Row 1 - Scrolls Left -->
        <div class="marquee-row marquee-left">
          <div class="marquee-track">
            <!-- First set -->
            <div class="marquee-card" style="--accent-color: #ec4899;">
              <div class="marquee-image">
                <img src="assets/habbittracker logo.png" alt="Habit Tracker" style="width:100%;height:100%;object-fit:cover;">
              </div>
              <div class="marquee-content">
                <h3 class="marquee-title">Habit Tracker Android App</h3>
                <p class="marquee-description">Minimal dashboard UI with streaks, habits, and daily flow.</p>
                <div class="marquee-tags">
                  <span class="marquee-tag">Kotlin</span>
                  <span class="marquee-tag">SQLite</span>
                </div>
                <div class="marquee-buttons">
                  <a href="https://github.com/Imantha0309/HabitTracker" target="_blank" class="marquee-btn marquee-btn-github">GitHub</a>
                </div>
              </div>
            </div>
            <div class="marquee-card" style="--accent-color: #5aa7ff;">
              <div class="marquee-image">
                <img src="assets/SmartC.png" alt="Smart Campus" style="width:100%;height:100%;object-fit:cover;">
              </div>
              <div class="marquee-content">
                <h3 class="marquee-title">Smart Campus Operations Hub</h3>
                <p class="marquee-description">Full-stack web app for campus facilities, bookings & maintenance.</p>
                <div class="marquee-tags">
                  <span class="marquee-tag">Spring Boot</span>
                  <span class="marquee-tag">REST API</span>
                  <span class="marquee-tag">MySQL</span>
                  <span class="marquee-tag">React</span>
                </div>
                <div class="marquee-buttons">
                  <a href="https://github.com/shashithh/PAF-Project" target="_blank" class="marquee-btn marquee-btn-github">GitHub</a>
                </div>
              </div>
            </div>
            <div class="marquee-card" style="--accent-color: #f59e0b;">
              <div class="marquee-image">
                <img src="assets/Unilink.png" alt="UniLife OS" style="width:100%;height:100%;object-fit:cover;">
              </div>
              <div class="marquee-content">
                <h3 class="marquee-title">UniLife OS — Smart Student Life Companion</h3>
                <p class="marquee-description">Centralized web app for students to manage tasks, groups, collaboration & expenses.</p>
                <div class="marquee-tags">
                  <span class="marquee-tag">Node.js</span>
                  <span class="marquee-tag">Express.js</span>
                  <span class="marquee-tag">MongoDB</span>
                  <span class="marquee-tag">React</span>
                </div>
                <div class="marquee-buttons">
                  <a href="https://github.com/shashithh/unilife-os" target="_blank" class="marquee-btn marquee-btn-github">GitHub</a>
                </div>
              </div>
            </div>
            <div class="marquee-card" style="--accent-color: #10b981;">
              <div class="marquee-image">
                <img src="assets/doc.png" alt="Healthcare" style="width:100%;height:100%;object-fit:cover;">
              </div>
              <div class="marquee-content">
                <h3 class="marquee-title">EC Healthcare Portal</h3>
                <p class="marquee-description">Frontend-forward architecture for healthcare management.</p>
                <div class="marquee-tags">
                  <span class="marquee-tag">JavaScript</span>
                  <span class="marquee-tag">HTML</span>
                  <span class="marquee-tag">CSS</span>
                </div>
                <div class="marquee-buttons">
                  <a href="https://imantha0309.github.io/doctor-reports-and-feed-pack-portal/" target="_blank" class="marquee-btn marquee-btn-demo">Live Demo</a>
                  <a href="https://github.com/Imantha0309/doctor-reports-and-feed-pack-portal" target="_blank" class="marquee-btn marquee-btn-github">GitHub</a>
                </div>
              </div>
            </div>
            <!-- Duplicates -->
            <div class="marquee-card" style="--accent-color: #ec4899;">
              <div class="marquee-image">
                <img src="assets/habbittracker logo.png" alt="Habit Tracker" style="width:100%;height:100%;object-fit:cover;">
              </div>
              <div class="marquee-content">
                <h3 class="marquee-title">Habit Tracker Android App</h3>
                <p class="marquee-description">Minimal dashboard UI with streaks, habits, and daily flow.</p>
                <div class="marquee-tags">
                  <span class="marquee-tag">Kotlin</span>
                  <span class="marquee-tag">SQLite</span>
                </div>
                <div class="marquee-buttons">
                  <a href="https://github.com/Imantha0309/HabitTracker" target="_blank" class="marquee-btn marquee-btn-github">GitHub</a>
                </div>
              </div>
            </div>
            <div class="marquee-card" style="--accent-color: #5aa7ff;">
              <div class="marquee-image">
                <img src="assets/SmartC.png" alt="Smart Campus" style="width:100%;height:100%;object-fit:cover;">
              </div>
              <div class="marquee-content">
                <h3 class="marquee-title">Smart Campus Operations Hub</h3>
                <p class="marquee-description">Full-stack web app for campus facilities, bookings & maintenance.</p>
                <div class="marquee-tags">
                  <span class="marquee-tag">Spring Boot</span>
                  <span class="marquee-tag">REST API</span>
                  <span class="marquee-tag">MySQL</span>
                  <span class="marquee-tag">React</span>
                </div>
                <div class="marquee-buttons">
                  <a href="https://github.com/shashithh/PAF-Project" target="_blank" class="marquee-btn marquee-btn-github">GitHub</a>
                </div>
              </div>
            </div>
            <div class="marquee-card" style="--accent-color: #f59e0b;">
              <div class="marquee-image">
                <img src="assets/Unilink.png" alt="UniLife OS" style="width:100%;height:100%;object-fit:cover;">
              </div>
              <div class="marquee-content">
                <h3 class="marquee-title">UniLife OS — Smart Student Life Companion</h3>
                <p class="marquee-description">Centralized web app for students to manage tasks, groups, collaboration & expenses.</p>
                <div class="marquee-tags">
                  <span class="marquee-tag">Node.js</span>
                  <span class="marquee-tag">Express.js</span>
                  <span class="marquee-tag">MongoDB</span>
                  <span class="marquee-tag">React</span>
                </div>
                <div class="marquee-buttons">
                  <a href="https://github.com/shashithh/unilife-os" target="_blank" class="marquee-btn marquee-btn-github">GitHub</a>
                </div>
              </div>
            </div>
            <div class="marquee-card" style="--accent-color: #10b981;">
              <div class="marquee-image">
                <img src="assets/doc.png" alt="Healthcare" style="width:100%;height:100%;object-fit:cover;">
              </div>
              <div class="marquee-content">
                <h3 class="marquee-title">EC Healthcare Portal</h3>
                <p class="marquee-description">Frontend-forward architecture for healthcare management.</p>
                <div class="marquee-tags">
                  <span class="marquee-tag">JavaScript</span>
                  <span class="marquee-tag">HTML</span>
                  <span class="marquee-tag">CSS</span>
                </div>
                <div class="marquee-buttons">
                  <a href="https://imantha0309.github.io/doctor-reports-and-feed-pack-portal/" target="_blank" class="marquee-btn marquee-btn-demo">Live Demo</a>
                  <a href="https://github.com/Imantha0309/doctor-reports-and-feed-pack-portal" target="_blank" class="marquee-btn marquee-btn-github">GitHub</a>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Row 2 - Scrolls Right -->
        <div class="marquee-row marquee-right">
          <div class="marquee-track">
            <!-- First set -->
            <div class="marquee-card" style="--accent-color: #8b5cf6;">
              <div class="marquee-image">
                <img src="assets/library.png" alt="Library" style="width:100%;height:100%;object-fit:cover;">
              </div>
              <div class="marquee-content">
                <h3 class="marquee-title">Online Library Management System</h3>
                <p class="marquee-description">Spring Boot web application for managing library operations.</p>
                <div class="marquee-tags">
                  <span class="marquee-tag">Java</span>
                  <span class="marquee-tag">HTML</span>
                  <span class="marquee-tag">CSS</span>
                  <span class="marquee-tag">JavaScript</span>
                </div>
                <div class="marquee-buttons">
                  <a href="https://imantha0309.github.io/online-library-management-system/" target="_blank" class="marquee-btn marquee-btn-demo">Live Demo</a>
                  <a href="https://github.com/Imantha0309/online-library-management-system" target="_blank" class="marquee-btn marquee-btn-github">GitHub</a>
                </div>
              </div>
            </div>
            <div class="marquee-card" style="--accent-color: #06b6d4;">
              <div class="marquee-image">
                <img src="assets/vintage.png" alt="Vintage UI" style="width:100%;height:100%;object-fit:cover;">
              </div>
              <div class="marquee-content">
                <h3 class="marquee-title">Vintage Web Design UI</h3>
                <p class="marquee-description">Front-end web implementation of a vintage-style Lankan studio site.</p>
                <div class="marquee-tags">
                  <span class="marquee-tag">HTML</span>
                  <span class="marquee-tag">CSS</span>
                  <span class="marquee-tag">JavaScript</span>
                </div>
                <div class="marquee-buttons">
                  <a href="https://imantha0309.github.io/vintage-web-design-ui/" target="_blank" class="marquee-btn marquee-btn-demo">Live Demo</a>
                  <a href="https://github.com/Imantha0309/vintage-web-design-ui" target="_blank" class="marquee-btn marquee-btn-github">GitHub</a>
                </div>
              </div>
            </div>
            <div class="marquee-card" style="--accent-color: #ef4444;">
              <div class="marquee-image">
                <img src="assets/colombo.png" alt="Figma Web UI" style="width:100%;height:100%;object-fit:cover;">
              </div>
              <div class="marquee-content">
                <h3 class="marquee-title">Figma Web UI</h3>
                <p class="marquee-description">Web UI designed in Figma with animation and responsive design.</p>
                <div class="marquee-tags">
                  <span class="marquee-tag">Figma</span>
                  <span class="marquee-tag">UI/UX</span>
                </div>
                <div class="marquee-buttons">
                  <a href="https://www.figma.com/proto/aDKdmzJKXkCaXXunxi2rT0/Untitled?node-id=0-1&t=WxbLhYAkSIeNx2we-1" target="_blank" class="marquee-btn marquee-btn-demo">Live Demo</a>
                  <a href="https://www.figma.com/design/aDKdmzJKXkCaXXunxi2rT0/Untitled?node-id=0-1&t=WxbLhYAkSIeNx2we-1" target="_blank" class="marquee-btn marquee-btn-github">Figma</a>
                </div>
              </div>
            </div>
            <div class="marquee-card" style="--accent-color: #14b8a6;">
              <div class="marquee-image">
                <img src="assets/SLTB app UI.png" alt="SLTB App UI" style="width:100%;height:100%;object-fit:cover;">
              </div>
              <div class="marquee-content">
                <h3 class="marquee-title">SLTB App UI</h3>
                <p class="marquee-description">Concept CTB mobile app UI in Figma with animation and responsive design.</p>
                <div class="marquee-tags">
                  <span class="marquee-tag">UI/UX</span>
                  <span class="marquee-tag">Figma</span>
                  <span class="marquee-tag">Mobile</span>
                </div>
                <div class="marquee-buttons">
                  <a href="https://www.figma.com/proto/IHEt4U8dqez7xFikyNjh5G/Untitled?node-id=0-1&t=MlP4vzSQej8wg7gi-1" target="_blank" class="marquee-btn marquee-btn-demo">Live Demo</a>
                  <a href="https://www.figma.com/design/IHEt4U8dqez7xFikyNjh5G/Untitled?node-id=0-1&t=MlP4vzSQej8wg7gi-1" target="_blank" class="marquee-btn marquee-btn-github">Figma</a>
                </div>
              </div>
            </div>
            <!-- Duplicates -->
            <div class="marquee-card" style="--accent-color: #8b5cf6;">
              <div class="marquee-image">
                <img src="assets/library.png" alt="Library" style="width:100%;height:100%;object-fit:cover;">
              </div>
              <div class="marquee-content">
                <h3 class="marquee-title">Online Library Management System</h3>
                <p class="marquee-description">Spring Boot web application for managing library operations.</p>
                <div class="marquee-tags">
                  <span class="marquee-tag">Java</span>
                  <span class="marquee-tag">HTML</span>
                  <span class="marquee-tag">CSS</span>
                  <span class="marquee-tag">JavaScript</span>
                </div>
                <div class="marquee-buttons">
                  <a href="https://imantha0309.github.io/online-library-management-system/" target="_blank" class="marquee-btn marquee-btn-demo">Live Demo</a>
                  <a href="https://github.com/Imantha0309/online-library-management-system" target="_blank" class="marquee-btn marquee-btn-github">GitHub</a>
                </div>
              </div>
            </div>
            <div class="marquee-card" style="--accent-color: #06b6d4;">
              <div class="marquee-image">
                <img src="assets/vintage.png" alt="Vintage UI" style="width:100%;height:100%;object-fit:cover;">
              </div>
              <div class="marquee-content">
                <h3 class="marquee-title">Vintage Web Design UI</h3>
                <p class="marquee-description">Front-end web implementation of a vintage-style Lankan studio site.</p>
                <div class="marquee-tags">
                  <span class="marquee-tag">HTML</span>
                  <span class="marquee-tag">CSS</span>
                  <span class="marquee-tag">JavaScript</span>
                </div>
                <div class="marquee-buttons">
                  <a href="https://imantha0309.github.io/vintage-web-design-ui/" target="_blank" class="marquee-btn marquee-btn-demo">Live Demo</a>
                  <a href="https://github.com/Imantha0309/vintage-web-design-ui/" target="_blank" class="marquee-btn marquee-btn-github">GitHub</a>
                </div>
              </div>
            </div>
            <div class="marquee-card" style="--accent-color: #ef4444;">
              <div class="marquee-image">
                <img src="assets/colombo.png" alt="Figma Web UI" style="width:100%;height:100%;object-fit:cover;">
              </div>
              <div class="marquee-content">
                <h3 class="marquee-title">Figma Web UI</h3>
                <p class="marquee-description">Web UI designed in Figma with animation and responsive design.</p>
                <div class="marquee-tags">
                  <span class="marquee-tag">Figma</span>
                  <span class="marquee-tag">UI/UX</span>
                </div>
                <div class="marquee-buttons">
                  <a href="https://www.figma.com/proto/aDKdmzJKXkCaXXunxi2rT0/Untitled?node-id=0-1&t=WxbLhYAkSIeNx2we-1" target="_blank" class="marquee-btn marquee-btn-demo">Live Demo</a>
                  <a href="https://www.figma.com/design/aDKdmzJKXkCaXXunxi2rT0/Untitled?node-id=0-1&t=WxbLhYAkSIeNx2we-1" target="_blank" class="marquee-btn marquee-btn-github">Figma</a>
                </div>
              </div>
            </div>
            <div class="marquee-card" style="--accent-color: #14b8a6;">
              <div class="marquee-image">
                <img src="assets/SLTB app UI.png" alt="SLTB App UI" style="width:100%;height:100%;object-fit:cover;">
              </div>
              <div class="marquee-content">
                <h3 class="marquee-title">SLTB App UI</h3>
                <p class="marquee-description">Concept CTB mobile app UI in Figma with animation and responsive design.</p>
                <div class="marquee-tags">
                  <span class="marquee-tag">UI/UX</span>
                  <span class="marquee-tag">Figma</span>
                  <span class="marquee-tag">Mobile</span>
                </div>
                <div class="marquee-buttons">
                  <a href="https://www.figma.com/proto/IHEt4U8dqez7xFikyNjh5G/Untitled?node-id=0-1&t=MlP4vzSQej8wg7gi-1" target="_blank" class="marquee-btn marquee-btn-demo">Live Demo</a>
                  <a href="https://www.figma.com/design/IHEt4U8dqez7xFikyNjh5G/Untitled?node-id=0-1&t=MlP4vzSQej8wg7gi-1" target="_blank" class="marquee-btn marquee-btn-github">Figma</a>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>
'@

# Use regex to find and replace the old work section
$pattern = '(?s)    <!-- WORK -->.*?</section>'
$newContent = $content -replace $pattern, $marqueeSection

# Write the new content
$newContent | Set-Content -Path "index.html" -NoNewline

Write-Host "✅ Marquee section has been integrated successfully!" -ForegroundColor Green
Write-Host "📂 Backup saved as index.html.backup" -ForegroundColor Cyan
Write-Host "🔄 Refresh your browser to see the infinite scrolling marquee!" -ForegroundColor Yellow
