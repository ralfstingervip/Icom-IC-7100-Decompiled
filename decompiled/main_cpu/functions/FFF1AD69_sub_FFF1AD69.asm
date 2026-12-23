; ============================================================================
; Function: sub_FFF1AD69
; Address:  0xFFF1AD69 - 0xFFF1ADA0 (size=55 bytes, chunks=1)
; Callers (18):
;   <- 0xFFF21CD4 (sub_FFF21C64) [Code_Near_Call]
;   <- 0xFFF21CF8 (sub_FFF21C64) [Code_Near_Call]
;   <- 0xFFF2250F (sub_FFF223EC) [Code_Near_Call]
;   <- 0xFFF2252D (sub_FFF223EC) [Code_Near_Call]
;   <- 0xFFF242AF (sub_FFF2428F) [Code_Near_Call]
;   <- 0xFFF2CA82 (sub_FFF2CA39) [Code_Near_Call]
;   <- 0xFFF2CB0B (sub_FFF2CACF) [Code_Near_Call]
;   <- 0xFFF2CB49 (sub_FFF2CACF) [Code_Near_Call]
;   <- 0xFFF2CC37 (sub_FFF2CC2E) [Code_Near_Jump]
;   <- 0xFFF2CC43 (sub_FFF2CC3B) [Code_Near_Jump]
;   <- 0xFFF2CC5C (sub_FFF2CC47) [Code_Near_Call]
;   <- 0xFFF2CC97 (sub_FFF2CC47) [Code_Near_Call]
;   <- 0xFFF2CCAB (sub_FFF2CCA2) [Code_Near_Jump]
;   <- 0xFFF2CCB8 (sub_FFF2CCAF) [Code_Near_Jump]
;   <- 0xFFF2CE3A (sub_FFF2CE24) [Code_Near_Call]
;   <- 0xFFF4B385 (sub_FFF4B361) [Code_Near_Call]
;   <- 0xFFF4B3C2 (sub_FFF4B3A5) [Code_Near_Call]
;   <- 0xFFF567A0 (sub_FFF5677A) [Code_Near_Call]
; ============================================================================

sub_FFF1AD69:
  ; XREF IN: 0xFFF21CD4(Code_Near_Call), 0xFFF21CF8(Code_Near_Call), 0xFFF2250F(Code_Near_Call), 0xFFF2252D(Code_Near_Call), 0xFFF242AF(Code_Near_Call), 0xFFF2CA82(Code_Near_Call), 0xFFF2CB0B(Code_Near_Call), 0xFFF2CB49(Code_Near_Call), ... (+10)
  FFF1AD69  5B11              movu.b  r1, r1
  FFF1AD6B  5B22              movu.b  r2, r2
  FFF1AD6D  5B33              movu.b  r3, r3
  FFF1AD6F  EF15              mov.l   r1, r5
  FFF1AD71  6104              cmp     #0, r4
  FFF1AD73  2017              beq.b   loc_FFF1AD8A  ; XREF OUT: 0xFFF1AD8A:loc_FFF1AD8A
  FFF1AD75  6211              add     #1, r1
  FFF1AD77  5B11              movu.b  r1, r1
  FFF1AD79  4751              cmp     r5, r1
  FFF1AD7B  2906              blt.b   loc_FFF1AD81  ; XREF OUT: 0xFFF1AD81:loc_FFF1AD81
  FFF1AD7D  4731              cmp     r3, r1
  FFF1AD7F  2B04              ble.b   loc_FFF1AD83  ; XREF OUT: 0xFFF1AD83:loc_FFF1AD83
loc_FFF1AD81:
  ; XREF IN: 0xFFF1AD7B(Code_Near_Jump)
  FFF1AD81  EF31              mov.l   r3, r1
loc_FFF1AD83:
  ; XREF IN: 0xFFF1AD7F(Code_Near_Jump)
  FFF1AD83  5B11              movu.b  r1, r1
  FFF1AD85  FC1321            max     r2, r1
  FFF1AD88  2E15              bra.b   loc_FFF1AD9D  ; XREF OUT: 0xFFF1AD9D:loc_FFF1AD9D
loc_FFF1AD8A:
  ; XREF IN: 0xFFF1AD73(Code_Near_Jump)
  FFF1AD8A  6011              sub     #1, r1
  FFF1AD8C  5B11              movu.b  r1, r1
  FFF1AD8E  4751              cmp     r5, r1
  FFF1AD90  2A06              bgt.b   loc_FFF1AD96  ; XREF OUT: 0xFFF1AD96:loc_FFF1AD96
  FFF1AD92  4721              cmp     r2, r1
  FFF1AD94  2804              bge.b   loc_FFF1AD98  ; XREF OUT: 0xFFF1AD98:loc_FFF1AD98
loc_FFF1AD96:
  ; XREF IN: 0xFFF1AD90(Code_Near_Jump)
  FFF1AD96  EF21              mov.l   r2, r1
loc_FFF1AD98:
  ; XREF IN: 0xFFF1AD94(Code_Near_Jump)
  FFF1AD98  5B11              movu.b  r1, r1
  FFF1AD9A  FC1731            min     r3, r1
loc_FFF1AD9D:
  ; XREF IN: 0xFFF1AD88(Code_Near_Jump)
  FFF1AD9D  5B11              movu.b  r1, r1
  FFF1AD9F  02                rts
