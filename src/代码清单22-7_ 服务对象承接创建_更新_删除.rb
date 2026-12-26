    def create(kind, tenant_id, body)
      raise ArgumentError, 'code and name are required' if body['code'].nil? || body['name'].nil?

      now = ApplicationRecord.now_iso
      entry = meta(kind)[:model].create!(entry_attrs(kind, tenant_id, body, now))
      entry_dto(entry)
    end

    def update(kind, tenant_id, code, body)
      entity = find!(kind, tenant_id, code)
      apply_update(entity, body)
      entity.save!
      entry_dto(entity)
    end

    def delete(kind, tenant_id, code)
      find!(kind, tenant_id, code).destroy!
    end