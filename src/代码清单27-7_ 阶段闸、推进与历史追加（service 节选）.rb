    # ...（assign_task 的推进与留痕同款，从略）...

    def transition_to(id, **move)
      receipt = find!(id)
      if receipt.flow_status != move[:from]
        raise ArgumentError,
              "Receipt #{id} not in expected stage #{move[:from]} but #{receipt.flow_status}"
      end

      receipt.flow_status = move[:to]
      receipt.last_submitted_by = move[:operator] if move[:action] == 'submit'
      receipt.last_submitted_by = nil if move[:action] == 'withdraw'
      append_history(receipt, **move)
      receipt.updated_at = now_iso
      receipt.save!
      dto(receipt)
    end

    # flow_history 追加（entry 键集 action/from/to/operator/reason + at，jsonb 回读
    # 是 string 键，落库前统一转 string）
    def append_history(receipt, **entry)
      record = entry.transform_keys(&:to_s).merge('at' => now_iso)
      receipt.flow_history = Array(receipt.flow_history) + [record]
    end