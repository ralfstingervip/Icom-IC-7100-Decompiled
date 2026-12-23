; ============================================================================
; Function: sub_FFF22835
; Address:  0xFFF22835 - 0xFFF2283B (size=6 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF22808 (sub_FFF22762) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF226EA (sub_FFF226EA) [Code_Near_Call]
; ============================================================================

sub_FFF22835:
  ; XREF IN: 0xFFF22808(Code_Near_Call), 0xFFF227F7(Data_Offset)
  FFF22835  39B5FE            bsr.w   sub_FFF226EA  ; XREF OUT: 0xFFF226EA:sub_FFF226EA
  FFF22838  6601              mov.l   #0, r1
  FFF2283A  02                rts
