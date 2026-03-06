module RedmineCrossProjectVersionCf
  class VersionCustomField < CustomField
    has_one :cross_project_version_field_setting,
            class_name: 'RedmineCrossProjectVersionCf::CrossProjectVersionFieldSetting',
            foreign_key: 'custom_field_id',
            dependent: :destroy,
            autosave: true

    accepts_nested_attributes_for :cross_project_version_field_setting
  end
end