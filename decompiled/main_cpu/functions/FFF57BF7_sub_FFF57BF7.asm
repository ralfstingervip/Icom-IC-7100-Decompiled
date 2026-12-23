; ============================================================================
; Function: sub_FFF57BF7
; Address:  0xFFF57BF7 - 0xFFF57C08 (size=17 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5BC84 (sub_FFF5BC41) [Code_Near_Call]
;   <- 0xFFF5C0F8 (sub_FFF5C0D7) [Code_Near_Call]
;   <- 0xFFF5C98C (sub_FFF5C7D2) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1B31B (sub_FFF1B31B) [Code_Near_Call]
; ============================================================================

sub_FFF57BF7:
  ; XREF IN: 0xFFF5BC84(Code_Near_Call), 0xFFF5C0F8(Code_Near_Call), 0xFFF5C98C(Code_Near_Call)
  FFF57BF7  052437FC          bsr.a   sub_FFF1B31B  ; XREF OUT: 0xFFF1B31B:sub_FFF1B31B
  FFF57BFB  6121              cmp     #2, r1
  FFF57BFD  14                beq.s   loc_FFF57C01  ; XREF OUT: 0xFFF57C01:loc_FFF57C01
  FFF57BFE  6131              cmp     #3, r1
  FFF57C00  1D                bne.s   loc_FFF57C05  ; XREF OUT: 0xFFF57C05:loc_FFF57C05
loc_FFF57C01:
  ; XREF IN: 0xFFF57BFD(Code_Near_Jump)
  FFF57C01  FB16FF            mov.l   #-1, r1
  FFF57C04  02                rts
loc_FFF57C05:
  ; XREF IN: 0xFFF57C00(Code_Near_Jump)
  FFF57C05  6611              mov.l   #1, r1
  FFF57C07  02                rts
