; ============================================================================
; Function: sub_FFF20FC7
; Address:  0xFFF20FC7 - 0xFFF21001 (size=58 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF20F77 (sub_FFF20F77) [Code_Near_Call]
;   -> 0xFFF20F9F (sub_FFF20F9F) [Code_Near_Call]
;   -> 0xFFF20F3B (sub_FFF20F3B) [Code_Near_Call]
; ============================================================================

sub_FFF20FC7:
  ; XREF IN: 0xFFF21086(Data_Offset)
  FFF20FC7  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF20FCD  B64D              movu.b  19h[r4], r5
  FFF20FCF  6105              cmp     #0, r5
  FFF20FD1  2118              bne.b   loc_FFF20FE9  ; XREF OUT: 0xFFF20FE9:loc_FFF20FE9
  FFF20FD3  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF20FD9  F454              btst    #4, [r5].b
  FFF20FDB  FCDB52            scgeu.l r5
  FFF20FDE  FD74D501          xor     #1, r5
  FFF20FE2  EF51              mov.l   r5, r1
  FFF20FE4  3993FF            bsr.w   sub_FFF20F77  ; XREF OUT: 0xFFF20F77:sub_FFF20F77
  FFF20FE7  2E14              bra.b   loc_FFF20FFB  ; XREF OUT: 0xFFF20FFB:loc_FFF20FFB
loc_FFF20FE9:
  ; XREF IN: 0xFFF20FD1(Code_Near_Jump)
  FFF20FE9  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF20FEF  F453              btst    #3, [r5].b
  FFF20FF1  FCDB12            scgeu.l r1
  FFF20FF4  FD74D101          xor     #1, r1
  FFF20FF8  39A7FF            bsr.w   sub_FFF20F9F  ; XREF OUT: 0xFFF20F9F:sub_FFF20F9F
loc_FFF20FFB:
  ; XREF IN: 0xFFF20FE7(Code_Near_Jump)
  FFF20FFB  3940FF            bsr.w   sub_FFF20F3B  ; XREF OUT: 0xFFF20F3B:sub_FFF20F3B
  FFF20FFE  6601              mov.l   #0, r1
  FFF21000  02                rts
