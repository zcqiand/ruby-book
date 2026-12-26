    def update(id, req)
      record = find!(id)
      field_attrs(req, UPDATE_FIELDS).compact.each { |col, v| record[col] = v }
      record.updated_at = now_iso
      record.save!
      dto(record)
    end

    # 人工改判 verdict（M03.F05/F06 报告流程可能触发）；verdict 直写（可置 null）
    def set_verdict(id, verdict)
      record = find!(id)
      record.verdict = verdict
      record.updated_at = now_iso
      record.save!
      dto(record)
    end