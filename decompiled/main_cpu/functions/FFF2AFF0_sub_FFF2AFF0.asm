; ============================================================================
; Function: sub_FFF2AFF0
; Address:  0xFFF2AFF0 - 0xFFF2B010 (size=32 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2AEC8 (sub_FFF2AE7B) [Code_Near_Call]
;   <- 0xFFF2B01F (sub_FFF2B010) [Code_Near_Jump]
;   <- 0xFFF2B249 (sub_FFF2B1FC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AAA0 (sub_FFF1AAA0) [Code_Near_Jump]
; ============================================================================

sub_FFF2AFF0:
  ; XREF IN: 0xFFF2AEC8(Code_Near_Call), 0xFFF2B01F(Code_Near_Jump), 0xFFF2B249(Code_Near_Call)
  FFF2AFF0  EF14              mov.l   r1, r4
  FFF2AFF2  5B21              movu.b  r2, r1
  FFF2AFF4  755164            cmp     #64h, r1 ; 'd'
  FFF2AFF7  2904              blt.b   loc_FFF2AFFB  ; XREF OUT: 0xFFF2AFFB:loc_FFF2AFFB
  FFF2AFF9  6604              mov.l   #0, r4
loc_FFF2AFFB:
  ; XREF IN: 0xFFF2AFF7(Code_Near_Jump)
  FFF2AFFB  5B45              movu.b  r4, r5
  FFF2AFFD  7112FF            add     #-1, r1, r2
  FFF2B000  63E5              mul     #0Eh, r5
  FFF2B002  FB12C8B90000      mov.l   #byte_B9C8, r1  ; XREF OUT: 0x0000B9C8:byte_B9C8
  FFF2B008  5B33              movu.b  r3, r3
  FFF2B00A  4B51              add     r5, r1
  FFF2B00C  0494FAFE          bra.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
