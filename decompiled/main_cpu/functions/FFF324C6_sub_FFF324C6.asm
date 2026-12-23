; ============================================================================
; Function: sub_FFF324C6
; Address:  0xFFF324C6 - 0xFFF32554 (size=142 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF31BEA (sub_FFF31B98) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF32403 (sub_FFF32403) [Code_Near_Call]
; ============================================================================

sub_FFF324C6:
  ; XREF IN: 0xFFF31BEA(Code_Near_Call)
  FFF324C6  6E69              pushm   r6-r9
  FFF324C8  7100F0            add     #-10h, sp, sp
  FFF324CB  5F22              movu.w  r2, r2
  FFF324CD  EF19              mov.l   r1, r9
  FFF324CF  75527E            cmp     #7Eh, r2 ; '~'
  FFF324D2  212D              bne.b   loc_FFF324FF  ; XREF OUT: 0xFFF324FF:loc_FFF324FF
  FFF324D4  667F              mov.l   #7, r15
  FFF324D6  EF01              mov.l   sp, r1
  FFF324D8  FB2252B10000      mov.l   #byte_B152, r2  ; XREF OUT: 0x0000B152:byte_B152
  FFF324DE  66A6              mov.l   #0Ah, r6
loc_FFF324E0:
  ; XREF IN: 0xFFF324FA(Code_Near_Jump)
  FFF324E0  FD3823            movu.b  [r2+], r3
  FFF324E3  EF35              mov.l   r3, r5
  FFF324E5  EF34              mov.l   r3, r4
  FFF324E7  FC2365            div     r6, r5
  FFF324EA  FC2364            div     r6, r4
  FFF324ED  4F65              mul     r6, r5
  FFF324EF  6C44              shll    #4, r4
  FFF324F1  4353              sub     r5, r3
  FFF324F3  4B34              add     r3, r4
  FFF324F5  FD2014            mov.b   r4, [r1+]
  FFF324F8  601F              sub     #1, r15
  FFF324FA  21E6              bne.b   loc_FFF324E0  ; XREF OUT: 0xFFF324E0:loc_FFF324E0
  FFF324FC  8204              mov.b   r4, 10h+var_8[sp]
  FFF324FE  0A                bra.s   loc_FFF32508  ; XREF OUT: 0xFFF32508:loc_FFF32508
loc_FFF324FF:
  ; XREF IN: 0xFFF324D2(Code_Near_Jump)
  FFF324FF  EF01              mov.l   sp, r1
  FFF32501  6673              mov.l   #7, r3
  FFF32503  754299            mov.l   #-67h, r2
  FFF32506  7F88              sstr.b
loc_FFF32508:
  ; XREF IN: 0xFFF324FE(Code_Near_Jump)
  FFF32508  EF03              mov.l   sp, r3
  FFF3250A  710108            add     #10h+var_8, sp, r1
  FFF3250D  6604              mov.l   #0, r4
  FFF3250F  6682              mov.l   #8, r2
  FFF32511  719803            add     #3, r9, r8
  FFF32514  39EFFE            bsr.w   sub_FFF32403  ; XREF OUT: 0xFFF32403:sub_FFF32403
  FFF32517  EF81              mov.l   r8, r1
  FFF32519  6643              mov.l   #4, r3
  FFF3251B  754220            mov.l   #20h, r2 ; ' '
  FFF3251E  7F88              sstr.b
  FFF32520  719707            add     #7, r9, r7
  FFF32523  EF71              mov.l   r7, r1
  FFF32525  6643              mov.l   #4, r3
  FFF32527  754220            mov.l   #20h, r2 ; ' '
  FFF3252A  7F88              sstr.b
  FFF3252C  71960B            add     #0Bh, r9, r6
  FFF3252F  EF61              mov.l   r6, r1
  FFF32531  6623              mov.l   #2, r3
  FFF32533  754220            mov.l   #20h, r2 ; ' '
  FFF32536  7F88              sstr.b
  FFF32538  71910D            add     #0Dh, r9, r1
  FFF3253B  6623              mov.l   #2, r3
  FFF3253D  754220            mov.l   #20h, r2 ; ' '
  FFF32540  7F88              sstr.b
  FFF32542  71040B            add     #10h+var_5, sp, r4
  FFF32545  D10804            mov.w   10h+var_8[sp], [r8]
  FFF32548  C1060A            mov.b   10h+var_6[sp], [r6]
  FFF3254B  D047              mov.w   [r4], [r7]
  FFF3254D  F9940201          mov.b   #1, 2[r9]
  FFF32551  3F6908            rtsd    #20h, r6-r9
