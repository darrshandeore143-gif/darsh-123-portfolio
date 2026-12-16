# CI/CD: GitHub Actions + Jenkins

The same delivery pipeline implemented in the two tools I train with, so the
concepts transfer between them: **checkout → lint → unit tests → Docker
build → smoke test → gated image push**.

```mermaid
flowchart LR
    Push[git push] --> Lint[Lint / compile]
    Lint --> Test[Unit tests]
    Test --> Build[Docker build]
    Build --> Smoke[Smoke test container]
    Smoke --> Gate{main branch<br/>+ registry secrets?}
    Gate -->|yes| Registry[Push image]
    Gate -->|no| Done[Build reported]
```

## Files

| File | What it is |
|------|------------|
| `.github/workflows/ci.yml` | GitHub Actions pipeline (copy to a repo root `.github/workflows/` to activate) |
| `Jenkinsfile` | Declarative Jenkins pipeline with stages, timeout, post actions |
| `app/calculator.py` | Sample application logic |
| `tests/test_calculator.py` | Unit tests both pipelines run |
| `Dockerfile` | Non-root slim image both pipelines build |

> Note: in this showcase monorepo, a root `.github/workflows/ci.yml` (kept with the local source) tests every
> project, validates the Kubernetes/monitoring YAML, syntax-checks the Bash
> scripts, and runs `terraform fmt`/`validate`. It needs to be added via the
> GitHub web UI once, because the automation app lacks workflows permission.
> The workflow in this folder is the standalone template version.

## Run the tests yourself

```bash
cd projects/cicd-github-actions-jenkins
python3 -m unittest discover -s tests -v
docker build -t cicd-sample:local . && docker run --rm cicd-sample:local
```

## Run it in Jenkins

1. New Item → Pipeline → "Pipeline script from SCM" → point at this repo,
   script path `projects/cicd-github-actions-jenkins/Jenkinsfile`
   (adjust stage paths if Jenkins checks out the whole monorepo).
2. Agent needs Python 3 and Docker available.
3. The push stage is gated: create a Jenkins credential `registry-creds`
   and uncomment the `withCredentials` block to enable it. Secrets never
   live in the Jenkinsfile.

## Design decisions

- **Fail fast**: lint/compile before tests, tests before Docker build.
- **Image tagged with commit SHA / build number**, never only `latest`,
  so any deploy can be traced to an exact commit.
- **Push gated** on branch + secrets, so pull requests build and test
  without publishing anything.
- Same stage names in both tools — the pipeline is the concept, the YAML/
  Groovy is just syntax.

## What I learned

CI is mostly about *trust*: every stage either increases confidence or
fails loudly and early. Writing the pipeline twice showed me which parts
are universal (stages, artifacts, secrets, gating) and which are tool
dialect.
