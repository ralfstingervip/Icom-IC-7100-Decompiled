; ============================================================================
; Function: sub_FFF7B493
; Address:  0xFFF7B493 - 0xFFF7B4D3 (size=64 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7B4F0 (sub_FFF7B4D3) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF7C1D4 (sub_FFF7C1D4) [Code_Near_Call]
;   -> 0xFFF7B4D3 (sub_FFF7B4D3) [Code_Near_Call]
;   -> 0xFFF7C451 (sub_FFF7C451) [Code_Near_Call]
; ============================================================================

sub_FFF7B493:
  ; XREF IN: 0xFFF7B4F0(Code_Near_Call)
  FFF7B493  6080              sub     #8, sp
  FFF7B495  E302              mov.l   r2, 8+var_8[sp]
  FFF7B497  A009              mov.l   r1, 8+var_4[sp]
  FFF7B499  EC05              mov.l   8+var_8[sp], r5
  FFF7B49B  FB420000F07F      mov.l   #7FF00000h, r4
  FFF7B4A1  5345              and     r4, r5
  FFF7B4A3  4745              cmp     r4, r5
  FFF7B4A5  201F              beq.b   loc_FFF7B4C4  ; XREF OUT: 0xFFF7B4C4:loc_FFF7B4C4
  FFF7B4A7  EC02              mov.l   8+var_8[sp], r2
  FFF7B4A9  A809              mov.l   8+var_4[sp], r1
  FFF7B4AB  FB32182D4454      mov.l   #54442D18h, r3
  FFF7B4B1  FB42FB211940      mov.l   #401921FBh, r4
  FFF7B4B7  051D0D00          bsr.a   sub_FFF7C1D4  ; XREF OUT: 0xFFF7C1D4:sub_FFF7C1D4
  FFF7B4BB  E302              mov.l   r2, 8+var_8[sp]
  FFF7B4BD  A009              mov.l   r1, 8+var_4[sp]
  FFF7B4BF  391400            bsr.w   sub_FFF7B4D3  ; XREF OUT: 0xFFF7B4D3:sub_FFF7B4D3
  FFF7B4C2  6702              rtsd    #2
loc_FFF7B4C4:
  ; XREF IN: 0xFFF7B4A5(Code_Near_Jump)
  FFF7B4C4  FB420C2C0000      mov.l   #byte_2C0C, r4  ; XREF OUT: 0x00002C0C:byte_2C0C
  FFF7B4CA  F84621            mov.l   #21h, [r4] ; '!'
  FFF7B4CD  05840F00          bsr.a   sub_FFF7C451  ; XREF OUT: 0xFFF7C451:sub_FFF7C451
  FFF7B4D1  6702              rtsd    #2
