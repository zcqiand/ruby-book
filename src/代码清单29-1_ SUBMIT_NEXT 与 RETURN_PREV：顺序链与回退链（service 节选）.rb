    SUBMIT_NEXT = {
      'receiving' => 'task_assignment', 'task_assignment' => 'data_entry',
      'data_entry' => 'review', 'review' => 'approval', 'approval' => 'issuance',
      'issuance' => 'archived'
    }.freeze
    RETURN_PREV = {
      'task_assignment' => 'receiving', 'data_entry' => 'task_assignment',
      'review' => 'data_entry', 'approval' => 'review', 'issuance' => 'approval',
      'archived' => 'issuance'
    }.freeze