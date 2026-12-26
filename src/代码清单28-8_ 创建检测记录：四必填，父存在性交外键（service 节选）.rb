    def create(req)
      missing = %w[sampleId parameterCode requirement result].select { |f| req[f].nil? }
      raise ArgumentError, 'sampleId, parameterCode, requirement and result are required' if missing.any?

      now = now_iso
      record = TestRecord.create!(field_attrs(req, CREATE_FIELDS).merge(
                                    id: new_id, tenant_id: @tenant_id,
                                    created_at: now, updated_at: now
                                  ))
      dto(record)
    end

    # ...（update、set_verdict、delete 从略）...

    def new_id
      "TR-#{SecureRandom.uuid}"
    end