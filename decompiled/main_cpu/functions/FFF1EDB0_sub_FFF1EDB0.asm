; ============================================================================
; Function: sub_FFF1EDB0
; Address:  0xFFF1EDB0 - 0xFFF1EDBE (size=14 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF1ED5E (sub_FFF1ED5E) [Code_Near_Call]
;   -> 0xFFF1ED2E (sub_FFF1ED2E) [Code_Near_Call]
; ============================================================================

sub_FFF1EDB0:
  ; XREF IN: 0xFFF1ED9D(Data_Offset)
  FFF1EDB0  39AEFF            bsr.w   sub_FFF1ED5E  ; XREF OUT: 0xFFF1ED5E:sub_FFF1ED5E
  FFF1EDB3  6101              cmp     #0, r1
  FFF1EDB5  FCDB10            sceq.l  r1
  FFF1EDB8  3976FF            bsr.w   sub_FFF1ED2E  ; XREF OUT: 0xFFF1ED2E:sub_FFF1ED2E
  FFF1EDBB  6601              mov.l   #0, r1
  FFF1EDBD  02                rts
