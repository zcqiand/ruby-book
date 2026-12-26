    def create(req)
      contract_id = req['contractId']
      unless Contract.exists?(tenant_id: @tenant_id, id: contract_id)
        raise ActiveRecord::RecordNotFound, "Contract not found: #{contract_id}"
      end

      now = now_iso
      receipt = SampleReceipt.create!(field_attrs(req, CREATE_FIELDS).merge(
                                        id: new_id, tenant_id: @tenant_id,
                                        flow_status: 'receiving', flow_history: [],
                                        result: '', created_at: now, updated_at: now
                                      ))
      dto(receipt)
    end