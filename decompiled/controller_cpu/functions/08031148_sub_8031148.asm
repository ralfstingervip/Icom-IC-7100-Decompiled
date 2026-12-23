; ============================================================================
; Function: sub_8031148
; Address:  0x08031148 - 0x08031154 (size=12 bytes, chunks=1)
; Callers (1):
;   <- 0x08064396 (sub_8064390) [Code_Near_Call]
; ============================================================================

sub_8031148:
  ; XREF IN: 0x08064396(Code_Near_Call)
  08031148  1A48              LDR     R0, =byte_20001FB8  ; XREF OUT: 0x080311B4:off_80311B4, 0x20001FB8:byte_20001FB8
  0803114A  0021              MOVS    R1, #0
  0803114C  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001FB8:byte_20001FB8
  0803114E  1A48              LDR     R0, =byte_20001FB9  ; XREF OUT: 0x080311B8:off_80311B8, 0x20001FB9:byte_20001FB9
  08031150  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001FB9:byte_20001FB9
  08031152  7047              BX      LR
