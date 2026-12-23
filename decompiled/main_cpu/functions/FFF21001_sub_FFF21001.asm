; ============================================================================
; Function: sub_FFF21001
; Address:  0xFFF21001 - 0xFFF2103B (size=58 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF20F77 (sub_FFF20F77) [Code_Near_Call]
;   -> 0xFFF20F9F (sub_FFF20F9F) [Code_Near_Call]
;   -> 0xFFF20F3B (sub_FFF20F3B) [Code_Near_Call]
; ============================================================================

sub_FFF21001:
  ; XREF IN: 0xFFF21072(Data_Offset)
  FFF21001  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF21007  B64D              movu.b  19h[r4], r5
  FFF21009  6105              cmp     #0, r5
  FFF2100B  2118              bne.b   loc_FFF21023  ; XREF OUT: 0xFFF21023:loc_FFF21023
  FFF2100D  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF21013  F454              btst    #4, [r5].b
  FFF21015  FCDB52            scgeu.l r5
  FFF21018  FD74D501          xor     #1, r5
  FFF2101C  EF51              mov.l   r5, r1
  FFF2101E  3959FF            bsr.w   sub_FFF20F77  ; XREF OUT: 0xFFF20F77:sub_FFF20F77
  FFF21021  2E14              bra.b   loc_FFF21035  ; XREF OUT: 0xFFF21035:loc_FFF21035
loc_FFF21023:
  ; XREF IN: 0xFFF2100B(Code_Near_Jump)
  FFF21023  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF21029  F453              btst    #3, [r5].b
  FFF2102B  FCDB12            scgeu.l r1
  FFF2102E  FD74D101          xor     #1, r1
  FFF21032  396DFF            bsr.w   sub_FFF20F9F  ; XREF OUT: 0xFFF20F9F:sub_FFF20F9F
loc_FFF21035:
  ; XREF IN: 0xFFF21021(Code_Near_Jump)
  FFF21035  3906FF            bsr.w   sub_FFF20F3B  ; XREF OUT: 0xFFF20F3B:sub_FFF20F3B
  FFF21038  6641              mov.l   #4, r1
  FFF2103A  02                rts
