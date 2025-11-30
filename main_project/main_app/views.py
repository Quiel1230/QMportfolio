from django.shortcuts import render
from .models import Project

def home(request):
    projects = Project.objects.all()

    quiel_name = "Quiel Elsen T. Bernardo"
    jayxen_name = "Jayxen Lloyd D. Monteza"

    projects = list(projects)

    def _text(p):
        return ((p.title or '') + ' ' + (p.description or '')).lower()

    projects_quiel = [p for p in projects if quiel_name.split()[0].lower() in _text(p)]
    projects_jayxen = [p for p in projects if jayxen_name.split()[0].lower() in _text(p)]

    # Add the portfolio itself as a visible project (in-memory, not saved to DB)
    try:
        portfolio_project = Project(
            title=f"Portfolio — {quiel_name.split()[0]} & {jayxen_name.split()[0]}",
            description=("This portfolio website showcases skills, education, and projects for "
                         f"{quiel_name} and {jayxen_name}. Built with Django and simple templates."),
            link=request.build_absolute_uri('/')
        )
    except Exception:
        # Fallback to a simple object if Project cannot be instantiated for any reason
        class _P:
            pass
        portfolio_project = _P()
        portfolio_project.title = f"Portfolio — {quiel_name.split()[0]} & {jayxen_name.split()[0]}"
        portfolio_project.description = ("This portfolio website showcases skills, education, and projects.")
        portfolio_project.link = request.build_absolute_uri('/')

    # Ensure the portfolio appears in the lists (avoid duplicates)
    if not any(getattr(p, 'title', '') == portfolio_project.title for p in projects):
        projects.insert(0, portfolio_project)

    if not any(getattr(p, 'title', '') == portfolio_project.title for p in projects_quiel):
        projects_quiel.insert(0, portfolio_project)

    if not any(getattr(p, 'title', '') == portfolio_project.title for p in projects_jayxen):
        projects_jayxen.insert(0, portfolio_project)

    return render(request, 'index.html', {
        'projects': projects,
        'projects_quiel': projects_quiel,
        'projects_jayxen': projects_jayxen,
        'quiel_name': quiel_name,
        'jayxen_name': jayxen_name,
    })