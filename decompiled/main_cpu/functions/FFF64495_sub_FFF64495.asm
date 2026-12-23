; ============================================================================
; Function: sub_FFF64495
; Address:  0xFFF64495 - 0xFFF64542 (size=173 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF67D21 (sub_FFF67B96) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF00650 (sub_FFF00650) [Code_Near_Jump]
; ============================================================================

sub_FFF64495:
  ; XREF IN: 0xFFF67D21(Code_Near_Call)
  FFF64495  6E68              pushm   r6-r8
  FFF64497  5F26              movu.w  r2, r6
  FFF64499  6615              mov.l   #1, r5
  FFF6449B  FB22AA160100      mov.l   #byte_116AA, r2  ; XREF OUT: 0x000116AA:byte_116AA
  FFF644A1  C325              mov.b   r5, [r2]
  FFF644A3  FB22BE180100      mov.l   #byte_118BE, r2  ; XREF OUT: 0x000118BE:byte_118BE
  FFF644A9  C325              mov.b   r5, [r2]
  FFF644AB  FB5238190000      mov.l   #byte_1938, r5  ; XREF OUT: 0x00001938:byte_1938
  FFF644B1  E354              mov.l   r4, [r5]
  FFF644B3  A905              mov.l   arg_0[sp], r5
  FFF644B5  FB4240190000      mov.l   #byte_1940, r4  ; XREF OUT: 0x00001940:byte_1940
  FFF644BB  FB82DC180000      mov.l   #byte_18DC, r8  ; XREF OUT: 0x000018DC:byte_18DC
  FFF644C1  EF17              mov.l   r1, r7
  FFF644C3  E345              mov.l   r5, [r4]
  FFF644C5  E383              mov.l   r3, [r8]
  FFF644C7  7706FFFF00        cmp     #0FFFFh, r6
  FFF644CC  2129              bne.b   loc_FFF644F5  ; XREF OUT: 0xFFF644F5:loc_FFF644F5
  FFF644CE  FB121C180000      mov.l   #byte_181C, r1  ; XREF OUT: 0x0000181C:byte_181C
  FFF644D4  7543BC            mov.l   #-44h, r3
  FFF644D7  6602              mov.l   #0, r2
  FFF644D9  EF16              mov.l   r1, r6
  FFF644DB  7F88              sstr.b
  FFF644DD  FB1222180100      mov.l   #byte_11822, r1  ; XREF OUT: 0x00011822:byte_11822
  FFF644E3  EF72              mov.l   r7, r2
  FFF644E5  FB36FF            mov.l   #-1, r3
  FFF644E8  7F87              smovu
  FFF644EA  FBF220190000      mov.l   #byte_1920, r15  ; XREF OUT: 0x00001920:byte_1920
  FFF644F0  F8F6FF            mov.l   #-1, [r15]
  FFF644F3  2E2E              bra.b   loc_FFF64521  ; XREF OUT: 0xFFF64521:loc_FFF64521
loc_FFF644F5:
  ; XREF IN: 0xFFF644CC(Code_Near_Jump)
  FFF644F5  FB1254180100      mov.l   #byte_11854, r1  ; XREF OUT: 0x00011854:byte_11854
  FFF644FB  EF72              mov.l   r7, r2
  FFF644FD  FB36FF            mov.l   #-1, r3
  FFF64500  7F87              smovu
  FFF64502  FBF220190000      mov.l   #byte_1920, r15  ; XREF OUT: 0x00001920:byte_1920
  FFF64508  E3F6              mov.l   r6, [r15]
  FFF6450A  FB121C180000      mov.l   #byte_181C, r1  ; XREF OUT: 0x0000181C:byte_181C
  FFF64510  FB22A9180100      mov.l   #byte_118A9, r2  ; XREF OUT: 0x000118A9:byte_118A9
  FFF64516  FB36FF            mov.l   #-1, r3
  FFF64519  7F87              smovu
  FFF6451B  FB621C180000      mov.l   #byte_181C, r6  ; XREF OUT: 0x0000181C:byte_181C
loc_FFF64521:
  ; XREF IN: 0xFFF644F3(Code_Near_Jump)
  FFF64521  FBF220190000      mov.l   #byte_1920, r15  ; XREF OUT: 0x00001920:byte_1920
  FFF64527  ECF5              mov.l   [r15], r5
  FFF64529  FB421C180000      mov.l   #byte_181C, r4  ; XREF OUT: 0x0000181C:byte_181C
  FFF6452F  EC81              mov.l   [r8], r1
  FFF64531  92CD              mov.w   r5, 16h[r4]
  FFF64533  EF62              mov.l   r6, r2
  FFF64535  7543BC            mov.l   #-44h, r3
  FFF64538  7F8F              smovf
  FFF6453A  66C1              mov.l   #0Ch, r1
  FFF6453C  6F68              popm    r6-r8
  FFF6453E  0412C1F9          bra.a   sub_FFF00650  ; XREF OUT: 0xFFF00650:sub_FFF00650
