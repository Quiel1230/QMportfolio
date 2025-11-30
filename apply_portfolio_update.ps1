# apply_portfolio_update.ps1
# Writes the updated portfolio template and commits + pushes changes.
# Run this in PowerShell on your machine (ensure Git is installed and configured).

$repo = "C:\Users\pc\Documents\GitHub\portfolio"
$dest = Join-Path $repo "main_project\main_app\templates\portfolio.html"

$content = @'
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Portfolio</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: #333;
            line-height: 1.6;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 60px 20px;
            text-align: center;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }

        header h1 {
            font-size: 2.2rem;
            margin-bottom: 8px;
        }

        header p {
            font-size: 1rem;
            opacity: 0.95;
        }

        section {
            flex: 1;
            padding: 40px 20px;
            max-width: 1200px;
            margin: 0 auto;
            width: 100%;
        }

        section h2 {
            font-size: 2rem;
            margin-bottom: 30px;
            color: white;
            text-align: center;
        }

        /* Profiles layout */
        .profiles-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
            gap: 25px;
            margin-bottom: 30px;
        }

        .profile-card {
            background: rgba(255,255,255,0.06);
            padding: 22px;
            border-radius: 10px;
            color: white;
            box-shadow: 0 6px 18px rgba(0,0,0,0.18);
        }

        .profile-card h3 {
            margin-bottom: 6px;
            font-size: 1.25rem;
            color: #fff;
        }

        .profile-card p {
            color: #eaeaea;
            margin-bottom: 12px;
        }

        .projects-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 25px;
        }

        .project-card {
            background: white;
            border-radius: 8px;
            padding: 25px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .project-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
        }

        .project-card h3 {
            color: #667eea;
            margin-bottom: 10px;
            font-size: 1.5rem;
        }

        .project-card p {
            color: #666;
            margin-bottom: 15px;
            font-size: 0.95rem;
        }

        .project-date {
            color: #999;
            font-size: 0.85rem;
            margin-top: 10px;
        }

        .project-link {
            display: inline-block;
            margin-top: 15px;
            padding: 10px 20px;
            background: #667eea;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            transition: background 0.3s ease;
        }

        .project-link:hover {
            background: #764ba2;
        }

        .no-projects {
            text-align: center;
            color: white;
            font-size: 1.1rem;
            padding: 40px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 8px;
        }

        /* Skills section */
        .skills {
            margin: 20px 0 30px;
            text-align: center;
            color: white;
        }

        .skills h3 {
            font-size: 1.25rem;
            margin-bottom: 10px;
        }

        .skills-list {
            display: inline-flex;
            gap: 10px;
            flex-wrap: wrap;
            justify-content: center;
        }

        .skill {
            background: rgba(255,255,255,0.12);
            color: white;
            padding: 8px 12px;
            border-radius: 20px;
            font-size: 0.95rem;
            box-shadow: 0 2px 6px rgba(0,0,0,0.15);
        }

        footer {
            background: rgba(0, 0, 0, 0.2);
            color: white;
            text-align: center;
            padding: 20px;
            margin-top: auto;
        }

        @media (max-width: 768px) {
            header h1 {
                font-size: 1.8rem;
            }

            section h2 {
                font-size: 1.5rem;
            }

            .projects-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <header>
        <h1>Bernardo and Monteza Portfolios</h1>
        <p>Quiel Elsen T. Bernardo &amp; Jayxen Lloyd D. Monteza — Developers</p>
    </header>

    <section>
        <h2>Portfolios</h2>

        <div class="profiles-grid">
            <!-- Quiel Resume -->
            <article class="profile-card resume-card" aria-labelledby="quiel-heading">
                <header class="resume-header">
                    <h3 id="quiel-heading">{{ quiel_name }}</h3>
                    <p class="muted">Full‑Stack Developer — Python • Java • HTML • C</p>
                </header>

                <section class="contact">
                    <strong>Contact</strong>
                    <p class="muted">Email: <a href="mailto:quiel@example.com">quiel@example.com</a> • GitHub: <a href="#">github.com/quiel</a></p>
                </section>

                <section class="summary">
                    <strong class="section-title">Summary</strong>
                    <p class="muted">Problem-solver with experience building web apps and tools using Python and Java. Comfortable with front-end HTML/CSS and systems programming in C. Focused on clean code and collaborative workflows.</p>
                </section>

                <section class="skills">
                    <strong class="section-title">Skills</strong>
                    <div class="skills-list" aria-label="{{ quiel_name }} skills">
                        <span class="skill">Python</span>
                        <span class="skill">Django</span>
                        <span class="skill">Java</span>
                        <span class="skill">HTML</span>
                        <span class="skill">CSS</span>
                        <span class="skill">C</span>
                    </div>
                </section>

                <section class="experience">
                    <strong class="section-title">Experience</strong>
                    <ul class="experience-list">
                        <li>
                            <strong>Web Developer</strong> — Freelance
                            <div class="muted">Built responsive websites and small webapps using Django and vanilla JS.</div>
                        </li>
                        <li>
                            <strong>Software Intern</strong>
                            <div class="muted">Assisted on Java backend components and automated tests.</div>
                        </li>
                    </ul>
                </section>

                <section class="education">
                    <strong class="section-title">Education</strong>
                    <ul class="education-list">
                        <li><strong>B.S. Computer Science</strong> — University (Year)</li>
                    </ul>
                </section>

                <section class="projects">
                    <strong class="section-title">Projects</strong>
                    {% if projects_quiel %}
                        <div class="projects-grid">
                            {% for project in projects_quiel %}
                                <div class="project-card">
                                    <h3>{{ project.title }}</h3>
                                    <p>{{ project.description }}</p>
                                    {% if project.link %}
                                        <a href="{{ project.link }}" target="_blank" class="project-link">View Project</a>
                                    {% endif %}
                                </div>
                            {% endfor %}
                        </div>
                    {% else %}
                        <div class="no-projects"><p>No projects for {{ quiel_name }} yet.</p></div>
                    {% endif %}
                </section>
            </article>

            <!-- Jayxen Resume -->
            <article class="profile-card resume-card" aria-labelledby="jayxen-heading">
                <header class="resume-header">
                    <h3 id="jayxen-heading">{{ jayxen_name }}</h3>
                    <p class="muted">Full‑Stack Developer — Python • Java • HTML • C</p>
                </header>

                <section class="contact">
                    <strong>Contact</strong>
                    <p class="muted">Email: <a href="mailto:jayxen@example.com">jayxen@example.com</a> • GitHub: <a href="#">github.com/jayxen</a></p>
                </section>

                <section class="summary">
                    <strong class="section-title">Summary</strong>
                    <p class="muted">Enthusiastic developer experienced in building reliable services and clean front-ends. Skilled in Java and Python, with foundation in C and web technologies.</p>
                </section>

                <section class="skills">
                    <strong class="section-title">Skills</strong>
                    <div class="skills-list" aria-label="{{ jayxen_name }} skills">
                        <span class="skill">Python</span>
                        <span class="skill">Flask</span>
                        <span class="skill">Java</span>
                        <span class="skill">HTML</span>
                        <span class="skill">C</span>
                    </div>
                </section>

                <section class="experience">
                    <strong class="section-title">Experience</strong>
                    <ul class="experience-list">
                        <li>
                            <strong>Backend Developer</strong>
                            <div class="muted">Worked on REST APIs and service integrations using Java and Python.</div>
                        </li>
                        <li>
                            <strong>Web Contributor</strong>
                            <div class="muted">Built accessible front-end interfaces and components.</div>
                        </li>
                    </ul>
                </section>

                <section class="education">
                    <strong class="section-title">Education</strong>
                    <ul class="education-list">
                        <li><strong>Diploma / Degree</strong> — Institution (Year)</li>
                    </ul>
                </section>

                <section class="projects">
                    <strong class="section-title">Projects</strong>
                    {% if projects_jayxen %}
                        <div class="projects-grid">
                            {% for project in projects_jayxen %}
                                <div class="project-card">
                                    <h3>{{ project.title }}</h3>
                                    <p>{{ project.description }}</p>
                                    {% if project.link %}
                                        <a href="{{ project.link }}" target="_blank" class="project-link">View Project</a>
                                    {% endif %}
                                </div>
                            {% endfor %}
                        </div>
                    {% else %}
                        <div class="no-projects"><p>No projects for {{ jayxen_name }} yet.</p></div>
                    {% endif %}
                </section>
            </article>
        </div>

        
        <h3 style="color:white; text-align:center; margin-bottom:12px;">All Projects</h3>
        {% if projects %}
            <div class="projects-grid">
                {% for project in projects %}
                    <div class="project-card">
                        <h3>{{ project.title }}</h3>
                        <p>{{ project.description }}</p>
                        {% if project.link %}
                            <a href="{{ project.link }}" target="_blank" class="project-link">View Project</a>
                        {% endif %}
                        <p class="project-date">Created: {{ project.created_at|date:"M d, Y" }}</p>
                    </div>
                {% endfor %}
            </div>
        {% else %}
            <div class="no-projects">
                <p>No projects yet. Check back soon!</p>
            </div>
        {% endif %}
    </section>

    <footer>
        <p>© 2025 My Portfolio. All rights reserved.</p>
    </footer>
</body>
</html>
'@

# Ensure repo path exists
if (-not (Test-Path $repo)) {
    Write-Host "Repository path $repo does not exist. Update the script or run it from a machine where the repo is located." -ForegroundColor Red
    exit 1
}

# Write file
Write-Host "Writing updated portfolio template to $dest"
Set-Content -Path $dest -Value $content -Force -Encoding UTF8

# Check for git
$git = Get-Command git -ErrorAction SilentlyContinue
if (-not $git) {
    Write-Host "Git is not available in this environment. Please install Git and run this script again." -ForegroundColor Yellow
    exit 1
}

# Commit and push
Push-Location $repo
try {
    git add -A
    git commit -m "Update portfolio: resume layout for Quiel Bernardo and Jayxen Monteza"
    git push
    Write-Host "Changes pushed successfully." -ForegroundColor Green
} catch {
    Write-Host "Git push failed: $_" -ForegroundColor Red
} finally {
    Pop-Location
}
