# Purpose
This repo shows how to run Liquibase DB migrations **before** other workloads using Argo CD hooks and sync waves.

- **Liquibase** is packaged in a small image that includes the changelog files.
- A Kubernetes **Job** runs as an **Argo CD PreSync hook** (wave -2), then deletes itself after success.

## Requirements

- Helm, Argo CD installed and pointing at this repo
- A reachable PostgreSQL database or any database

## What's included?
- Part of a Helm chart that deploys a Liquibase Job as an Argo CD PreSync hook
- A Dockerfile for building a custom Liquibase image with changelogs
- A batch script to build and push the Liquibase image (must and can be automated)
- A sample Liquibase changelog file (XML format) that creates a sample table
- Instructions to customize the Liquibase configuration for your database
