; ============================================================================
; Function: sub_FFF7B349
; Address:  0xFFF7B349 - 0xFFF7B389 (size=64 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7B3A6 (sub_FFF7B389) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF7C1D4 (sub_FFF7C1D4) [Code_Near_Call]
;   -> 0xFFF7B389 (sub_FFF7B389) [Code_Near_Call]
;   -> 0xFFF7C451 (sub_FFF7C451) [Code_Near_Call]
; ============================================================================

sub_FFF7B349:
  ; XREF IN: 0xFFF7B3A6(Code_Near_Call)
  FFF7B349  6080              sub     #8, sp
  FFF7B34B  E302              mov.l   r2, 8+var_8[sp]
  FFF7B34D  A009              mov.l   r1, 8+var_4[sp]
  FFF7B34F  EC05              mov.l   8+var_8[sp], r5
  FFF7B351  FB420000F07F      mov.l   #7FF00000h, r4
  FFF7B357  5345              and     r4, r5
  FFF7B359  4745              cmp     r4, r5
  FFF7B35B  201F              beq.b   loc_FFF7B37A  ; XREF OUT: 0xFFF7B37A:loc_FFF7B37A
  FFF7B35D  EC02              mov.l   8+var_8[sp], r2
  FFF7B35F  A809              mov.l   8+var_4[sp], r1
  FFF7B361  FB32182D4454      mov.l   #54442D18h, r3
  FFF7B367  FB42FB211940      mov.l   #401921FBh, r4
  FFF7B36D  05670E00          bsr.a   sub_FFF7C1D4  ; XREF OUT: 0xFFF7C1D4:sub_FFF7C1D4
  FFF7B371  E302              mov.l   r2, 8+var_8[sp]
  FFF7B373  A009              mov.l   r1, 8+var_4[sp]
  FFF7B375  391400            bsr.w   sub_FFF7B389  ; XREF OUT: 0xFFF7B389:sub_FFF7B389
  FFF7B378  6702              rtsd    #2
loc_FFF7B37A:
  ; XREF IN: 0xFFF7B35B(Code_Near_Jump)
  FFF7B37A  FB420C2C0000      mov.l   #byte_2C0C, r4  ; XREF OUT: 0x00002C0C:byte_2C0C
  FFF7B380  F84621            mov.l   #21h, [r4] ; '!'
  FFF7B383  05CE1000          bsr.a   sub_FFF7C451  ; XREF OUT: 0xFFF7C451:sub_FFF7C451
  FFF7B387  6702              rtsd    #2
