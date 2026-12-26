class SampleReceipt < ApplicationRecord
  has_many :samples            # 「一」的一侧：名下有许多样品
end

class Sample < ApplicationRecord
  belongs_to :sample_receipt   # 「多」的一侧：外键 receipt_id 在我这
end
# 声明后自动获得导航方法：receipt.samples、sample.sample_receipt