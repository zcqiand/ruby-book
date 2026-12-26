resources :receipts do
  resources :samples do        # 生成 /receipts/:receipt_id/samples
    resources :test_records    # 默认生成 /receipts/:receipt_id/samples/:sample_id/test_records（按下划线生成；连字符路径需 path: 'test-records'）
  end
end