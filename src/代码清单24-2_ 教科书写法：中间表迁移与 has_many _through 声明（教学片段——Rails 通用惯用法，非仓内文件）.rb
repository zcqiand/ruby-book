class CreateInspectionObjectStandards < ActiveRecord::Migration[8.1]
  def change
    create_table :inspection_object_standards do |t|
      t.references :inspection_object, null: false, foreign_key: true, index: true
      t.references :inspection_standard, null: false, foreign_key: true, index: true
      t.string :role, null: false
      t.string :remark
      t.timestamps
    end
  end
end

class InspectionObjectStandard < ApplicationRecord
  belongs_to :inspection_object
  belongs_to :standard, class_name: 'InspectionStandard',
                        foreign_key: :inspection_standard_id
end

class InspectionObject < ApplicationRecord
  has_many :object_standards, class_name: 'InspectionObjectStandard'
  has_many :standards, through: :object_standards
end