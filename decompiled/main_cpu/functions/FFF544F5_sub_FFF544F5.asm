; ============================================================================
; Function: sub_FFF544F5
; Address:  0xFFF544F5 - 0xFFF5450A (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C7A8 (sub_FFF1C774) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF54F6F (sub_FFF54F6F) [Code_Near_Call]
;   -> 0xFFF5450E (sub_FFF5450E) [Code_Near_Call]
;   -> 0xFFF56582 (sub_FFF56582) [Code_Near_Jump]
; ============================================================================

sub_FFF544F5:
  ; XREF IN: 0xFFF1C7A8(Code_Near_Call)
  FFF544F5  5B11              movu.b  r1, r1
  FFF544F7  6101              cmp     #0, r1
  FFF544F9  18                bne.s   loc_FFF54501  ; XREF OUT: 0xFFF54501:loc_FFF54501
  FFF544FA  05750A00          bsr.a   sub_FFF54F6F  ; XREF OUT: 0xFFF54F6F:sub_FFF54F6F
  FFF544FE  391000            bsr.w   sub_FFF5450E  ; XREF OUT: 0xFFF5450E:sub_FFF5450E
loc_FFF54501:
  ; XREF IN: 0xFFF544F9(Code_Near_Jump)
  FFF54501  7542FF            mov.l   #-1, r2
  FFF54504  EF21              mov.l   r2, r1
  FFF54506  047C2000          bra.a   sub_FFF56582  ; XREF OUT: 0xFFF56582:sub_FFF56582
