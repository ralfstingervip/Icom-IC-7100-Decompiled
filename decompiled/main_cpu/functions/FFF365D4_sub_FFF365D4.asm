; ============================================================================
; Function: sub_FFF365D4
; Address:  0xFFF365D4 - 0xFFF3661F (size=75 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF440F6 (sub_FFF43FC3) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2165E (sub_FFF2165E) [Code_Near_Call]
; ============================================================================

sub_FFF365D4:
  ; XREF IN: 0xFFF440F6(Code_Near_Call)
  FFF365D4  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF365DA  F457              btst    #7, [r5].b
  FFF365DC  2142              bne.b   loc_FFF3661E  ; XREF OUT: 0xFFF3661E:loc_FFF3661E
  FFF365DE  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF365E4  B245              movu.b  8[r4], r5
  FFF365E6  64F5              and     #0Fh, r5
  FFF365E8  6185              cmp     #8, r5
  FFF365EA  2134              bne.b   loc_FFF3661E  ; XREF OUT: 0xFFF3661E:loc_FFF3661E
  FFF365EC  FB2274070000      mov.l   #byte_774, r2  ; XREF OUT: 0x00000774:byte_774
  FFF365F2  FB326C080000      mov.l   #byte_86C, r3  ; XREF OUT: 0x0000086C:byte_86C
  FFF365F8  E023              mov.l   [r2], [r3]
  FFF365FA  0564B0FE          bsr.a   sub_FFF2165E  ; XREF OUT: 0xFFF2165E:sub_FFF2165E
  FFF365FE  6101              cmp     #0, r1
  FFF36600  2016              beq.b   loc_FFF36616  ; XREF OUT: 0xFFF36616:loc_FFF36616
  FFF36602  FB326C080000      mov.l   #byte_86C, r3  ; XREF OUT: 0x0000086C:byte_86C
  FFF36608  EC35              mov.l   [r3], r5
  FFF3660A  FB2274070000      mov.l   #byte_774, r2  ; XREF OUT: 0x00000774:byte_774
  FFF36610  06492503          add     6[r2].w, r5
  FFF36614  E335              mov.l   r5, [r3]
loc_FFF36616:
  ; XREF IN: 0xFFF36600(Code_Near_Jump)
  FFF36616  FB52BFD60000      mov.l   #byte_D6BF, r5  ; XREF OUT: 0x0000D6BF:byte_D6BF
  FFF3661C  F057              bset    #7, [r5].b
loc_FFF3661E:
  ; XREF IN: 0xFFF365DC(Code_Near_Jump), 0xFFF365EA(Code_Near_Jump)
  FFF3661E  02                rts
