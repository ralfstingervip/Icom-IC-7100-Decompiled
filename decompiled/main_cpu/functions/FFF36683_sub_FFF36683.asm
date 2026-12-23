; ============================================================================
; Function: sub_FFF36683
; Address:  0xFFF36683 - 0xFFF366B6 (size=51 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3F3C0 (sub_FFF3F28A) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3F6A2 (sub_FFF3F6A2) [Code_Near_Call]
;   -> 0xFFF04C68 (sub_FFF04C68) [Code_Near_Call]
; ============================================================================

sub_FFF36683:
  ; XREF IN: 0xFFF3F3C0(Code_Near_Call)
  FFF36683  7EA6              push.l  r6
  FFF36685  051D9000          bsr.a   sub_FFF3F6A2  ; XREF OUT: 0xFFF3F6A2:sub_FFF3F6A2
  FFF36689  6101              cmp     #0, r1
  FFF3668B  2128              bne.b   loc_FFF366B3  ; XREF OUT: 0xFFF366B3:loc_FFF366B3
  FFF3668D  FB52E9D50000      mov.l   #byte_D5E9, r5  ; XREF OUT: 0x0000D5E9:byte_D5E9
  FFF36693  5851              movu.b  [r5], r1
  FFF36695  FB62A0C10000      mov.l   #byte_C1A0, r6  ; XREF OUT: 0x0000C1A0:byte_C1A0
  FFF3669B  05CDE5FC          bsr.a   sub_FFF04C68  ; XREF OUT: 0xFFF04C68:sub_FFF04C68
  FFF3669F  4B16              add     r1, r6
  FFF366A1  FB5200D60000      mov.l   #byte_D600, r5  ; XREF OUT: 0x0000D600:byte_D600
  FFF366A7  C065              mov.b   [r6], [r5]
  FFF366A9  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF366AF  F055              bset    #5, [r5].b
  FFF366B1  F054              bset    #4, [r5].b
loc_FFF366B3:
  ; XREF IN: 0xFFF3668B(Code_Near_Jump)
  FFF366B3  3F6601            rtsd    #4, r6-r6
