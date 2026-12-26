class InspectionObjectStandard < ApplicationRecord
  self.table_name = 'inspection_object_standards'
  self.primary_key = %i[inspection_object_code inspection_standard_code role]
end