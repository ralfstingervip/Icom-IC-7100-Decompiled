; ============================================================================
; Function: sub_FFF03CE4
; Address:  0xFFF03CE4 - 0xFFF03CEC (size=8 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF03CFA (sub_FFF03CF4) [Code_Near_Call]
;   <- 0xFFF19356 (sub_FFF19352) [Code_Near_Call]
; ============================================================================

sub_FFF03CE4:
  ; XREF IN: 0xFFF03CFA(Code_Near_Call), 0xFFF19356(Code_Near_Call)
  FFF03CE4  FB5E408008        mov.l   #byte_88040, r5  ; XREF OUT: 0x00088040:byte_88040
  FFF03CE9  5C51              movu.w  [r5], r1
  FFF03CEB  02                rts
