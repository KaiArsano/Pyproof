# Deployment and Operations Specification

**Document ID:** SS-PYP-09  
**Version:** 0.1.0  
**Status:** Draft  
**Owner:** Project Maintainer  
**Contributors:** Release and platform contributors  
**Approver:** Project Maintainer  
**Scope:** Development builds, package distribution, releases, and maintenance  
**Created:** 2026-12-12  
**Updated:** 2026-12-12

## 1. Purpose

Define the expectations for building, distributing, installing, upgrading, and maintaining PyProof.

## 2. Development stage

The current repository contains documentation and GitHub workflows only. No Rust workspace, Python package, native library, or release artifact is yet provided.

## 3. Intended distribution direction

The intended user experience is a Python-installable package. Prebuilt wheels may eventually bundle required native components so users do not need to install the Rust toolchain. The exact platform matrix and packaging mechanism are not approved yet.

Source builds, if supported, must state their toolchain requirements and fail clearly when prerequisites are missing.

## 4. Release requirements

A release process must include a reviewed release scope and version; passing applicable CI checks; clean installation tests; supported Python/platform matrix; dependency and license review; artifact provenance and integrity; release notes describing limitations and known issues; and a rollback or yanked-release procedure where supported.

## 5. Operational behaviour

The package must report unsupported constructs, verification resource limits, runtime failures, and unverified assumptions clearly. It must not silently convert incomplete verification into success.

## 6. Open questions

Packaging backend, wheel matrix, binary bundling, ABI stability, source distribution, release signing, supported Python versions, and maintenance policy remain open.

## 7. Acceptance

Deployment design is accepted when clean installation, compatibility, integrity, failure reporting, and maintenance procedures have testable criteria.
