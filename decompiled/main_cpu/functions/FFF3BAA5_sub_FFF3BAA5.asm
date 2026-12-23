; ============================================================================
; Function: sub_FFF3BAA5
; Address:  0xFFF3BAA5 - 0xFFF3BAC5 (size=32 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0949E (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF3BADE (sub_FFF3BAC5) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Jump]
; ============================================================================

sub_FFF3BAA5:
  ; XREF IN: 0xFFF0949E(Code_Near_Call), 0xFFF3BADE(Code_Near_Jump)
  FFF3BAA5  FB52B8C40000      mov.l   #byte_C4B8, r5  ; XREF OUT: 0x0000C4B8:byte_C4B8
  FFF3BAAB  5D5478            movu.w  0F0h[r5], r4
  FFF3BAAE  FB5228340000      mov.l   #byte_3428, r5  ; XREF OUT: 0x00003428:byte_3428
  FFF3BAB4  D354              mov.w   r4, [r5]
  FFF3BAB6  FB422A340000      mov.l   #byte_342A, r4  ; XREF OUT: 0x0000342A:byte_342A
  FFF3BABC  F84503            mov.w   #3, [r4]
  FFF3BABF  6611              mov.l   #1, r1
  FFF3BAC1  04ECFDFE          bra.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
