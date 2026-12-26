# 方案甲：参数表上加一列 jsonb 了事
change_table :inspection_parameters do |t|
  t.jsonb :interface_config, default: {}
end
# 一格装下「色度在界面上怎么摆」。代价立刻到账：
# 色度同时出现在两个录入界面时，这一格只装得下一份。