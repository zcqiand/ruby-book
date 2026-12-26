    def act(stage, body)
      require_operator!(body)
      operator = body['operator']
      reason = body['reason']
      Array(body['ids']).map do |id|
        if stage == 'archived'
          act_archived_one(id, body['action'], operator, reason)
        else
          act_stage_one(stage, id, body['action'], operator, reason)
        end
      end
    end

    # ...（require_operator! 与 archived 特护分支 act_archived_one 从略，本节后文交代）...

    def act_stage_one(stage, id, action, operator, reason)
      current = @receipts.get(id)[:flow_status]
      return err(id, "Stage mismatch: requires #{stage} but is #{current}") if current != stage

      target = target_of(current, action)
      return err(id, "Invalid transition from #{current} with #{action}") if target.nil?

      @receipts.transition_to(id, from: current, to: target, action: action,
                                  operator: operator, reason: reason)
      ok(id, target)
    rescue StandardError => e
      err(id, e.message)
    end

    def target_of(current, action)
      case action
      when 'submit' then SUBMIT_NEXT[current]
      when 'return' then RETURN_PREV[current]
      when 'withdraw' then current == 'receiving' ? 'receiving' : nil
      end
    end