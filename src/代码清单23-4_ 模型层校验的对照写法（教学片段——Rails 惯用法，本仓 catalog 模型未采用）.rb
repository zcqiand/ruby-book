class InspectionSpec < ApplicationRecord
  self.table_name = 'inspection_specs'
  self.primary_key = :code

  # 对照写法：本仓暂未启用；一旦搬入即生效，RecordInvalid 已有现成出口
  validates :code, presence: true, uniqueness: true
  validates :name, presence: true
end