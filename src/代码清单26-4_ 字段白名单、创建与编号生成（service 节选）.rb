    # fromCreate 全字段（contractCode 含内）；applyUpdate 不碰 contractCode
    UPDATE_FIELDS = %w[
      clientUnit projectName projectLocation constructionUnit inspectionSpecialtyCode
      buildingUnit supervisorUnit inspectionPerson inspectionPhone witnessUnit witness
      witnessPhone contactPerson contactPhone entrustedDate status
    ].freeze
    CREATE_FIELDS = %w[contractCode] + UPDATE_FIELDS

    # ...（initialize、list 等从略）

    def create(req)
      now = now_iso
      attrs = field_attrs(req, CREATE_FIELDS)
      contract = Contract.create!(
        attrs.merge(id: new_id, tenant_id: @tenant_id,
                    status: status_of(req), created_at: now, updated_at: now)
      )
      dto(contract)
    end

    # ...（get、update、delete 从略）

    def self.status_of(req)
      status = req['status']
      return DEFAULT_STATUS if status.nil?

      raise ArgumentError, "Unexpected value '#{status}'" unless STATUSES.include?(status)

      status
    end

    # ...（find!、filter_keyword 等从略）

    def new_id
      "C-#{SecureRandom.uuid}"
    end