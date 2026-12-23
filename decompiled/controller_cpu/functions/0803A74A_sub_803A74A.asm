; ============================================================================
; Function: sub_803A74A
; Address:  0x0803A74A - 0x0803A76A (size=32 bytes, chunks=1)
; Callers (73):
;   <- 0x080376CA (sub_8036142) [Code_Near_Call]
;   <- 0x08039698 (sub_8036142) [Code_Near_Call]
;   <- 0x080396D8 (sub_8036142) [Code_Near_Call]
;   <- 0x0803983A (sub_8036142) [Code_Near_Call]
;   <- 0x0803A8FC (sub_803A8E2) [Code_Near_Call]
;   <- 0x0803AB1A (sub_803AA9A) [Code_Near_Jump]
;   <- 0x0803B328 (sub_803B280) [Code_Near_Call]
;   <- 0x0803B3A4 (sub_803B380) [Code_Near_Call]
;   <- 0x0803B3D4 (sub_803B380) [Code_Near_Call]
;   <- 0x0803B420 (sub_803B380) [Code_Near_Call]
;   <- 0x0803B458 (sub_803B380) [Code_Near_Call]
;   <- 0x0803B486 (sub_803B380) [Code_Near_Call]
;   <- 0x0803B4CC (sub_803B494) [Code_Near_Call]
;   <- 0x0803B4F6 (sub_803B494) [Code_Near_Call]
;   <- 0x0803B542 (sub_803B494) [Code_Near_Call]
;   <- 0x0803B57A (sub_803B494) [Code_Near_Call]
;   <- 0x0803B5D4 (sub_803B494) [Code_Near_Call]
;   <- 0x0803B622 (sub_803B494) [Code_Near_Call]
;   <- 0x0803B67E (sub_803B494) [Code_Near_Call]
;   <- 0x0803B6CC (sub_803B494) [Code_Near_Call]
;   <- 0x0803B728 (sub_803B494) [Code_Near_Call]
;   <- 0x0803B78A (sub_803B494) [Code_Near_Call]
;   <- 0x0803B7FC (sub_803B494) [Code_Near_Call]
;   <- 0x0803B854 (sub_803B494) [Code_Near_Call]
;   <- 0x0803B898 (sub_803B494) [Code_Near_Call]
;   <- 0x0803B8C4 (sub_803B494) [Code_Near_Call]
;   <- 0x0803B914 (sub_803B494) [Code_Near_Call]
;   <- 0x0803B94A (sub_803B494) [Code_Near_Call]
;   <- 0x0803B998 (sub_803B494) [Code_Near_Call]
;   <- 0x0803C092 (sub_803C078) [Code_Near_Call]
;   <- 0x0803CABE (sub_803CA42) [Code_Near_Call]
;   <- 0x0803CAE8 (sub_803CA42) [Code_Near_Call]
;   <- 0x0803D374 (sub_803D34C) [Code_Near_Call]
;   <- 0x0803D3BC (sub_803D34C) [Code_Near_Call]
;   <- 0x0803D51E (sub_803D34C) [Code_Near_Call]
;   <- 0x0803D648 (sub_803D34C) [Code_Near_Call]
;   <- 0x0803D6E0 (sub_803D6B8) [Code_Near_Call]
;   <- 0x0803D72A (sub_803D6B8) [Code_Near_Call]
;   <- 0x0803D812 (sub_803D6B8) [Code_Near_Call]
;   <- 0x0803DA50 (sub_803D6B8) [Code_Near_Call]
;   <- 0x0803E16A (sub_803E128) [Code_Near_Call]
;   <- 0x0803E18E (sub_803E128) [Code_Near_Call]
;   <- 0x08041182 (sub_80410E0) [Code_Near_Call]
;   <- 0x080418FE (sub_8041890) [Code_Near_Call]
;   <- 0x0804196E (sub_804192E) [Code_Near_Call]
;   <- 0x0804319A (sub_8043126) [Code_Near_Call]
;   <- 0x080432FC (sub_80432BE) [Code_Near_Call]
;   <- 0x0805910A (sub_8058FD8) [Code_Near_Call]
;   <- 0x08059412 (sub_80592D0) [Code_Near_Call]
;   <- 0x08059534 (sub_80592D0) [Code_Near_Call]
;   ... (23 more callers)
; Callees (1):
;   -> 0x08004596 (sub_8004596) [Code_Near_Jump]
; ============================================================================

sub_803A74A:
  ; XREF IN: 0x080376CA(Code_Near_Call), 0x08039698(Code_Near_Call), 0x080396D8(Code_Near_Call), 0x0803983A(Code_Near_Call), 0x0803A8FC(Code_Near_Call), 0x0803AB1A(Code_Near_Jump), 0x0803B328(Code_Near_Call), 0x0803B3A4(Code_Near_Call), ... (+65)
  0803A74A  18B4              PUSH    {R3,R4}
  0803A74C  0C46              MOV     R4, R1
  0803A74E  0028              CMP     R0, #0
  0803A750  18BF              IT NE
  0803A752  002C              CMPNE   R4, #0
  0803A754  07D0              BEQ     loc_803A766  ; XREF OUT: 0x0803A766:loc_803A766
  0803A756  1346              MOV     R3, R2
  0803A758  4278              LDRB    R2, [R0,#1]
  0803A75A  0178              LDRB    R1, [R0]
  0803A75C  2068              LDR     R0, [R4]
  0803A75E  01B0              ADD     SP, SP, #4
  0803A760  10BC              POP     {R4}
  0803A762  C9F718BF          B.W     sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
loc_803A766:
  ; XREF IN: 0x0803A754(Code_Near_Jump)
  0803A766  11BC              POP     {R0,R4}
  0803A768  7047              BX      LR
