; ============================================================================
; Function: sub_FFF648E4
; Address:  0xFFF648E4 - 0xFFF64968 (size=132 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64735 (sub_FFF646A8) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF643B8 (sub_FFF643B8) [Code_Near_Call]
; ============================================================================

sub_FFF648E4:
  ; XREF IN: 0xFFF64735(Code_Near_Call)
  FFF648E4  6E6B              pushm   r6-r11
  FFF648E6  FBA2E4180000      mov.l   #byte_18E4, r10  ; XREF OUT: 0x000018E4:byte_18E4
  FFF648EC  FBB2BE180100      mov.l   #byte_118BE, r11  ; XREF OUT: 0x000118BE:byte_118BE
  FFF648F2  EF49              mov.l   r4, r9
  FFF648F4  ECA4              mov.l   [r10], r4
  FFF648F6  CCB5              mov.b   [r11], r5
  FFF648F8  EF38              mov.l   r3, r8
  FFF648FA  EF27              mov.l   r2, r7
  FFF648FC  EC46              mov.l   [r4], r6
  FFF648FE  6604              mov.l   #0, r4
  FFF64900  6105              cmp     #0, r5
  FFF64902  2154              bne.b   loc_FFF64956  ; XREF OUT: 0xFFF64956:loc_FFF64956
  FFF64904  E376              mov.l   r6, [r7]
  FFF64906  FB52E0180000      mov.l   #byte_18E0, r5  ; XREF OUT: 0x000018E0:byte_18E0
  FFF6490C  EC11              mov.l   [r1], r1
  FFF6490E  EC52              mov.l   [r5], r2
  FFF64910  EF73              mov.l   r7, r3
  FFF64912  39A6FA            bsr.w   sub_FFF643B8  ; XREF OUT: 0xFFF643B8:sub_FFF643B8
  FFF64915  C381              mov.b   r1, [r8]
  FFF64917  6101              cmp     #0, r1
  FFF64919  2144              bne.b   loc_FFF6495D  ; XREF OUT: 0xFFF6495D:loc_FFF6495D
  FFF6491B  FB123C190000      mov.l   #byte_193C, r1  ; XREF OUT: 0x0000193C:byte_193C
  FFF64921  EC74              mov.l   [r7], r4
  FFF64923  EC12              mov.l   [r1], r2
  FFF64925  FBF21C180000      mov.l   #byte_181C, r15  ; XREF OUT: 0x0000181C:byte_181C
  FFF6492B  EDF30C            mov.l   30h[r15], r3
  FFF6492E  FF2524            add     r2, r4, r5
  FFF64931  4753              cmp     r5, r3
  FFF64933  220B              bgeu.b  loc_FFF6493E  ; XREF OUT: 0xFFF6493E:loc_FFF6493E
  FFF64935  FF0423            sub     r2, r3, r4
  FFF64938  E374              mov.l   r4, [r7]
  FFF6493A  EC15              mov.l   [r1], r5
  FFF6493C  4B45              add     r4, r5
loc_FFF6493E:
  ; XREF IN: 0xFFF64933(Code_Near_Jump)
  FFF6493E  A98A              mov.l   arg_0[sp], r2
  FFF64940  E315              mov.l   r5, [r1]
  FFF64942  068026            sub     [r2].l, r6
  FFF64945  068476            cmp     [r7].l, r6
  FFF64948  2408              bgtu.b  loc_FFF64950  ; XREF OUT: 0xFFF64950:loc_FFF64950
  FFF6494A  0685F50C          cmp     30h[r15].l, r5
  FFF6494E  2305              bltu.b  loc_FFF64953  ; XREF OUT: 0xFFF64953:loc_FFF64953
loc_FFF64950:
  ; XREF IN: 0xFFF64948(Code_Near_Jump)
  FFF64950  F8B402            mov.b   #2, [r11]
loc_FFF64953:
  ; XREF IN: 0xFFF6494E(Code_Near_Jump)
  FFF64953  F82600            mov.l   #0, [r2]
loc_FFF64956:
  ; XREF IN: 0xFFF64902(Code_Near_Jump)
  FFF64956  ECA5              mov.l   [r10], r5
  FFF64958  E354              mov.l   r4, [r5]
  FFF6495A  3F6B06            rtsd    #18h, r6-r11
loc_FFF6495D:
  ; XREF IN: 0xFFF64919(Code_Near_Jump)
  FFF6495D  F89401            mov.b   #1, [r9]
  FFF64960  ECA5              mov.l   [r10], r5
  FFF64962  F85600            mov.l   #0, [r5]
  FFF64965  3F6B06            rtsd    #18h, r6-r11
