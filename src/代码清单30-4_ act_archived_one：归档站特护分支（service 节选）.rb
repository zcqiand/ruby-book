    def act_archived_one(id, action, operator, reason)
      current = @receipts.get(id)[:flow_status]
      return archived_stage_err(id, current) if current != 'archived'
      return submit_only_err(id, action) unless action == 'submit'

      @receipts.transition_to(id, from: 'archived', to: 'archived', action: 'submit',
                                  operator: operator,
                                  reason: reason || 'archived: post-archive audit')
      ok(id, 'archived')
    rescue StandardError => e
      err(id, e.message)
    end