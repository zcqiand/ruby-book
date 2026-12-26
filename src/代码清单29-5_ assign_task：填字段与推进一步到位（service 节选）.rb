    # M03.F02 任务分配：字段按需更新；仅 receiving 阶段推进 task_assignment 并写 history
    # （action 字面量 "submit" 是真 submit 转移，operator 记 assigneeName —— 参照实现）
    def assign_task(id, req)
      receipt = find!(id)
      %w[assigneeId assigneeName plannedTestDate].each do |f|
        v = req[f]
        receipt[f.underscore] = v unless v.nil?
      end
      if receipt.flow_status == 'receiving'
        receipt.flow_status = 'task_assignment'
        append_history(receipt, action: 'submit', operator: req['assigneeName'],
                                from: 'receiving', to: 'task_assignment',
                                reason: 'M03.F02 任务分配')
      end
      receipt.updated_at = now_iso
      receipt.save!
      dto(receipt)
    end