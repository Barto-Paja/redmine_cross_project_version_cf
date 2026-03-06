module RedmineCrossProjectVersionCf
  class CrossProjectVersionFieldSetting < ApplicationRecord
    self.table_name = 'cross_project_version_field_settings'

    belongs_to :custom_field,
               class_name: 'VersionCustomField',
               foreign_key: 'custom_field_id'

    belongs_to :source_project,
               class_name: 'Project',
               foreign_key: 'source_project_id',
               optional: true

    Rails.logger.error ">>> CrossProjectVersionFieldSetting MODEL LOADED <<< "

    before_validation do
      Rails.logger.error ">>> before_validation #{attributes.inspect}"
    end

    before_save do
      Rails.logger.error ">>> before_save #{attributes.inspect}"
    end

    before_create do
      Rails.logger.error ">>> before_create #{attributes.inspect}"
    end

    before_update do
      Rails.logger.error ">>> before_update #{attributes.inspect}"
    end

    after_save do
      Rails.logger.error ">>> after_save #{attributes.inspect}"
    end

    after_commit do
      Rails.logger.error ">>> after_commit #{attributes.inspect}"
    end
  end
end
