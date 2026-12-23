; ============================================================================
; Function: sub_FFF193BA
; Address:  0xFFF193BA - 0xFFF193E0 (size=38 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BD2B (sub_FFF1B9B1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1938A (sub_FFF1938A) [Code_Near_Call]
; ============================================================================

sub_FFF193BA:
  ; XREF IN: 0xFFF1BD2B(Code_Near_Call)
  FFF193BA  39D0FF            bsr.w   sub_FFF1938A  ; XREF OUT: 0xFFF1938A:sub_FFF1938A
  FFF193BD  6642              mov.l   #4, r2
  FFF193BF  FB324C2D0000      mov.l   #byte_2D4C, r3  ; XREF OUT: 0x00002D4C:byte_2D4C
  FFF193C5  FB42D1D40000      mov.l   #byte_D4D1, r4  ; XREF OUT: 0x0000D4D1:byte_D4D1
loc_FFF193CB:
  ; XREF IN: 0xFFF193DD(Code_Near_Jump)
  FFF193CB  5845              movu.b  [r4], r5
  FFF193CD  D335              mov.w   r5, [r3]
  FFF193CF  B04D              movu.b  1[r4], r5
  FFF193D1  903D              mov.w   r5, 2[r3]
  FFF193D3  B0C5              movu.b  2[r4], r5
  FFF193D5  6234              add     #3, r4
  FFF193D7  90B5              mov.w   r5, 4[r3]
  FFF193D9  6263              add     #6, r3
  FFF193DB  6012              sub     #1, r2
  FFF193DD  21EE              bne.b   loc_FFF193CB  ; XREF OUT: 0xFFF193CB:loc_FFF193CB
  FFF193DF  02                rts
