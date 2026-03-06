module RedmineCrossProjectVersionCf
  module VersionCustomFieldPatch
    def self.prepended(base)
      base.safe_attributes 'cross_project_version_field_setting_attributes'

      base.class_eval do
        has_one :cross_project_version_field_setting,
                class_name: 'RedmineCrossProjectVersionCf::CrossProjectVersionFieldSetting',
                foreign_key: 'custom_field_id',
                dependent: :destroy,
                autosave: true

        accepts_nested_attributes_for :cross_project_version_field_setting, update_only: true
        after_save :log_cross_project_version_field_setting
      end
    end

    private

    def log_cross_project_version_field_setting
      Rails.logger.error ">>> cross_project_version_field_setting SAVE ATTEMPT <<<"
      if cross_project_version_field_setting
        Rails.logger.error ">>> Attributes: #{cross_project_version_field_setting.attributes.inspect}"

        if cross_project_version_field_setting.persisted?
          Rails.logger.error ">>> RECORD EXISTS, SHOULD UPDATE <<<"
        else
          Rails.logger.error ">>> NEW RECORD, SHOULD INSERT <<<"
        end
      else
        Rails.logger.error ">>> No cross_project_version_field_setting associated <<< "
      end
    end
  end
end