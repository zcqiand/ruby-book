    def create(req)
      receipt_id = req['receiptId']
      unless SampleReceipt.exists?(tenant_id: @tenant_id, id: receipt_id)
        raise ActiveRecord::RecordNotFound, "Receipt not found: #{receipt_id}"
      end

      now = now_iso
      sample = Sample.create!(field_attrs(req, CREATE_FIELDS).merge(
                                id: new_id, tenant_id: @tenant_id,
                                ext: req['ext'] || {}, created_at: now, updated_at: now
                              ))
      dto(sample)
    end

    # ...（update、update_ext、delete 从略）...

    def new_id
      "S-#{SecureRandom.uuid}"
    end