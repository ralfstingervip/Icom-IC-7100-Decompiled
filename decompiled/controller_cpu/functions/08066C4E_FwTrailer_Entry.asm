; ============================================================================
; Function: FwTrailer_Entry
; Address:  0x08066C4E - 0x08066C58 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0x0800163C (sub_80015B8) [Code_Near_Call]
; Callees (1):
;   -> 0x08033114 (sub_8033114) [Code_Near_Jump]
; ============================================================================

FwTrailer_Entry:
  ; XREF IN: 0x0800163C(Code_Near_Call), 0x080BF7FC(Data_Offset)
  08066C4E  0D48              LDR     R0, =SCB_VTOR  ; XREF OUT: 0x08066C84:off_8066C84, 0xE000ED08:SCB_VTOR
  08066C50  0D49              LDR     R1, =App_VectorTable  ; XREF OUT: 0x08004000:App_VectorTable, 0x08066C88:off_8066C88
  08066C52  0160              STR     R1, [R0]  ; XREF OUT: 0xE000ED08:SCB_VTOR
  08066C54  CCF75EBA          B.W     sub_8033114  ; XREF OUT: 0x08033114:sub_8033114
