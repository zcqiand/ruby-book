  # action 范围因 stage 而异：
  # - receiving/assigning/data-entry：{submit, return, withdraw}
  # - review/approve/issuance：{submit, return}
  # - archived：仅 submit（终态自转移，写 history 当 audit，语义按 submit 走 5.69）
  # WITHDRAW 仅在 receiving 阶段自转移。per-id try/catch：单条失败出 err 结果不整批 5xx。