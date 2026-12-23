; ============================================================================
; Function: sub_FFF05D26
; Address:  0xFFF05D26 - 0xFFF05D4B (size=37 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0F4F9 (sub_FFF0F487) [Code_Near_Call]
;   <- 0xFFF10916 (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF1DEDE (sub_FFF1DECF) [Code_Near_Call]
; ============================================================================

sub_FFF05D26:
  ; XREF IN: 0xFFF0F4F9(Code_Near_Call), 0xFFF10916(Code_Near_Call), 0xFFF1DEDE(Code_Near_Call)
  FFF05D26  FB52C2890000      mov.l   #byte_89C2, r5  ; XREF OUT: 0x000089C2:byte_89C2
  FFF05D2C  6601              mov.l   #0, r1
  FFF05D2E  F457              btst    #7, [r5].b
  FFF05D30  2018              beq.b   loc_FFF05D48  ; XREF OUT: 0xFFF05D48:loc_FFF05D48
  FFF05D32  FB528475F9FF      mov.l   #unk_FFF97584, r5  ; XREF OUT: 0xFFF97584:unk_FFF97584
  FFF05D38  FB329C020000      mov.l   #byte_29C, r3  ; XREF OUT: 0x0000029C:byte_29C
  FFF05D3E  493507            add     7[r3], r5
  FFF05D41  F457              btst    #7, [r5].b
  FFF05D43  FCDB52            scgeu.l r5
  FFF05D46  EF51              mov.l   r5, r1
loc_FFF05D48:
  ; XREF IN: 0xFFF05D30(Code_Near_Jump)
  FFF05D48  5B11              movu.b  r1, r1
  FFF05D4A  02                rts
