    def get(id)
      dto(find!(id))
    end

    # ...（create 从略）

    def update(id, req)
      contract = find!(id)
      apply_update(contract, req, now_iso)
      contract.save!
      dto(contract)
    end

    # ...（delete 从略）

    private

    def find!(id)
      Contract.find_by(tenant_id: @tenant_id, id: id) or
        raise ActiveRecord::RecordNotFound, "Contract not found: #{id}"
    end

    # ...（filter_keyword、status_of 从略）

    def apply_update(contract, req, now)
      field_attrs(req, UPDATE_FIELDS).compact.each { |col, v| contract[col] = v }
      contract.updated_at = now
    end

    def field_attrs(req, fields)
      fields.to_h { |f| [f.underscore, req[f]] }
    end