    JSON_LIST_FIELDS = %w[judgmentBasis testingBasis testParameters].freeze

    # ...（list、get、history、create 从略）...

    def update(id, req)
      receipt = find!(id)
      field_attrs(req, LIST_FIELDS).compact.each { |col, v| receipt[col] = v }
      JSON_LIST_FIELDS.each do |f|
        v = req[f]
        receipt[f.underscore] = Array(v || []) unless v.nil?
      end
      receipt.updated_at = now_iso
      receipt.save!
      dto(receipt)
    end