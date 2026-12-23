; ============================================================================
; Function: sub_FFF660DD
; Address:  0xFFF660DD - 0xFFF660F7 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6BCC6 (sub_FFF6BCC6) [Code_Near_Jump]
; ============================================================================

sub_FFF660DD:
  ; XREF IN: 0xFFF6BCC6(Code_Near_Jump)
  FFF660DD  FB42B81A0000      mov.l   #byte_1AB8, r4  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF660E3  B04D              movu.b  1[r4], r5
  FFF660E5  6115              cmp     #1, r5
  FFF660E7  200F              beq.b   loc_FFF660F6  ; XREF OUT: 0xFFF660F6:loc_FFF660F6
  FFF660E9  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF660EF  F056              bset    #6, [r5].b
  FFF660F1  F054              bset    #4, [r5].b
  FFF660F3  3C4101            mov.b   #1, 1[r4]
loc_FFF660F6:
  ; XREF IN: 0xFFF660E7(Code_Near_Jump)
  FFF660F6  02                rts
