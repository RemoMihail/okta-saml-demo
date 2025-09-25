# Example SAML app + dynamic group assignments

resource "okta_app_saml" "test" {
  label                       = "MockApp"
  acs_endpoints               = ["https://sso.test.com/sso/saml2"]
  audience                    = "https://test.com/security/sso/v2/authorize/"
  destination                 = "https://sso.test.com/sso/saml2"
  recipient                   = "https://sso.test.com/sso/saml2"
  sso_url                     = "https://test.com/security/sso/v2/authorize/?org_id=11111"

  # Security posture
  assertion_signed            = true
  response_signed             = true
  signature_algorithm         = "RSA_SHA256"
  digest_algorithm            = "SHA256"
  authn_context_class_ref     = "urn:oasis:names:tc:SAML:2.0:ac:classes:PasswordProtectedTransport"
  honor_force_authn           = true

  # NameID / username
  user_name_template_type     = "CUSTOM"
  user_name_template          = "user.login"
  subject_name_id_format      = "urn:oasis:names:tc:SAML:1.1:nameid-format:unspecified"
  subject_name_id_template    = "$${user.userName}"

  app_settings_json           = jsonencode({})
  app_links_json              = jsonencode({ mock_app_link = true })
  authentication_policy       = null

  # Optional cosmetics
  accessibility_self_service  = false
  hide_ios                    = false
  hide_web                    = false
  auto_submit_toolbar         = false
  status                      = "ACTIVE"

  # Okta issuer format (generic)
  idp_issuer                  = "http://www.okta.com/$${org.externalKey}"

  # Attributes
  attribute_statements {
    name      = "firstName"
    type      = "EXPRESSION"
    namespace = "urn:oasis:names:tc:SAML:2.0:attrname-format:unspecified"
    values    = ["user.firstName"]
  }
  attribute_statements {
    name      = "lastName"
    type      = "EXPRESSION"
    namespace = "urn:oasis:names:tc:SAML:2.0:attrname-format:unspecified"
    values    = ["user.lastName"]
  }
  attribute_statements {
    name      = "email"
    type      = "EXPRESSION"
    namespace = "urn:oasis:names:tc:SAML:2.0:attrname-format:unspecified"
    values    = ["user.login"]
  }
}

# Lookups (safe mock)
data "okta_group" "test_allusers" {
  name = "app_assign_test"
}

data "okta_groups" "test" {
  q    = "com.example.business_applications.mockapp."
  type = "OKTA_GROUP"
}

# Assignments
resource "okta_app_group_assignments" "mockapp" {
  app_id = okta_app_saml.test.id

  group {
    id       = data.okta_group.test_allusers.id
    priority = 0
    profile  = jsonencode({})
  }

  dynamic "group" {
    for_each = data.okta_groups.test.groups
    content {
      id       = group.value.id
      priority = group.key + 1
      profile  = jsonencode({})
    }
  }
}
