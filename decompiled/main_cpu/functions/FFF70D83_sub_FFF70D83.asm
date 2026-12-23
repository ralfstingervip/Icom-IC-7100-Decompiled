; ============================================================================
; Function: sub_FFF70D83
; Address:  0xFFF70D83 - 0xFFF70DB3 (size=48 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF70D51 (sub_FFF70CA4) [Code_Near_Call]
;   <- 0xFFF70E50 (sub_FFF70DE3) [Code_Near_Call]
; ============================================================================

sub_FFF70D83:
  ; XREF IN: 0xFFF70D51(Code_Near_Call), 0xFFF70E50(Code_Near_Call)
  FFF70D83  6604              mov.l   #0, r4
  FFF70D85  FB3E05C008        mov.l   #byte_8C005, r3  ; XREF OUT: 0x0008C005:byte_8C005
  FFF70D8A  F53640            btst    #6, 40h[r3].b
  FFF70D8D  FCDB52            scgeu.l r5
  FFF70D90  6115              cmp     #1, r5
  FFF70D92  1B                bne.s   loc_FFF70D95  ; XREF OUT: 0xFFF70D95:loc_FFF70D95
  FFF70D93  6614              mov.l   #1, r4
loc_FFF70D95:
  ; XREF IN: 0xFFF70D92(Code_Near_Jump)
  FFF70D95  F53640            btst    #6, 40h[r3].b
  FFF70D98  FCDB52            scgeu.l r5
  FFF70D9B  6115              cmp     #1, r5
  FFF70D9D  1B                bne.s   loc_FFF70DA0  ; XREF OUT: 0xFFF70DA0:loc_FFF70DA0
  FFF70D9E  6214              add     #1, r4
loc_FFF70DA0:
  ; XREF IN: 0xFFF70D9D(Code_Near_Jump)
  FFF70DA0  F53640            btst    #6, 40h[r3].b
  FFF70DA3  FCDB52            scgeu.l r5
  FFF70DA6  6115              cmp     #1, r5
  FFF70DA8  1B                bne.s   loc_FFF70DAB  ; XREF OUT: 0xFFF70DAB:loc_FFF70DAB
  FFF70DA9  6214              add     #1, r4
loc_FFF70DAB:
  ; XREF IN: 0xFFF70DA8(Code_Near_Jump)
  FFF70DAB  5B44              movu.b  r4, r4
  FFF70DAD  6124              cmp     #2, r4
  FFF70DAF  FCDB18            scge.l  r1
  FFF70DB2  02                rts
