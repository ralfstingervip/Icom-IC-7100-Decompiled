; ============================================================================
; Function: sub_FFF287BA
; Address:  0xFFF287BA - 0xFFF28801 (size=71 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF1C00D (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF37FF2 (sub_FFF37FEA) [Code_Near_Call]
;   <- 0xFFF3BFDC (sub_FFF3BF6F) [Code_Near_Call]
;   <- 0xFFF3CDA6 (sub_FFF3CD9E) [Code_Near_Jump]
;   <- 0xFFF3F067 (sub_FFF3EFFB) [Code_Near_Call]
;   <- 0xFFF4C9A9 (sub_FFF4C985) [Code_Near_Call]
;   <- 0xFFF4CB48 (sub_FFF4CB2B) [Code_Near_Call]
;   <- 0xFFF4CBD1 (sub_FFF4CB7D) [Code_Near_Call]
;   <- 0xFFF4CC56 (sub_FFF4CBF0) [Code_Near_Jump]
;   <- 0xFFF4D67C (sub_FFF4D63D) [Code_Near_Jump]
;   <- 0xFFF56CE4 (sub_FFF56CD2) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF4D683 (sub_FFF4D683) [Code_Near_Call]
;   -> 0xFFF28801 (sub_FFF28801) [Code_Near_Call]
; ============================================================================

sub_FFF287BA:
  ; XREF IN: 0xFFF1C00D(Code_Near_Call), 0xFFF37FF2(Code_Near_Call), 0xFFF3BFDC(Code_Near_Call), 0xFFF3CDA6(Code_Near_Jump), 0xFFF3F067(Code_Near_Call), 0xFFF4C9A9(Code_Near_Call), 0xFFF4CB48(Code_Near_Call), 0xFFF4CBD1(Code_Near_Call), ... (+3)
  FFF287BA  FB3282B90000      mov.l   #byte_B982, r3  ; XREF OUT: 0x0000B982:byte_B982
  FFF287C0  5A34B105          movu.b  5B1h[r3], r4
  FFF287C4  6104              cmp     #0, r4
  FFF287C6  203A              beq.b   loc_FFF28800  ; XREF OUT: 0xFFF28800:loc_FFF28800
  FFF287C8  5F15              movu.w  r1, r5
  FFF287CA  755524            cmp     #24h, r5 ; '$'
  FFF287CD  2A33              bgt.b   loc_FFF28800  ; XREF OUT: 0xFFF28800:loc_FFF28800
  FFF287CF  05B44E02          bsr.a   sub_FFF4D683  ; XREF OUT: 0xFFF4D683:sub_FFF4D683
  FFF287D3  6101              cmp     #0, r1
  FFF287D5  2114              bne.b   loc_FFF287E9  ; XREF OUT: 0xFFF287E9:loc_FFF287E9
  FFF287D7  6602              mov.l   #0, r2
  FFF287D9  EF21              mov.l   r2, r1
  FFF287DB  392600            bsr.w   sub_FFF28801  ; XREF OUT: 0xFFF28801:sub_FFF28801
  FFF287DE  FB5205AF0000      mov.l   #byte_AF05, r5  ; XREF OUT: 0x0000AF05:byte_AF05
  FFF287E4  F15701            bset    #7, 1[r5].b
  FFF287E7  2E11              bra.b   loc_FFF287F8  ; XREF OUT: 0xFFF287F8:loc_FFF287F8
loc_FFF287E9:
  ; XREF IN: 0xFFF287D5(Code_Near_Jump)
  FFF287E9  FB5205AF0000      mov.l   #byte_AF05, r5  ; XREF OUT: 0x0000AF05:byte_AF05
  FFF287EF  F057              bset    #7, [r5].b
  FFF287F1  6612              mov.l   #1, r2
  FFF287F3  6601              mov.l   #0, r1
  FFF287F5  390C00            bsr.w   sub_FFF28801  ; XREF OUT: 0xFFF28801:sub_FFF28801
loc_FFF287F8:
  ; XREF IN: 0xFFF287E7(Code_Near_Jump)
  FFF287F8  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF287FE  F054              bset    #4, [r5].b
loc_FFF28800:
  ; XREF IN: 0xFFF287C6(Code_Near_Jump), 0xFFF287CD(Code_Near_Jump)
  FFF28800  02                rts
