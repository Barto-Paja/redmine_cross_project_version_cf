module RedmineCrossProjectVersionCf
  class RedmineCrossProjectVersionFieldFormat < Redmine::FieldFormat::List
    add 'cross_project_version'
    self.form_partial = 'custom_fields/form_cross_project_version'

    def target_class
      VersionCustomField
    end

    def possible_values_options(custom_field, object=nil)
      setting = custom_field.cross_project_version_field_setting
      return [] unless setting&.source_project

      Version.where(project_id: setting.source_project_id).order(:name).pluck(:name, :id)
    end

    def formatted_value(*args)
      Rails.logger.error ">>> formatted_value DEBUG <<<"
      Rails.logger.error ">>> args count: #{args.size}, inspect: #{args.inspect}"

      raw_value = args[2]
      val = raw_value.respond_to?(:value) ? raw_value.value : raw_value

      Rails.logger.error ">>> extracted val: #{val.inspect}"

      return '' if val.blank?

      version = Version.find_by(id: val)
      if version
        url = Rails.application.routes.url_helpers.version_path(version.id)
        "<a href='#{url}'>#{ERB::Util.html_escape(version.name)}</a>".html_safe
      else
        ERB::Util.html_escape(val.to_s)
      end
    end
  end
end


# E, [#4050643] ERROR -- : [b6b35996-d33e-4429-a75a-2431d757e11b] >>> 
# args count: 5, inspect: 
# [
#  #<ActionView::Base:>,
#  #<VersionCustomField>,
#  #Customfield Value: "3845", 
#  #<Version>,
#  # true
#  ];
