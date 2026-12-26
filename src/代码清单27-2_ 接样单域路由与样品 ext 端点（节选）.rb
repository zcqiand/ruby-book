    # tag: receipts（接样单 + 7 态流程 act 端点）
    get    '/receipts', to: 'receipts#list_receipts'
    post   '/receipts', to: 'receipts#create_receipt'
    get    '/receipts/:id', to: 'receipts#get_receipt'
    put    '/receipts/:id', to: 'receipts#update_receipt'
    delete '/receipts/:id', to: 'receipts#delete_receipt'
    get    '/receipts/:id/history', to: 'receipts#get_receipt_history'
    put    '/receipts/:id/task', to: 'receipts#assign_task'
    # ...（7 条按阶段挂牌的 act 端点从略，第29章再会）...

    # tag: samples（节选）
    put    '/samples/:id/ext', to: 'samples#update_sample_ext'