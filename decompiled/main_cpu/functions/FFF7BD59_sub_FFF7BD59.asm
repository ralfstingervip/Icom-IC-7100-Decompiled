; ============================================================================
; Function: sub_FFF7BD59
; Address:  0xFFF7BD59 - 0xFFF7BF4A (size=497 bytes, chunks=1)
; Callers (105):
;   <- 0xFFF1B064 (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF1B088 (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF1B0AC (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF1B110 (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF1B120 (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF1B128 (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF1B1B5 (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF1B1C6 (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF1B1D6 (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF1B1E6 (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF1B1EE (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF1B216 (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF54262 (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF54288 (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF542AC (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF54304 (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF54314 (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF5431C (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF543A9 (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF543C6 (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF543D6 (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF543E6 (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF543EE (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF5444E (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF5B1F3 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B240 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B28D (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B2DA (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B359 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B3E5 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5C84A (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5C8A0 (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5C908 (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5C94D (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5C99C (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5C9BD (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5CA18 (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF7AC73 (sub_FFF7AC43) [Code_Near_Call]
;   <- 0xFFF7AC95 (sub_FFF7AC43) [Code_Near_Call]
;   <- 0xFFF7ACB7 (sub_FFF7AC43) [Code_Near_Call]
;   <- 0xFFF7ACD9 (sub_FFF7AC43) [Code_Near_Call]
;   <- 0xFFF7ACFB (sub_FFF7AC43) [Code_Near_Call]
;   <- 0xFFF7AD1D (sub_FFF7AC43) [Code_Near_Call]
;   <- 0xFFF7AD56 (sub_FFF7AC43) [Code_Near_Call]
;   <- 0xFFF7AD6E (sub_FFF7AC43) [Code_Near_Call]
;   <- 0xFFF7AD86 (sub_FFF7AC43) [Code_Near_Call]
;   <- 0xFFF7ADB3 (sub_FFF7AC43) [Code_Near_Jump]
;   <- 0xFFF7AE4F (sub_FFF7AE42) [Code_Near_Call]
;   <- 0xFFF7AE5B (sub_FFF7AE42) [Code_Near_Call]
;   <- 0xFFF7AE83 (sub_FFF7AE42) [Code_Near_Call]
;   ... (55 more callers)
; ============================================================================

sub_FFF7BD59:
  ; XREF IN: 0xFFF1B064(Code_Near_Call), 0xFFF1B088(Code_Near_Call), 0xFFF1B0AC(Code_Near_Call), 0xFFF1B110(Code_Near_Call), 0xFFF1B120(Code_Near_Call), 0xFFF1B128(Code_Near_Call), 0xFFF1B1B5(Code_Near_Call), 0xFFF1B1C6(Code_Near_Call), ... (+97)
  FFF7BD59  6E67              pushm   r6-r7
  FFF7BD5B  EF2F              mov.l   r2, r15
  FFF7BD5D  FC374F            xor     r4, r15
  FFF7BD60  FCDBF7            scn.l   r15
  FFF7BD63  7E1F              neg     r15
  FFF7BD65  6C11              shll    #1, r1
  FFF7BD67  7E52              rolc    r2
  FFF7BD69  6C13              shll    #1, r3
  FFF7BD6B  7E54              rolc    r4
  FFF7BD6D  4724              cmp     r2, r4
  FFF7BD6F  2408              bgtu.b  loc_FFF7BD77  ; XREF OUT: 0xFFF7BD77:loc_FFF7BD77
  FFF7BD71  1D                bne.s   loc_FFF7BD76  ; XREF OUT: 0xFFF7BD76:loc_FFF7BD76
  FFF7BD72  4713              cmp     r1, r3
  FFF7BD74  2403              bgtu.b  loc_FFF7BD77  ; XREF OUT: 0xFFF7BD77:loc_FFF7BD77
loc_FFF7BD76:
  ; XREF IN: 0xFFF7BD71(Code_Near_Jump)
  FFF7BD76  0F                bra.s   loc_FFF7BD7D  ; XREF OUT: 0xFFF7BD7D:loc_FFF7BD7D
loc_FFF7BD77:
  ; XREF IN: 0xFFF7BD6F(Code_Near_Jump), 0xFFF7BD74(Code_Near_Jump)
  FFF7BD77  FC4324            xchg    r2, r4
  FFF7BD7A  FC4313            xchg    r1, r3
loc_FFF7BD7D:
  ; XREF IN: 0xFFF7BD76(Code_Near_Jump)
  FFF7BD7D  EF2E              mov.l   r2, r14
  FFF7BD7F  EF45              mov.l   r4, r5
  FFF7BD81  695E              shlr    #15h, r14
  FFF7BD83  6955              shlr    #15h, r5
  FFF7BD85  7722FFFF1F        and     #1FFFFFh, r2
  FFF7BD8A  7724FFFF1F        and     #1FFFFFh, r4
  FFF7BD8F  760EFF07          cmp     #7FFh, r14
  FFF7BD93  3AC700            beq.w   loc_FFF7BE5A  ; XREF OUT: 0xFFF7BE5A:loc_FFF7BE5A
  FFF7BD96  6105              cmp     #0, r5
  FFF7BD98  3AE500            beq.w   loc_FFF7BE7D  ; XREF OUT: 0xFFF7BE7D:loc_FFF7BE7D
  FFF7BD9B  7734000020        or      #200000h, r4
loc_FFF7BDA0:
  ; XREF IN: 0xFFF7BF00(Code_Near_Jump)
  FFF7BDA0  7732000020        or      #200000h, r2
  FFF7BDA5  4B5E              add     r5, r14
  FFF7BDA7  72EE01FC          add     #-3FFh, r14, r14
  FFF7BDAB  EF16              mov.l   r1, r6
  FFF7BDAD  FC1F36            emulu   r3, r6
  FFF7BDB0  EF45              mov.l   r4, r5
  FFF7BDB2  FC1F23            emulu   r2, r3
  FFF7BDB5  4B37              add     r3, r7
  FFF7BDB7  FD742400          adc     #0, r4
  FFF7BDBB  FC4321            xchg    r2, r1
  FFF7BDBE  FC1F52            emulu   r5, r2
  FFF7BDC1  4B27              add     r2, r7
  FFF7BDC3  FC0B34            adc     r3, r4
  FFF7BDC6  FC1F51            emulu   r5, r1
  FFF7BDC9  FD742200          adc     #0, r2
  FFF7BDCD  4B14              add     r1, r4
  FFF7BDCF  FD742200          adc     #0, r2
  FFF7BDD3  6106              cmp     #0, r6
  FFF7BDD5  FCDB31            scne.l  r3
  FFF7BDD8  5737              or      r3, r7
  FFF7BDDA  FDD076            shll    #10h, r7, r6
  FFF7BDDD  6907              shlr    #10h, r7
  FFF7BDDF  FDD041            shll    #10h, r4, r1
  FFF7BDE2  5717              or      r1, r7
  FFF7BDE4  6904              shlr    #10h, r4
  FFF7BDE6  6D02              shll    #10h, r2
  FFF7BDE8  5724              or      r2, r4
  FFF7BDEA  6106              cmp     #0, r6
  FFF7BDEC  FCDB31            scne.l  r3
  FFF7BDEF  5737              or      r3, r7
  FFF7BDF1  EF42              mov.l   r4, r2
  FFF7BDF3  EF71              mov.l   r7, r1
  FFF7BDF5  FD74C10F          tst     #0Fh, r1
  FFF7BDF9  FCDB31            scne.l  r3
  FFF7BDFC  6841              shlr    #4, r1
  FFF7BDFE  FDDC24            shll    #1Ch, r2, r4
  FFF7BE01  6842              shlr    #4, r2
  FFF7BE03  5741              or      r4, r1
  FFF7BE05  5731              or      r3, r1
  FFF7BE07  740200008000      cmp     #800000h, r2
  FFF7BE0D  230D              bltu.b  loc_FFF7BE1A  ; XREF OUT: 0xFFF7BE1A:loc_FFF7BE1A
  FFF7BE0F  6812              shlr    #1, r2
  FFF7BE11  7E41              rorc    r1
  FFF7BE13  FCDB32            scgeu.l r3
  FFF7BE16  5731              or      r3, r1
  FFF7BE18  621E              add     #1, r14
loc_FFF7BE1A:
  ; XREF IN: 0xFFF7BE0D(Code_Near_Jump)
  FFF7BE1A  760EFF07          cmp     #7FFh, r14
  FFF7BE1E  2846              bge.b   loc_FFF7BE64  ; XREF OUT: 0xFFF7BE64:loc_FFF7BE64
  FFF7BE20  610E              cmp     #0, r14
  FFF7BE22  2A05              bgt.b   loc_FFF7BE27  ; XREF OUT: 0xFFF7BE27:loc_FFF7BE27
  FFF7BE24  38DF00            bra.w   loc_FFF7BF03  ; XREF OUT: 0xFFF7BF03:loc_FFF7BF03
loc_FFF7BE27:
  ; XREF IN: 0xFFF7BE22(Code_Near_Jump), 0xFFF7BF47(Code_Near_Jump)
  FFF7BE27  6603              mov.l   #0, r3
  FFF7BE29  FD74C102          tst     #2, r1
  FFF7BE2D  10                beq.s   loc_FFF7BE35  ; XREF OUT: 0xFFF7BE35:loc_FFF7BE35
  FFF7BE2E  FD74C105          tst     #5, r1
  FFF7BE32  13                beq.s   loc_FFF7BE35  ; XREF OUT: 0xFFF7BE35:loc_FFF7BE35
  FFF7BE33  6623              mov.l   #2, r3
loc_FFF7BE35:
  ; XREF IN: 0xFFF7BE2D(Code_Near_Jump), 0xFFF7BE32(Code_Near_Jump)
  FFF7BE35  6812              shlr    #1, r2
  FFF7BE37  7E41              rorc    r1
  FFF7BE39  7722FFFFDF        and     #-200001h, r2
  FFF7BE3E  6D5E              shll    #15h, r14
  FFF7BE40  57E2              or      r14, r2
  FFF7BE42  4B31              add     r3, r1
  FFF7BE44  FD742200          adc     #0, r2
  FFF7BE48  681F              shlr    #1, r15
  FFF7BE4A  7E42              rorc    r2
  FFF7BE4C  7E41              rorc    r1
  FFF7BE4E  3F6702            rtsd    #8, r6-r7
  FFF7BE51  681F              shlr    #1, r15
  FFF7BE53  7E42              rorc    r2
  FFF7BE55  7E41              rorc    r1
  FFF7BE57  3F6702            rtsd    #8, r6-r7
loc_FFF7BE5A:
  ; XREF IN: 0xFFF7BD93(Code_Near_Jump)
  FFF7BE5A  5712              or      r1, r2
  FFF7BE5C  2116              bne.b   loc_FFF7BE72  ; XREF OUT: 0xFFF7BE72:loc_FFF7BE72
  FFF7BE5E  5734              or      r3, r4
  FFF7BE60  5754              or      r5, r4
  FFF7BE62  2010              beq.b   loc_FFF7BE72  ; XREF OUT: 0xFFF7BE72:loc_FFF7BE72
loc_FFF7BE64:
  ; XREF IN: 0xFFF7BE1E(Code_Near_Jump)
  FFF7BE64  FB2E0000E0        mov.l   #-200000h, r2
  FFF7BE69  6601              mov.l   #0, r1
  FFF7BE6B  681F              shlr    #1, r15
  FFF7BE6D  7E42              rorc    r2
  FFF7BE6F  3F6702            rtsd    #8, r6-r7
loc_FFF7BE72:
  ; XREF IN: 0xFFF7BE5C(Code_Near_Jump), 0xFFF7BE62(Code_Near_Jump)
  FFF7BE72  FB220000F87F      mov.l   #7FF80000h, r2
  FFF7BE78  6601              mov.l   #0, r1
  FFF7BE7A  3F6702            rtsd    #8, r6-r7
loc_FFF7BE7D:
  ; XREF IN: 0xFFF7BD98(Code_Near_Jump)
  FFF7BE7D  EF46              mov.l   r4, r6
  FFF7BE7F  5736              or      r3, r6
  FFF7BE81  210D              bne.b   loc_FFF7BE8E  ; XREF OUT: 0xFFF7BE8E:loc_FFF7BE8E
loc_FFF7BE83:
  ; XREF IN: 0xFFF7BE90(Code_Near_Jump), 0xFFF7BF08(Code_Near_Jump)
  FFF7BE83  6602              mov.l   #0, r2
  FFF7BE85  6601              mov.l   #0, r1
  FFF7BE87  681F              shlr    #1, r15
  FFF7BE89  7E42              rorc    r2
  FFF7BE8B  3F6702            rtsd    #8, r6-r7
loc_FFF7BE8E:
  ; XREF IN: 0xFFF7BE81(Code_Near_Jump)
  FFF7BE8E  610E              cmp     #0, r14
  FFF7BE90  20F3              beq.b   loc_FFF7BE83  ; XREF OUT: 0xFFF7BE83:loc_FFF7BE83
  FFF7BE92  6215              add     #1, r5
  FFF7BE94  6104              cmp     #0, r4
  FFF7BE96  2110              bne.b   loc_FFF7BEA6  ; XREF OUT: 0xFFF7BEA6:loc_FFF7BEA6
  FFF7BE98  FD7CC30000C0      tst     #-400000h, r3
  FFF7BE9E  18                bne.s   loc_FFF7BEA6  ; XREF OUT: 0xFFF7BEA6:loc_FFF7BEA6
  FFF7BE9F  EF34              mov.l   r3, r4
  FFF7BEA1  6603              mov.l   #0, r3
  FFF7BEA3  7155E0            add     #-20h, r5, r5
loc_FFF7BEA6:
  ; XREF IN: 0xFFF7BE96(Code_Near_Jump), 0xFFF7BE9E(Code_Near_Jump)
  FFF7BEA6  FD74C4C0          tst     #-40h, r4
  FFF7BEAA  210E              bne.b   loc_FFF7BEB8  ; XREF OUT: 0xFFF7BEB8:loc_FFF7BEB8
  FFF7BEAC  6D04              shll    #10h, r4
  FFF7BEAE  FD9036            shlr    #10h, r3, r6
  FFF7BEB1  6D03              shll    #10h, r3
  FFF7BEB3  5764              or      r6, r4
  FFF7BEB5  7155F0            add     #-10h, r5, r5
loc_FFF7BEB8:
  ; XREF IN: 0xFFF7BEAA(Code_Near_Jump)
  FFF7BEB8  FD78C400C0        tst     #-4000h, r4
  FFF7BEBD  210E              bne.b   loc_FFF7BECB  ; XREF OUT: 0xFFF7BECB:loc_FFF7BECB
  FFF7BEBF  6C84              shll    #8, r4
  FFF7BEC1  FD9836            shlr    #18h, r3, r6
  FFF7BEC4  6C83              shll    #8, r3
  FFF7BEC6  5764              or      r6, r4
  FFF7BEC8  7155F8            add     #-8, r5, r5
loc_FFF7BECB:
  ; XREF IN: 0xFFF7BEBD(Code_Near_Jump)
  FFF7BECB  FD7CC40000FC      tst     #-40000h, r4
  FFF7BED1  210E              bne.b   loc_FFF7BEDF  ; XREF OUT: 0xFFF7BEDF:loc_FFF7BEDF
  FFF7BED3  6C44              shll    #4, r4
  FFF7BED5  FD9C36            shlr    #1Ch, r3, r6
  FFF7BED8  6C43              shll    #4, r3
  FFF7BEDA  5764              or      r6, r4
  FFF7BEDC  7155FC            add     #-4, r5, r5
loc_FFF7BEDF:
  ; XREF IN: 0xFFF7BED1(Code_Near_Jump)
  FFF7BEDF  FD7CC40000F0      tst     #-100000h, r4
  FFF7BEE5  210D              bne.b   loc_FFF7BEF2  ; XREF OUT: 0xFFF7BEF2:loc_FFF7BEF2
  FFF7BEE7  6C13              shll    #1, r3
  FFF7BEE9  7E54              rolc    r4
  FFF7BEEB  6C13              shll    #1, r3
  FFF7BEED  7E54              rolc    r4
  FFF7BEEF  7155FE            add     #-2, r5, r5
loc_FFF7BEF2:
  ; XREF IN: 0xFFF7BEE5(Code_Near_Jump)
  FFF7BEF2  FD7CC40000E0      tst     #-200000h, r4
  FFF7BEF8  18                bne.s   loc_FFF7BF00  ; XREF OUT: 0xFFF7BF00:loc_FFF7BF00
  FFF7BEF9  6C13              shll    #1, r3
  FFF7BEFB  7E54              rolc    r4
  FFF7BEFD  7155FF            add     #-1, r5, r5
loc_FFF7BF00:
  ; XREF IN: 0xFFF7BEF8(Code_Near_Jump)
  FFF7BF00  38A0FE            bra.w   loc_FFF7BDA0  ; XREF OUT: 0xFFF7BDA0:loc_FFF7BDA0
loc_FFF7BF03:
  ; XREF IN: 0xFFF7BE24(Code_Near_Jump)
  FFF7BF03  750ECB            cmp     #-35h, r14
  FFF7BF06  2805              bge.b   loc_FFF7BF0B  ; XREF OUT: 0xFFF7BF0B:loc_FFF7BF0B
  FFF7BF08  387BFF            bra.w   loc_FFF7BE83  ; XREF OUT: 0xFFF7BE83:loc_FFF7BE83
loc_FFF7BF0B:
  ; XREF IN: 0xFFF7BF06(Code_Near_Jump)
  FFF7BF0B  71EEFF            add     #-1, r14, r14
  FFF7BF0E  750EE0            cmp     #-20h, r14
  FFF7BF11  2A10              bgt.b   loc_FFF7BF21  ; XREF OUT: 0xFFF7BF21:loc_FFF7BF21
  FFF7BF13  6101              cmp     #0, r1
  FFF7BF15  FCDB31            scne.l  r3
  FFF7BF18  5732              or      r3, r2
  FFF7BF1A  EF21              mov.l   r2, r1
  FFF7BF1C  6602              mov.l   #0, r2
  FFF7BF1E  71EE20            add     #20h, r14, r14 ; ' '
loc_FFF7BF21:
  ; XREF IN: 0xFFF7BF11(Code_Near_Jump)
  FFF7BF21  FC0713            neg     r1, r3
  FFF7BF24  FC3713            xor     r1, r3
  FFF7BF27  7E1E              neg     r14
  FFF7BF29  FD60E1            shlr    r14, r1
  FFF7BF2C  FD60E3            shlr    r14, r3
  FFF7BF2F  EF24              mov.l   r2, r4
  FFF7BF31  FD60E2            shlr    r14, r2
  FFF7BF34  7E1E              neg     r14
  FFF7BF36  71EE20            add     #20h, r14, r14 ; ' '
  FFF7BF39  FD62E4            shll    r14, r4
  FFF7BF3C  5741              or      r4, r1
  FFF7BF3E  6813              shlr    #1, r3
  FFF7BF40  FCDB32            scgeu.l r3
  FFF7BF43  5713              or      r1, r3
  FFF7BF45  660E              mov.l   #0, r14
  FFF7BF47  38E0FE            bra.w   loc_FFF7BE27  ; XREF OUT: 0xFFF7BE27:loc_FFF7BE27
