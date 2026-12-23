; ============================================================================
; Function: sub_FFF326D1
; Address:  0xFFF326D1 - 0xFFF3278B (size=186 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF31C4E (sub_FFF31C17) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF323C2 (sub_FFF323C2) [Code_Near_Call]
;   -> 0xFFF325E7 (sub_FFF325E7) [Code_Near_Call]
;   -> 0xFFF2C42E (sub_FFF2C42E) [Code_Near_Call]
; ============================================================================

sub_FFF326D1:
  ; XREF IN: 0xFFF31C4E(Code_Near_Call)
  FFF326D1  6E6B              pushm   r6-r11
  FFF326D3  7100EC            add     #-14h, sp, sp
  FFF326D6  5F22              movu.w  r2, r2
  FFF326D8  EF18              mov.l   r1, r8
  FFF326DA  75527B            cmp     #7Bh, r2 ; '{'
  FFF326DD  212E              bne.b   loc_FFF3270B  ; XREF OUT: 0xFFF3270B:loc_FFF3270B
  FFF326DF  667F              mov.l   #7, r15
  FFF326E1  EF01              mov.l   sp, r1
  FFF326E3  FB2252B10000      mov.l   #byte_B152, r2  ; XREF OUT: 0x0000B152:byte_B152
  FFF326E9  66A6              mov.l   #0Ah, r6
loc_FFF326EB:
  ; XREF IN: 0xFFF32705(Code_Near_Jump)
  FFF326EB  FD3823            movu.b  [r2+], r3
  FFF326EE  EF35              mov.l   r3, r5
  FFF326F0  EF34              mov.l   r3, r4
  FFF326F2  FC2365            div     r6, r5
  FFF326F5  FC2364            div     r6, r4
  FFF326F8  4F65              mul     r6, r5
  FFF326FA  6C44              shll    #4, r4
  FFF326FC  4353              sub     r5, r3
  FFF326FE  4B34              add     r3, r4
  FFF32700  FD2014            mov.b   r4, [r1+]
  FFF32703  601F              sub     #1, r15
  FFF32705  21E6              bne.b   loc_FFF326EB  ; XREF OUT: 0xFFF326EB:loc_FFF326EB
  FFF32707  8204              mov.b   r4, 14h+var_C[sp]
  FFF32709  2E13              bra.b   loc_FFF3271C  ; XREF OUT: 0xFFF3271C:loc_FFF3271C
loc_FFF3270B:
  ; XREF IN: 0xFFF326DD(Code_Near_Jump)
  FFF3270B  FB32F6F10000      mov.l   #byte_F1F6, r3  ; XREF OUT: 0x0000F1F6:byte_F1F6
  FFF32711  FB22F3F10000      mov.l   #byte_F1F3, r2  ; XREF OUT: 0x0000F1F3:byte_F1F3
  FFF32717  EF01              mov.l   sp, r1
  FFF32719  39A9FC            bsr.w   sub_FFF323C2  ; XREF OUT: 0xFFF323C2:sub_FFF323C2
loc_FFF3271C:
  ; XREF IN: 0xFFF32709(Code_Near_Jump)
  FFF3271C  EF04              mov.l   sp, r4
  FFF3271E  718310            add     #10h, r8, r3
  FFF32721  710108            add     #14h+var_C, sp, r1
  FFF32724  66A2              mov.l   #0Ah, r2
  FFF32726  718B04            add     #4, r8, r11
  FFF32729  39BEFE            bsr.w   sub_FFF325E7  ; XREF OUT: 0xFFF325E7:sub_FFF325E7
  FFF3272C  EFB1              mov.l   r11, r1
  FFF3272E  6643              mov.l   #4, r3
  FFF32730  754220            mov.l   #20h, r2 ; ' '
  FFF32733  7F88              sstr.b
  FFF32735  718A08            add     #8, r8, r10
  FFF32738  EFA1              mov.l   r10, r1
  FFF3273A  6623              mov.l   #2, r3
  FFF3273C  754220            mov.l   #20h, r2 ; ' '
  FFF3273F  7F88              sstr.b
  FFF32741  71890A            add     #0Ah, r8, r9
  FFF32744  EF91              mov.l   r9, r1
  FFF32746  6623              mov.l   #2, r3
  FFF32748  754220            mov.l   #20h, r2 ; ' '
  FFF3274B  7F88              sstr.b
  FFF3274D  71870C            add     #0Ch, r8, r7
  FFF32750  EF71              mov.l   r7, r1
  FFF32752  6623              mov.l   #2, r3
  FFF32754  754220            mov.l   #20h, r2 ; ' '
  FFF32757  7F88              sstr.b
  FFF32759  71860E            add     #0Eh, r8, r6
  FFF3275C  EF61              mov.l   r6, r1
  FFF3275E  6623              mov.l   #2, r3
  FFF32760  754220            mov.l   #20h, r2 ; ' '
  FFF32763  7F88              sstr.b
  FFF32765  71040D            add     #14h+var_7, sp, r4
  FFF32768  E10B02            mov.l   14h+var_C[sp], [r11]
  FFF3276B  C1070C            mov.b   14h+var_8[sp], [r7]
  FFF3276E  D04A              mov.w   [r4], [r10]
  FFF32770  C1060F            mov.b   14h+var_5[sp], [r6]
  FFF32773  D10908            mov.w   14h+var_4[sp], [r9]
  FFF32776  FB521E340000      mov.l   #byte_341E, r5  ; XREF OUT: 0x0000341E:byte_341E
  FFF3277C  5C51              movu.w  [r5], r1
  FFF3277E  39B09C            bsr.w   sub_FFF2C42E  ; XREF OUT: 0xFFF2C42E:sub_FFF2C42E
  FFF32781  C78103            mov.b   r1, 3[r8]
  FFF32784  F9840201          mov.b   #1, 2[r8]
  FFF32788  3F6B0B            rtsd    #2Ch, r6-r11
