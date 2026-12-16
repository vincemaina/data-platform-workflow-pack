# Shared image for every job: built with the job's own folder as the build context
#   docker build -f jobs/Dockerfile jobs/<name>
# Convention: main.py is the entry point; requirements.txt is optional.
# Escape hatch: a job that needs something different (system packages, another
# language...) can ship its own jobs/<name>/Dockerfile, which is used instead.
FROM python:3.13-slim

ENV PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1 \
    PIP_ROOT_USER_ACTION=ignore

WORKDIR /app

# The job's folder: main.py, optional requirements.txt, helper modules, README.md...
COPY . .
RUN if [ -f requirements.txt ]; then pip install -r requirements.txt; fi

# Don't run as root inside the container
USER nobody

CMD ["python", "main.py"]
