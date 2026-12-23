; ============================================================================
; Function: sub_FFF4EDE1
; Address:  0xFFF4EDE1 - 0xFFF4EE03 (size=34 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4ECD5 (sub_FFF4EBC0) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4547F (sub_FFF4547F) [Code_Near_Call]
;   -> 0xFFF45DB3 (sub_FFF45DB3) [Code_Near_Call]
;   -> 0xFFF44E23 (sub_FFF44E23) [Code_Near_Jump]
; ============================================================================

sub_FFF4EDE1:
  ; XREF IN: 0xFFF4ECD5(Code_Near_Call)
  FFF4EDE1  FB52E5E60000      mov.l   #byte_E6E5, r5  ; XREF OUT: 0x0000E6E5:byte_E6E5
  FFF4EDE7  F455              btst    #5, [r5].b
  FFF4EDE9  2019              beq.b   loc_FFF4EE02  ; XREF OUT: 0xFFF4EE02:loc_FFF4EE02
  FFF4EDEB  F05D              bclr    #5, [r5].b
  FFF4EDED  FB42CCE90000      mov.l   #byte_E9CC, r4  ; XREF OUT: 0x0000E9CC:byte_E9CC
  FFF4EDF3  F844D2            mov.b   #-2Eh, [r4]
  FFF4EDF6  058966FF          bsr.a   sub_FFF4547F  ; XREF OUT: 0xFFF4547F:sub_FFF4547F
  FFF4EDFA  05B96FFF          bsr.a   sub_FFF45DB3  ; XREF OUT: 0xFFF45DB3:sub_FFF45DB3
  FFF4EDFE  042560FF          bra.a   sub_FFF44E23  ; XREF OUT: 0xFFF44E23:sub_FFF44E23
loc_FFF4EE02:
  ; XREF IN: 0xFFF4EDE9(Code_Near_Jump)
  FFF4EE02  02                rts
