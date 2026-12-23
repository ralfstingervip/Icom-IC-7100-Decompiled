; ============================================================================
; Function: sub_FFF42681
; Address:  0xFFF42681 - 0xFFF42697 (size=22 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF28D65 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F0A (sub_FFF28ED0) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF04EE7 (sub_FFF04EE7) [Code_Near_Call]
;   -> 0xFFF4266D (sub_FFF4265D) [Code_Near_Jump]
; ============================================================================

sub_FFF42681:
  ; XREF IN: 0xFFF28D65(Code_Near_Call), 0xFFF28F0A(Code_Near_Call)
  FFF42681  056628FC          bsr.a   sub_FFF04EE7  ; XREF OUT: 0xFFF04EE7:sub_FFF04EE7
  FFF42685  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF4268B  F457              btst    #7, [r5].b
  FFF4268D  11                beq.s   loc_FFF42696  ; XREF OUT: 0xFFF42696:loc_FFF42696
  FFF4268E  F456              btst    #6, [r5].b
  FFF42690  FCDB52            scgeu.l r5
  FFF42693  1B                bne.s   loc_FFF42696  ; XREF OUT: 0xFFF42696:loc_FFF42696
  FFF42694  2ED9              bra.b   loc_FFF4266D  ; XREF OUT: 0xFFF4266D:loc_FFF4266D
loc_FFF42696:
  ; XREF IN: 0xFFF4268D(Code_Near_Jump), 0xFFF42693(Code_Near_Jump)
  FFF42696  02                rts
