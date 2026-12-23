; ============================================================================
; Function: sub_FFF36D8F
; Address:  0xFFF36D8F - 0xFFF36DC8 (size=57 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF36C5D (sub_FFF36C36) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF44799 (sub_FFF44799) [Code_Near_Call]
;   -> 0xFFF3F6B0 (sub_FFF3F6B0) [Code_Near_Call]
;   -> 0xFFF3ED23 (sub_FFF3ED23) [Code_Near_Call]
;   -> 0xFFF2ACBA (sub_FFF2ACBA) [Code_Near_Jump]
;   -> 0xFFF3F0DB (sub_FFF3F0DB) [Code_Near_Jump]
; ============================================================================

sub_FFF36D8F:
  ; XREF IN: 0xFFF36C5D(Code_Near_Call)
  FFF36D8F  050ADA00          bsr.a   sub_FFF44799  ; XREF OUT: 0xFFF44799:sub_FFF44799
  FFF36D93  051D8900          bsr.a   sub_FFF3F6B0  ; XREF OUT: 0xFFF3F6B0:sub_FFF3F6B0
  FFF36D97  FB52A4070000      mov.l   #byte_7A4, r5  ; XREF OUT: 0x000007A4:byte_7A4
  FFF36D9D  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF36DA3  A059              mov.l   r1, 4[r5]
  FFF36DA5  594534            movu.b  34h[r4], r5
  FFF36DA8  6865              shlr    #6, r5
  FFF36DAA  5B55              movu.b  r5, r5
  FFF36DAC  6115              cmp     #1, r5
  FFF36DAE  210E              bne.b   loc_FFF36DBC  ; XREF OUT: 0xFFF36DBC:loc_FFF36DBC
  FFF36DB0  6611              mov.l   #1, r1
  FFF36DB2  05717F00          bsr.a   sub_FFF3ED23  ; XREF OUT: 0xFFF3ED23:sub_FFF3ED23
  FFF36DB6  6611              mov.l   #1, r1
  FFF36DB8  04023FFF          bra.a   sub_FFF2ACBA  ; XREF OUT: 0xFFF2ACBA:sub_FFF2ACBA
loc_FFF36DBC:
  ; XREF IN: 0xFFF36DAE(Code_Near_Jump)
  FFF36DBC  6125              cmp     #2, r5
  FFF36DBE  19                bne.s   loc_FFF36DC7  ; XREF OUT: 0xFFF36DC7:loc_FFF36DC7
  FFF36DBF  6612              mov.l   #1, r2
  FFF36DC1  6601              mov.l   #0, r1
  FFF36DC3  04188300          bra.a   sub_FFF3F0DB  ; XREF OUT: 0xFFF3F0DB:sub_FFF3F0DB
loc_FFF36DC7:
  ; XREF IN: 0xFFF36DBE(Code_Near_Jump)
  FFF36DC7  02                rts
