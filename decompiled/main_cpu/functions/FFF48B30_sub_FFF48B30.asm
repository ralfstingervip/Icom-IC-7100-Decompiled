; ============================================================================
; Function: sub_FFF48B30
; Address:  0xFFF48B30 - 0xFFF48BC9 (size=153 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF47C8F (sub_FFF47C26) [Code_Near_Call]
;   <- 0xFFF47D11 (sub_FFF47C26) [Code_Near_Call]
;   <- 0xFFF47D95 (sub_FFF47C26) [Code_Near_Call]
;   <- 0xFFF47DA4 (sub_FFF47C26) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF48AE3 (sub_FFF48AE3) [Code_Near_Call]
; ============================================================================

sub_FFF48B30:
  ; XREF IN: 0xFFF47C8F(Code_Near_Call), 0xFFF47D11(Code_Near_Call), 0xFFF47D95(Code_Near_Call), 0xFFF47DA4(Code_Near_Call)
  FFF48B30  6E6D              pushm   r6-r13
  FFF48B32  7100F0            add     #-10h, sp, sp
  FFF48B35  EF4D              mov.l   r4, r13
  FFF48B37  A08B              mov.l   r3, 10h+var_4[sp]
  FFF48B39  EF1B              mov.l   r1, r11
  FFF48B3B  5B29              movu.b  r2, r9
  FFF48B3D  EF01              mov.l   sp, r1
  FFF48B3F  66A4              mov.l   #0Ah, r4
  FFF48B41  EF32              mov.l   r3, r2
  FFF48B43  5BD3              movu.b  r13, r3
  FFF48B45  399EFF            bsr.w   sub_FFF48AE3  ; XREF OUT: 0xFFF48AE3:sub_FFF48AE3
  FFF48B48  6607              mov.l   #0, r7
  FFF48B4A  EF16              mov.l   r1, r6
  FFF48B4C  EF1C              mov.l   r1, r12
  FFF48B4E  7551FF            cmp     #-1, r1
  FFF48B51  2075              beq.b   loc_FFF48BC6  ; XREF OUT: 0xFFF48BC6:loc_FFF48BC6
  FFF48B53  6603              mov.l   #0, r3
  FFF48B55  EF04              mov.l   sp, r4
  FFF48B57  2E18              bra.b   loc_FFF48B6F  ; XREF OUT: 0xFFF48B6F:loc_FFF48B6F
loc_FFF48B59:
  ; XREF IN: 0xFFF48B71(Code_Near_Jump)
  FFF48B59  5845              movu.b  [r4], r5
  FFF48B5B  75552E            cmp     #2Eh, r5 ; '.'
  FFF48B5E  2015              beq.b   loc_FFF48B73  ; XREF OUT: 0xFFF48B73:loc_FFF48B73
  FFF48B60  6217              add     #1, r7
  FFF48B62  5B77              movu.b  r7, r7
  FFF48B64  4797              cmp     r9, r7
  FFF48B66  2B05              ble.b   loc_FFF48B6B  ; XREF OUT: 0xFFF48B6B:loc_FFF48B6B
  FFF48B68  EF97              mov.l   r9, r7
  FFF48B6A  09                bra.s   loc_FFF48B73  ; XREF OUT: 0xFFF48B73:loc_FFF48B73
loc_FFF48B6B:
  ; XREF IN: 0xFFF48B66(Code_Near_Jump)
  FFF48B6B  6213              add     #1, r3
  FFF48B6D  6214              add     #1, r4
loc_FFF48B6F:
  ; XREF IN: 0xFFF48B57(Code_Near_Jump)
  FFF48B6F  47C3              cmp     r12, r3
  FFF48B71  29E8              blt.b   loc_FFF48B59  ; XREF OUT: 0xFFF48B59:loc_FFF48B59
loc_FFF48B73:
  ; XREF IN: 0xFFF48B5E(Code_Near_Jump), 0xFFF48B6A(Code_Near_Jump)
  FFF48B73  FF0879            sub     r7, r9, r8
  FFF48B76  5B88              movu.b  r8, r8
  FFF48B78  EF83              mov.l   r8, r3
  FFF48B7A  EFB1              mov.l   r11, r1
  FFF48B7C  754230            mov.l   #30h, r2 ; '0'
  FFF48B7F  7F88              sstr.b
  FFF48B81  5B77              movu.b  r7, r7
  FFF48B83  FF21B8            add     r11, r8, r1
  FFF48B86  EF02              mov.l   sp, r2
  FFF48B88  EF73              mov.l   r7, r3
  FFF48B8A  7F8F              smovf
  FFF48B8C  FF2AB9            add     r11, r9, r10
  FFF48B8F  EFA1              mov.l   r10, r1
  FFF48B91  6643              mov.l   #4, r3
  FFF48B93  754230            mov.l   #30h, r2 ; '0'
  FFF48B96  7F88              sstr.b
  FFF48B98  6219              add     #1, r9
  FFF48B9A  479C              cmp     r9, r12
  FFF48B9C  2B1C              ble.b   loc_FFF48BB8  ; XREF OUT: 0xFFF48BB8:loc_FFF48BB8
  FFF48B9E  4376              sub     r7, r6
  FFF48BA0  4386              sub     r8, r6
  FFF48BA2  6016              sub     #1, r6
  FFF48BA4  5B63              movu.b  r6, r3
  FFF48BA6  6143              cmp     #4, r3
  FFF48BA8  2504              bleu.b  loc_FFF48BAC  ; XREF OUT: 0xFFF48BAC:loc_FFF48BAC
  FFF48BAA  6643              mov.l   #4, r3
loc_FFF48BAC:
  ; XREF IN: 0xFFF48BA8(Code_Near_Jump)
  FFF48BAC  FF2187            add     r8, r7, r1
  FFF48BAF  710201            add     #10h+var_F, sp, r2
  FFF48BB2  4BB1              add     r11, r1
  FFF48BB4  4B72              add     r7, r2
  FFF48BB6  7F8F              smovf
loc_FFF48BB8:
  ; XREF IN: 0xFFF48B9C(Code_Near_Jump)
  FFF48BB8  621D              add     #1, r13
  FFF48BBA  A88A              mov.l   10h+var_4[sp], r2
  FFF48BBC  71A104            add     #4, r10, r1
  FFF48BBF  6614              mov.l   #1, r4
  FFF48BC1  5BD3              movu.b  r13, r3
  FFF48BC3  3920FF            bsr.w   sub_FFF48AE3  ; XREF OUT: 0xFFF48AE3:sub_FFF48AE3
loc_FFF48BC6:
  ; XREF IN: 0xFFF48B51(Code_Near_Jump)
  FFF48BC6  3F6D0C            rtsd    #30h, r6-r13
