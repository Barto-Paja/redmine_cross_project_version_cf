Rails.logger.error ">>> redmine_cross_project_version_cf INIT START <<<"

require_relative 'lib/redmine_cross_project_version_cf/version_custom_field_patch'
require_relative 'lib/redmine_cross_project_version_cf/redmine_cross_project_version_field_format'

Rails.logger.error ">>> files required <<<"

if defined?(VersionCustomField)
  Rails.logger.error ">>> VersionCustomField detected <<<"

  unless VersionCustomField.included_modules.include?(RedmineCrossProjectVersionCf::VersionCustomFieldPatch)
    VersionCustomField.prepend RedmineCrossProjectVersionCf::VersionCustomFieldPatch
    Rails.logger.error ">>> VersionCustomField PATCH APPLIED <<<"
  else
    Rails.logger.error ">>> VersionCustomField already patched <<<"
  end
else
  Rails.logger.error ">>> VersionCustomField NOT FOUND <<<"
end

Redmine::Plugin.register :redmine_cross_project_version_cf do
  name 'Cross Project Version Custom Field'
  author 'Bartosz Pajewski'
  description 'Version custom field that lists versions from selected project'
  version '0.0.1'
  requires_redmine version_or_higher: '5.0'
end

Rails.logger.error ">>> redmine_cross_project_version_cf INIT END <<<"