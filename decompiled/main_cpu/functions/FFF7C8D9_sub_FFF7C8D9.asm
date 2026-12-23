; ============================================================================
; Function: sub_FFF7C8D9
; Address:  0xFFF7C8D9 - 0xFFF7C919 (size=64 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7C2AD (sub_FFF7C236) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7CB82 (sub_FFF7CB82) [Code_Near_Call]
; ============================================================================

sub_FFF7C8D9:
  ; XREF IN: 0xFFF7C2AD(Code_Near_Call)
  FFF7C8D9  6080              sub     #8, sp
  FFF7C8DB  05A70200          bsr.a   sub_FFF7CB82  ; XREF OUT: 0xFFF7CB82:sub_FFF7CB82
  FFF7C8DF  E302              mov.l   r2, 8+var_8[sp]
  FFF7C8E1  A009              mov.l   r1, 8+var_4[sp]
  FFF7C8E3  EC04              mov.l   8+var_8[sp], r4
  FFF7C8E5  FB320000F07F      mov.l   #7FF00000h, r3
  FFF7C8EB  FF4543            and     r4, r3, r5
  FFF7C8EE  4735              cmp     r3, r5
  FFF7C8F0  2123              bne.b   loc_FFF7C913  ; XREF OUT: 0xFFF7C913:loc_FFF7C913
  FFF7C8F2  FD7CC4FFFF0F      tst     #0FFFFFh, r4
  FFF7C8F8  2112              bne.b   loc_FFF7C90A  ; XREF OUT: 0xFFF7C90A:loc_FFF7C90A
  FFF7C8FA  A80D              mov.l   8+var_4[sp], r5
  FFF7C8FC  6105              cmp     #0, r5
  FFF7C8FE  210C              bne.b   loc_FFF7C90A  ; XREF OUT: 0xFFF7C90A:loc_FFF7C90A
  FFF7C900  FB420C2C0000      mov.l   #byte_2C0C, r4  ; XREF OUT: 0x00002C0C:byte_2C0C
  FFF7C906  F84622            mov.l   #22h, [r4] ; '"'
  FFF7C909  0A                bra.s   loc_FFF7C913  ; XREF OUT: 0xFFF7C913:loc_FFF7C913
loc_FFF7C90A:
  ; XREF IN: 0xFFF7C8F8(Code_Near_Jump), 0xFFF7C8FE(Code_Near_Jump)
  FFF7C90A  FB420C2C0000      mov.l   #byte_2C0C, r4  ; XREF OUT: 0x00002C0C:byte_2C0C
  FFF7C910  F84621            mov.l   #21h, [r4] ; '!'
loc_FFF7C913:
  ; XREF IN: 0xFFF7C8F0(Code_Near_Jump), 0xFFF7C909(Code_Near_Jump)
  FFF7C913  EC02              mov.l   8+var_8[sp], r2
  FFF7C915  A809              mov.l   8+var_4[sp], r1
  FFF7C917  6702              rtsd    #2
