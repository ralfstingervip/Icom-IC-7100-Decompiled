; ============================================================================
; Function: sub_FFF53180
; Address:  0xFFF53180 - 0xFFF53198 (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF38BAA (sub_FFF38BA6) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4D470 (sub_FFF4D470) [Code_Near_Call]
;   -> 0xFFF4D5B4 (sub_FFF4D5B4) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Jump]
; ============================================================================

sub_FFF53180:
  ; XREF IN: 0xFFF38BAA(Code_Near_Call)
  FFF53180  FB4262EB0000      mov.l   #byte_EB62, r4  ; XREF OUT: 0x0000EB62:byte_EB62
  FFF53186  5845              movu.b  [r4], r5
  FFF53188  6105              cmp     #0, r5
  FFF5318A  1E                bne.s   loc_FFF53190  ; XREF OUT: 0xFFF53190:loc_FFF53190
  FFF5318B  05E5A2FF          bsr.a   sub_FFF4D470  ; XREF OUT: 0xFFF4D470:sub_FFF4D470
  FFF5318F  0D                bra.s   loc_FFF53194  ; XREF OUT: 0xFFF53194:loc_FFF53194
loc_FFF53190:
  ; XREF IN: 0xFFF5318A(Code_Near_Jump)
  FFF53190  0524A4FF          bsr.a   sub_FFF4D5B4  ; XREF OUT: 0xFFF4D5B4:sub_FFF4D5B4
loc_FFF53194:
  ; XREF IN: 0xFFF5318F(Code_Near_Jump)
  FFF53194  04DB8DFE          bra.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
