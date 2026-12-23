; ============================================================================
; Function: sub_FFF48F53
; Address:  0xFFF48F53 - 0xFFF49014 (size=193 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF48066 (sub_FFF4804F) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF4846B (sub_FFF4846B) [Code_Near_Call]
;   -> 0xFFF48BC9 (sub_FFF48BC9) [Code_Near_Call]
;   -> 0xFFF484EA (sub_FFF484EA) [Code_Near_Call]
;   -> 0xFFF4A7D6 (sub_FFF4A7D6) [Code_Near_Call]
;   -> 0xFFF4A6F7 (sub_FFF4A6F7) [Code_Near_Call]
;   -> 0xFFF48938 (sub_FFF48938) [Code_Near_Call]
;   -> 0xFFF48926 (sub_FFF48926) [Code_Near_Call]
; ============================================================================

sub_FFF48F53:
  ; XREF IN: 0xFFF48066(Code_Near_Call)
  FFF48F53  6E69              pushm   r6-r9
  FFF48F55  7100EC            add     #-14h, sp, sp
  FFF48F58  6618              mov.l   #1, r8
  FFF48F5A  EF29              mov.l   r2, r9
  FFF48F5C  EF03              mov.l   sp, r3
  FFF48F5E  EF82              mov.l   r8, r2
  FFF48F60  EF17              mov.l   r1, r7
  FFF48F62  3909F5            bsr.w   sub_FFF4846B  ; XREF OUT: 0xFFF4846B:sub_FFF4846B
  FFF48F65  EF16              mov.l   r1, r6
  FFF48F67  6040              sub     #4, sp
  FFF48F69  F8042E            mov.b   #2Eh, 18h+var_18[sp] ; '.'
  FFF48F6C  710110            add     #18h+var_8, sp, r1
  FFF48F6F  6694              mov.l   #9, r4
  FFF48F71  6662              mov.l   #6, r2
  FFF48F73  EF73              mov.l   r7, r3
  FFF48F75  3954FC            bsr.w   sub_FFF48BC9  ; XREF OUT: 0xFFF48BC9:sub_FFF48BC9
  FFF48F78  6240              add     #4, sp
  FFF48F7A  6106              cmp     #0, r6
  FFF48F7C  3B9300            bne.w   loc_FFF4900F  ; XREF OUT: 0xFFF4900F:loc_FFF4900F
  FFF48F7F  71010C            add     #14h+var_8, sp, r1
  FFF48F82  3968F5            bsr.w   sub_FFF484EA  ; XREF OUT: 0xFFF484EA:sub_FFF484EA
  FFF48F85  6101              cmp     #0, r1
  FFF48F87  3B8800            bne.w   loc_FFF4900F  ; XREF OUT: 0xFFF4900F:loc_FFF4900F
  FFF48F8A  FB12300B0000      mov.l   #byte_B30, r1  ; XREF OUT: 0x00000B30:byte_B30
  FFF48F90  6683              mov.l   #8, r3
  FFF48F92  EF72              mov.l   r7, r2
  FFF48F94  394218            bsr.w   sub_FFF4A7D6  ; XREF OUT: 0xFFF4A7D6:sub_FFF4A7D6
  FFF48F97  FB12320B0000      mov.l   #byte_B32, r1  ; XREF OUT: 0x00000B32:byte_B32
  FFF48F9D  6673              mov.l   #7, r3
  FFF48F9F  EF72              mov.l   r7, r2
  FFF48FA1  395617            bsr.w   sub_FFF4A6F7  ; XREF OUT: 0xFFF4A6F7:sub_FFF4A6F7
  FFF48FA4  FB42300B0000      mov.l   #byte_B30, r4  ; XREF OUT: 0x00000B30:byte_B30
  FFF48FAA  5C45              movu.w  [r4], r5
  FFF48FAC  76056801          cmp     #168h, r5
  FFF48FB0  245F              bgtu.b  loc_FFF4900F  ; XREF OUT: 0xFFF4900F:loc_FFF4900F
  FFF48FB2  B84D              movu.w  2[r4], r5
  FFF48FB4  76050F27          cmp     #270Fh, r5
  FFF48FB8  2457              bgtu.b  loc_FFF4900F  ; XREF OUT: 0xFFF4900F:loc_FFF4900F
  FFF48FBA  FB12FC0B0000      mov.l   #byte_BFC, r1  ; XREF OUT: 0x00000BFC:byte_BFC
  FFF48FC0  EF02              mov.l   sp, r2
  FFF48FC2  6663              mov.l   #6, r3
  FFF48FC4  6608              mov.l   #0, r8
  FFF48FC6  7F8F              smovf
  FFF48FC8  FB32020C0000      mov.l   #byte_C02, r3  ; XREF OUT: 0x00000C02:byte_C02
  FFF48FCE  713402            add     #2, r3, r4
  FFF48FD1  E004              mov.l   14h+var_14[sp], [r4]
  FFF48FD3  D10306            mov.w   14h+var_8[sp], [r3]
  FFF48FD6  FB3237E40000      mov.l   #byte_E437, r3  ; XREF OUT: 0x0000E437:byte_E437
  FFF48FDC  5834              movu.b  [r3], r4
  FFF48FDE  6124              cmp     #2, r4
  FFF48FE0  292B              blt.b   loc_FFF4900B  ; XREF OUT: 0xFFF4900B:loc_FFF4900B
  FFF48FE2  FB12140B0000      mov.l   #byte_B14, r1  ; XREF OUT: 0x00000B14:byte_B14
  FFF48FE8  71020C            add     #14h+var_8, sp, r2
  FFF48FEB  6663              mov.l   #6, r3
  FFF48FED  7F8F              smovf
  FFF48FEF  FB121A0B0000      mov.l   #byte_B1A, r1  ; XREF OUT: 0x00000B1A:byte_B1A
  FFF48FF5  EF02              mov.l   sp, r2
  FFF48FF7  6663              mov.l   #6, r3
  FFF48FF9  7F8F              smovf
  FFF48FFB  EF02              mov.l   sp, r2
  FFF48FFD  71010C            add     #14h+var_8, sp, r1
  FFF49000  6614              mov.l   #1, r4
  FFF49002  5B93              movu.b  r9, r3
  FFF49004  3934F9            bsr.w   sub_FFF48938  ; XREF OUT: 0xFFF48938:sub_FFF48938
  FFF49007  391FF9            bsr.w   sub_FFF48926  ; XREF OUT: 0xFFF48926:sub_FFF48926
  FFF4900A  0D                bra.s   loc_FFF4900F  ; XREF OUT: 0xFFF4900F:loc_FFF4900F
loc_FFF4900B:
  ; XREF IN: 0xFFF48FE0(Code_Near_Jump)
  FFF4900B  6214              add     #1, r4
  FFF4900D  C334              mov.b   r4, [r3]
loc_FFF4900F:
  ; XREF IN: 0xFFF48F7C(Code_Near_Jump), 0xFFF48F87(Code_Near_Jump), 0xFFF48FB0(Code_Near_Jump), 0xFFF48FB8(Code_Near_Jump), 0xFFF4900A(Code_Near_Jump)
  FFF4900F  EF81              mov.l   r8, r1
  FFF49011  3F6909            rtsd    #24h, r6-r9
