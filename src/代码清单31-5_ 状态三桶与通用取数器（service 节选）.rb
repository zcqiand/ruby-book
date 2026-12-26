    # 3 桶：draft = 前 3 阶段 / reviewing = review+approval / issued = issuance+archived
    def report_count_by_status(counting)
      {
        draft: bucket(counting, 'receiving', 'task_assignment', 'data_entry'),
        reviewing: bucket(counting, 'review', 'approval'),
        issued: bucket(counting, 'issuance', 'archived')
      }
    end

    def bucket(counting, *stages)
      stages.sum { |s| counting.fetch(s, []).size }
    end