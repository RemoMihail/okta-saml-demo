# Okta Terraform – Example SAML App (Mock)

This repo demonstrates how to provision and assign a **mock SAML application** in Okta using Terraform.  
The configuration is **sanitized** for demo purposes (no real tenant IDs, no secrets).

---

## Features
- Creates a SAML 2.0 app (`okta_app_saml`)
- Sets ACS endpoint, Audience, and SSO URL
- Defines attribute statements (`firstName`, `lastName`, `email`)
- Dynamically assigns groups based on a prefix query
- Ensures a baseline "all users" group is always assigned

---

## Why this matters
IAM engineers often automate SaaS onboarding and access control.  
This example shows how to:
- Map Okta attributes into a SAML app
- Use groups for access assignments
- Apply Infrastructure-as-Code practices for IAM

## Architecture

Okta - SAML Assertion ----> MockApp
|
|
Group Assignments provisioned via Terraform


## Usage
This configuration is **not connected to a real Okta tenant**.  
Replace placeholders (`test.com`, group names) with your own values if testing.


## Skills Demonstrated
- Okta Terraform provider
- SAML 2.0 configuration
- Attribute mapping (firstName, lastName, email)
- Dynamic group assignments with Terraform
- Infrastructure-as-Code best practices

## Importing PreExisting App into TF State
terraform import okta_app_saml.test <app_id>
terraform import okta_app_group_assignments.mockapp <app_id>


