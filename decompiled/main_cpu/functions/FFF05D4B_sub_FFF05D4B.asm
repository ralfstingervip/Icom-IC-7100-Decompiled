; ============================================================================
; Function: sub_FFF05D4B
; Address:  0xFFF05D4B - 0xFFF05D70 (size=37 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F7B2 (sub_FFF0F487) [Code_Near_Call]
; ============================================================================

sub_FFF05D4B:
  ; XREF IN: 0xFFF0F7B2(Code_Near_Call)
  FFF05D4B  FB52C2890000      mov.l   #byte_89C2, r5  ; XREF OUT: 0x000089C2:byte_89C2
  FFF05D51  6601              mov.l   #0, r1
  FFF05D53  F457              btst    #7, [r5].b
  FFF05D55  2018              beq.b   loc_FFF05D6D  ; XREF OUT: 0xFFF05D6D:loc_FFF05D6D
  FFF05D57  FB528475F9FF      mov.l   #unk_FFF97584, r5  ; XREF OUT: 0xFFF97584:unk_FFF97584
  FFF05D5D  FB329C020000      mov.l   #byte_29C, r3  ; XREF OUT: 0x0000029C:byte_29C
  FFF05D63  493507            add     7[r3], r5
  FFF05D66  F456              btst    #6, [r5].b
  FFF05D68  FCDB52            scgeu.l r5
  FFF05D6B  EF51              mov.l   r5, r1
loc_FFF05D6D:
  ; XREF IN: 0xFFF05D55(Code_Near_Jump)
  FFF05D6D  5B11              movu.b  r1, r1
  FFF05D6F  02                rts
