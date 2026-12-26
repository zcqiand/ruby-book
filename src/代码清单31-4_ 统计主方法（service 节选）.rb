    def dashboard_stats
      receipts = summary_scope(CATEGORY_ALL, nil, nil)
      contract_count = Contract.where(tenant_id: @tenant_id).count
      sample_count = Sample.where(tenant_id: @tenant_id).count
      counting = receipts.group_by(&:flow_status)

      {
        contractCount: contract_count,
        receiptCount: receipts.size,
        sampleCount: sample_count,
        reportCountByStatus: report_count_by_status(counting),
        pendingTaskCount: bucket(counting, 'task_assignment', 'data_entry', 'review'),
        todayTestCount: today_test_count(receipts),
        qualifiedRateByMaterial: qualified_rate_by_material(receipts),
        reportOutputByStatus: report_output_by_status(receipts, counting),
        funnelByStage: funnel_by_stage(receipts, counting)
      }
    end