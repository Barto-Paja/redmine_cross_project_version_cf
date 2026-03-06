class CreateCrossProjectVersionFieldSettings < ActiveRecord::Migration[5.2]
  def change
    create_table :cross_project_version_field_settings do |t|
      t.integer :id, null: false
      t.integer :custom_field_id, null: false
      t.integer :source_project_id, null: false

      t.timestamps
    end
  end
end