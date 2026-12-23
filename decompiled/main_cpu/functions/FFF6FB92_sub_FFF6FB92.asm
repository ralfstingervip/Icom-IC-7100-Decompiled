; ============================================================================
; Function: sub_FFF6FB92
; Address:  0xFFF6FB92 - 0xFFF6FC00 (size=110 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6FCCD (sub_FFF6FC00) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF6DD9D (sub_FFF6DD9D) [Code_Near_Call]
;   -> 0xFFF6CC88 (sub_FFF6CC88) [Code_Near_Call]
;   -> 0xFFF6DDA4 (sub_FFF6DDA4) [Code_Near_Call]
;   -> 0xFFF6DE71 (sub_FFF6DE71) [Code_Near_Call]
; ============================================================================

sub_FFF6FB92:
  ; XREF IN: 0xFFF6FCCD(Code_Near_Call)
  FFF6FB92  6E69              pushm   r6-r9
  FFF6FB94  6040              sub     #4, sp
  FFF6FB96  0507E2FF          bsr.a   sub_FFF6DD9D  ; XREF OUT: 0xFFF6DD9D:sub_FFF6DD9D
  FFF6FB9A  EF17              mov.l   r1, r7
  FFF6FB9C  05ECD0FF          bsr.a   sub_FFF6CC88  ; XREF OUT: 0xFFF6CC88:sub_FFF6CC88
  FFF6FBA0  EF16              mov.l   r1, r6
  FFF6FBA2  EF18              mov.l   r1, r8
  FFF6FBA4  7EA0              push.l  sp
  FFF6FBA6  FB92682A0000      mov.l   #byte_2A68, r9  ; XREF OUT: 0x00002A68:byte_2A68
  FFF6FBAC  EF14              mov.l   r1, r4
  FFF6FBAE  ED910C            mov.l   30h[r9], r1
  FFF6FBB1  FB329C2A0000      mov.l   #byte_2A9C, r3  ; XREF OUT: 0x00002A9C:byte_2A9C
  FFF6FBB7  EF72              mov.l   r7, r2
  FFF6FBB9  05EBE1FF          bsr.a   sub_FFF6DDA4  ; XREF OUT: 0xFFF6DDA4:sub_FFF6DDA4
  FFF6FBBD  6240              add     #4, sp
  FFF6FBBF  7501F9            cmp     #-7, r1
  FFF6FBC2  1F                bne.s   loc_FFF6FBC9  ; XREF OUT: 0xFFF6FBC9:loc_FFF6FBC9
  FFF6FBC3  6604              mov.l   #0, r4
  FFF6FBC5  E304              mov.l   r4, 4+var_4[sp]
  FFF6FBC7  2E0C              bra.b   loc_FFF6FBD3  ; XREF OUT: 0xFFF6FBD3:loc_FFF6FBD3
loc_FFF6FBC9:
  ; XREF IN: 0xFFF6FBC2(Code_Near_Jump)
  FFF6FBC9  6101              cmp     #0, r1
  FFF6FBCB  2132              bne.b   loc_FFF6FBFD  ; XREF OUT: 0xFFF6FBFD:loc_FFF6FBFD
  FFF6FBCD  EC04              mov.l   4+var_4[sp], r4
  FFF6FBCF  4746              cmp     r4, r6
  FFF6FBD1  202C              beq.b   loc_FFF6FBFD  ; XREF OUT: 0xFFF6FBFD:loc_FFF6FBFD
loc_FFF6FBD3:
  ; XREF IN: 0xFFF6FBC7(Code_Near_Jump)
  FFF6FBD3  ED920D            mov.l   34h[r9], r2
  FFF6FBD6  4346              sub     r4, r6
  FFF6FBD8  4362              sub     r6, r2
  FFF6FBDA  ED910C            mov.l   30h[r9], r1
  FFF6FBDD  E7920D            mov.l   r2, 34h[r9]
  FFF6FBE0  0591E2FF          bsr.a   sub_FFF6DE71  ; XREF OUT: 0xFFF6DE71:sub_FFF6DE71
  FFF6FBE4  6101              cmp     #0, r1
  FFF6FBE6  2117              bne.b   loc_FFF6FBFD  ; XREF OUT: 0xFFF6FBFD:loc_FFF6FBFD
  FFF6FBE8  7EA0              push.l  sp
  FFF6FBEA  ED910C            mov.l   30h[r9], r1
  FFF6FBED  FB329C2A0000      mov.l   #byte_2A9C, r3  ; XREF OUT: 0x00002A9C:byte_2A9C
  FFF6FBF3  EF72              mov.l   r7, r2
  FFF6FBF5  EF84              mov.l   r8, r4
  FFF6FBF7  05ADE1FF          bsr.a   sub_FFF6DDA4  ; XREF OUT: 0xFFF6DDA4:sub_FFF6DDA4
  FFF6FBFB  6240              add     #4, sp
loc_FFF6FBFD:
  ; XREF IN: 0xFFF6FBCB(Code_Near_Jump), 0xFFF6FBD1(Code_Near_Jump), 0xFFF6FBE6(Code_Near_Jump)
  FFF6FBFD  3F6905            rtsd    #14h, r6-r9
