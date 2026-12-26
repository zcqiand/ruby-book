    def create(req)
      # ...（receiptId 存在性校验从略）...
      now = now_iso
      sample = Sample.create!(field_attrs(req, CREATE_FIELDS).merge(
                                id: new_id, tenant_id: @tenant_id,
                                ext: req['ext'] || {}, created_at: now, updated_at: now
                              ))
      dto(sample)
    end

    def update(id, req)
      sample = find!(id)
      field_attrs(req, UPDATE_FIELDS - ['ext']).compact.each { |col, v| sample[col] = v }
      sample.ext = req['ext'] unless req['ext'].nil?
      sample.updated_at = now_iso
      sample.save!
      dto(sample)
    end

    # M03.F01.I07 ext 补录：整体替换（合并是前端职责）；契约 ext 必填（5.89，缺省 IAE→400）
    def update_ext(id, req)
      raise ArgumentError, 'ext is required' if req.nil? || req['ext'].nil?

      sample = find!(id)
      sample.ext = req['ext']
      sample.updated_at = now_iso
      sample.save!
      dto(sample)
    end