; ============================================================================
; Function: sub_80018A0
; Address:  0x080018A0 - 0x0800192A (size=138 bytes, chunks=1)
; Callers (1):
;   <- 0x08001BEE (sub_8001BDC) [Code_Near_Call]
; Callees (4):
;   -> 0x08001D00 (sub_8001D00) [Code_Near_Call]
;   -> 0x08001D00 (sub_8001D00) [Code_Near_Jump]
;   -> 0x08001D12 (sub_8001D12) [Code_Near_Call]
;   -> 0x08001D12 (sub_8001D12) [Code_Near_Jump]
; ============================================================================

sub_80018A0:
  ; XREF IN: 0x08001BEE(Code_Near_Call)
  080018A0  80B5              PUSH    {R7,LR}
  080018A2  4749              LDR     R1, =USART1_SR  ; XREF OUT: 0x080019C0:off_80019C0, 0x40013800:USART1_SR
  080018A4  8842              CMP     R0, R1
  080018A6  0BD1              BNE     loc_80018C0  ; XREF OUT: 0x080018C0:loc_80018C0
  080018A8  0121              MOVS    R1, #1
  080018AA  4FF48040          MOV.W   R0, #0x4000
  080018AE  00F027FA          BL      sub_8001D00  ; XREF OUT: 0x08001D00:sub_8001D00
  080018B2  0021              MOVS    R1, #0
  080018B4  4FF48040          MOV.W   R0, #0x4000
  080018B8  BDE80440          POP.W   {R2,LR}
  080018BC  00F020BA          B.W     sub_8001D00  ; XREF OUT: 0x08001D00:sub_8001D00
loc_80018C0:
  ; XREF IN: 0x080018A6(Code_Near_Jump)
  080018C0  4049              LDR     R1, =USART2_SR  ; XREF OUT: 0x080019C4:off_80019C4, 0x40004400:USART2_SR
  080018C2  8842              CMP     R0, R1
  080018C4  08D1              BNE     loc_80018D8  ; XREF OUT: 0x080018D8:loc_80018D8
  080018C6  0121              MOVS    R1, #1
  080018C8  4FF40030          MOV.W   R0, #0x20000
  080018CC  00F021FA          BL      sub_8001D12  ; XREF OUT: 0x08001D12:sub_8001D12
  080018D0  0021              MOVS    R1, #0
  080018D2  4FF40030          MOV.W   R0, #0x20000
  080018D6  24E0              B       loc_8001922  ; XREF OUT: 0x08001922:loc_8001922
loc_80018D8:
  ; XREF IN: 0x080018C4(Code_Near_Jump)
  080018D8  3B49              LDR     R1, =USART3_SR  ; XREF OUT: 0x080019C8:off_80019C8, 0x40004800:USART3_SR
  080018DA  8842              CMP     R0, R1
  080018DC  08D1              BNE     loc_80018F0  ; XREF OUT: 0x080018F0:loc_80018F0
  080018DE  0121              MOVS    R1, #1
  080018E0  4FF48020          MOV.W   R0, #0x40000
  080018E4  00F015FA          BL      sub_8001D12  ; XREF OUT: 0x08001D12:sub_8001D12
  080018E8  0021              MOVS    R1, #0
  080018EA  4FF48020          MOV.W   R0, #0x40000
  080018EE  18E0              B       loc_8001922  ; XREF OUT: 0x08001922:loc_8001922
loc_80018F0:
  ; XREF IN: 0x080018DC(Code_Near_Jump)
  080018F0  3649              LDR     R1, =UART4_SR  ; XREF OUT: 0x080019CC:off_80019CC, 0x40004C00:UART4_SR
  080018F2  8842              CMP     R0, R1
  080018F4  08D1              BNE     loc_8001908  ; XREF OUT: 0x08001908:loc_8001908
  080018F6  0121              MOVS    R1, #1
  080018F8  4FF40020          MOV.W   R0, #0x80000
  080018FC  00F009FA          BL      sub_8001D12  ; XREF OUT: 0x08001D12:sub_8001D12
  08001900  0021              MOVS    R1, #0
  08001902  4FF40020          MOV.W   R0, #0x80000
  08001906  0CE0              B       loc_8001922  ; XREF OUT: 0x08001922:loc_8001922
loc_8001908:
  ; XREF IN: 0x080018F4(Code_Near_Jump)
  08001908  3149              LDR     R1, =UART5_SR  ; XREF OUT: 0x080019D0:off_80019D0, 0x40005000:UART5_SR
  0800190A  8842              CMP     R0, R1
  0800190C  08D1              BNE     locret_8001920  ; XREF OUT: 0x08001920:locret_8001920
  0800190E  0121              MOVS    R1, #1
  08001910  4FF48010          MOV.W   R0, #0x100000
  08001914  00F0FDF9          BL      sub_8001D12  ; XREF OUT: 0x08001D12:sub_8001D12
  08001918  0021              MOVS    R1, #0
  0800191A  4FF48010          MOV.W   R0, #0x100000
  0800191E  00E0              B       loc_8001922  ; XREF OUT: 0x08001922:loc_8001922
locret_8001920:
  ; XREF IN: 0x0800190C(Code_Near_Jump)
  08001920  01BD              POP     {R0,PC}
loc_8001922:
  ; XREF IN: 0x080018D6(Code_Near_Jump), 0x080018EE(Code_Near_Jump), 0x08001906(Code_Near_Jump), 0x0800191E(Code_Near_Jump)
  08001922  BDE80440          POP.W   {R2,LR}
  08001926  00F0F4B9          B.W     sub_8001D12  ; XREF OUT: 0x08001D12:sub_8001D12
