; ============================================================================
; Function: sub_FFF2842B
; Address:  0xFFF2842B - 0xFFF284F7 (size=204 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28566 (sub_FFF284F7) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF04B41 (sub_FFF04B41) [Code_Near_Call]
;   -> 0xFFF2507E (sub_FFF2507E) [Code_Near_Call]
; ============================================================================

sub_FFF2842B:
  ; XREF IN: 0xFFF28566(Code_Near_Call)
  FFF2842B  6E6B              pushm   r6-r11
  FFF2842D  6080              sub     #8, sp
  FFF2842F  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF28435  B8C4              movu.w  4[r4], r4
  FFF28437  FB327ABBF9FF      mov.l   #(aAdjidTxTxTxRef+30h), r3; "\""  ; XREF OUT: 0xFFF9BB7A
  FFF2843D  6014              sub     #1, r4
  FFF2843F  2E14              bra.b   loc_FFF28453  ; XREF OUT: 0xFFF28453:loc_FFF28453
loc_FFF28441:
  ; XREF IN: 0xFFF2845A(Code_Near_Jump)
  FFF28441  5835              movu.b  [r3], r5
  FFF28443  EF23              mov.l   r2, r3
  FFF28445  64F5              and     #0Fh, r5
loc_FFF28447:
  ; XREF IN: 0xFFF2844F(Code_Near_Jump)
  FFF28447  6015              sub     #1, r5
  FFF28449  5B55              movu.b  r5, r5
  FFF2844B  6223              add     #2, r3
  FFF2844D  6105              cmp     #0, r5
  FFF2844F  21F8              bne.b   loc_FFF28447  ; XREF OUT: 0xFFF28447:loc_FFF28447
  FFF28451  6014              sub     #1, r4
loc_FFF28453:
  ; XREF IN: 0xFFF2843F(Code_Near_Jump)
  FFF28453  5B44              movu.b  r4, r4
  FFF28455  713201            add     #1, r3, r2
  FFF28458  6104              cmp     #0, r4
  FFF2845A  21E7              bne.b   loc_FFF28441  ; XREF OUT: 0xFFF28441:loc_FFF28441
  FFF2845C  5839              movu.b  [r3], r9
  FFF2845E  FB726EB20000      mov.l   #byte_B26E, r7  ; XREF OUT: 0x0000B26E:byte_B26E
  FFF28464  FD849A            shlr    #4, r9, r10
  FFF28467  64F9              and     #0Fh, r9
  FFF28469  EF28              mov.l   r2, r8
  FFF2846B  FB62BCD50000      mov.l   #byte_D5BC, r6  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF28471  EF0B              mov.l   sp, r11
loc_FFF28473:
  ; XREF IN: 0xFFF284F1(Code_Near_Jump)
  FFF28473  5885              movu.b  [r8], r5
  FFF28475  6C85              shll    #8, r5
  FFF28477  498501            add     1[r8], r5
  FFF2847A  5F54              movu.w  r5, r4
  FFF2847C  7704FEFF00        cmp     #0FFFEh, r4
  FFF28481  1D                bne.s   loc_FFF28486  ; XREF OUT: 0xFFF28486:loc_FFF28486
  FFF28482  662A              mov.l   #2, r10
  FFF28484  2E65              bra.b   loc_FFF284E9  ; XREF OUT: 0xFFF284E9:loc_FFF284E9
loc_FFF28486:
  ; XREF IN: 0xFFF28481(Code_Near_Jump)
  FFF28486  7704FDFF00        cmp     #0FFFDh, r4
  FFF2848B  2111              bne.b   loc_FFF2849C  ; XREF OUT: 0xFFF2849C:loc_FFF2849C
  FFF2848D  6040              sub     #4, sp
  FFF2848F  F80501            mov.w   #1, 0Ch+var_C[sp]
  FFF28492  6624              mov.l   #2, r4
  FFF28494  6613              mov.l   #1, r3
  FFF28496  EF72              mov.l   r7, r2
  FFF28498  EF61              mov.l   r6, r1
  FFF2849A  2E48              bra.b   loc_FFF284E2  ; XREF OUT: 0xFFF284E2:loc_FFF284E2
loc_FFF2849C:
  ; XREF IN: 0xFFF2848B(Code_Near_Jump)
  FFF2849C  7704FCFF00        cmp     #0FFFCh, r4
  FFF284A1  2118              bne.b   loc_FFF284B9  ; XREF OUT: 0xFFF284B9:loc_FFF284B9
  FFF284A3  059EC6FD          bsr.a   sub_FFF04B41  ; XREF OUT: 0xFFF04B41:sub_FFF04B41
  FFF284A7  8101              mov.b   r1, 8+var_4[sp]
  FFF284A9  6040              sub     #4, sp
  FFF284AB  710108            add     #0Ch+var_4, sp, r1
  FFF284AE  F80501            mov.w   #1, 0Ch+var_C[sp]
  FFF284B1  6624              mov.l   #2, r4
  FFF284B3  6613              mov.l   #1, r3
  FFF284B5  EF72              mov.l   r7, r2
  FFF284B7  2E2B              bra.b   loc_FFF284E2  ; XREF OUT: 0xFFF284E2:loc_FFF284E2
loc_FFF284B9:
  ; XREF IN: 0xFFF284A1(Code_Near_Jump)
  FFF284B9  5BAA              movu.b  r10, r10
  FFF284BB  610A              cmp     #0, r10
  FFF284BD  202C              beq.b   loc_FFF284E9  ; XREF OUT: 0xFFF284E9:loc_FFF284E9
  FFF284BF  FB5255D40000      mov.l   #byte_D455, r5  ; XREF OUT: 0x0000D455:byte_D455
  FFF284C5  4B45              add     r4, r5
  FFF284C7  611A              cmp     #1, r10
  FFF284C9  1E                bne.s   loc_FFF284CF  ; XREF OUT: 0xFFF284CF:loc_FFF284CF
  FFF284CA  6624              mov.l   #2, r4
  FFF284CC  C050              mov.b   [r5], 8+var_8[sp]
  FFF284CE  09                bra.s   loc_FFF284D7  ; XREF OUT: 0xFFF284D7:loc_FFF284D7
loc_FFF284CF:
  ; XREF IN: 0xFFF284C9(Code_Near_Jump)
  FFF284CF  6644              mov.l   #4, r4
  FFF284D1  C050              mov.b   [r5], 8+var_8[sp]
  FFF284D3  C5500101          mov.b   1[r5], 8+var_7[sp]
loc_FFF284D7:
  ; XREF IN: 0xFFF284CE(Code_Near_Jump)
  FFF284D7  6040              sub     #4, sp
  FFF284D9  F80501            mov.w   #1, 0Ch+var_C[sp]
  FFF284DC  6613              mov.l   #1, r3
  FFF284DE  EF72              mov.l   r7, r2
  FFF284E0  EFB1              mov.l   r11, r1
loc_FFF284E2:
  ; XREF IN: 0xFFF2849A(Code_Near_Jump), 0xFFF284B7(Code_Near_Jump)
  FFF284E2  399CCB            bsr.w   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF284E5  6240              add     #4, sp
  FFF284E7  6257              add     #5, r7
loc_FFF284E9:
  ; XREF IN: 0xFFF28484(Code_Near_Jump), 0xFFF284BD(Code_Near_Jump)
  FFF284E9  6019              sub     #1, r9
  FFF284EB  5B99              movu.b  r9, r9
  FFF284ED  6228              add     #2, r8
  FFF284EF  6109              cmp     #0, r9
  FFF284F1  3B82FF            bne.w   loc_FFF28473  ; XREF OUT: 0xFFF28473:loc_FFF28473
  FFF284F4  3F6B08            rtsd    #20h, r6-r11
