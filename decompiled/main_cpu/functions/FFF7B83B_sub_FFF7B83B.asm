; ============================================================================
; Function: sub_FFF7B83B
; Address:  0xFFF7B83B - 0xFFF7BAA9 (size=622 bytes, chunks=1)
; Callers (75):
;   <- 0xFFF1B134 (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF1B24C (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF54221 (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF54249 (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF54328 (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF544A4 (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF5B1D9 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B226 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B273 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B2C0 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B302 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B32A (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5C830 (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5C886 (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5C8CA (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5C930 (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5C975 (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5C9E1 (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF7AC7F (sub_FFF7AC43) [Code_Near_Call]
;   <- 0xFFF7ACA1 (sub_FFF7AC43) [Code_Near_Call]
;   <- 0xFFF7ACC3 (sub_FFF7AC43) [Code_Near_Call]
;   <- 0xFFF7ACE5 (sub_FFF7AC43) [Code_Near_Call]
;   <- 0xFFF7AD07 (sub_FFF7AC43) [Code_Near_Call]
;   <- 0xFFF7AD29 (sub_FFF7AC43) [Code_Near_Call]
;   <- 0xFFF7AD62 (sub_FFF7AC43) [Code_Near_Call]
;   <- 0xFFF7AD7A (sub_FFF7AC43) [Code_Near_Call]
;   <- 0xFFF7AD92 (sub_FFF7AC43) [Code_Near_Call]
;   <- 0xFFF7AE19 (sub_FFF7ADB7) [Code_Near_Call]
;   <- 0xFFF7AE21 (sub_FFF7ADB7) [Code_Near_Call]
;   <- 0xFFF7AE8D (sub_FFF7AE42) [Code_Near_Call]
;   <- 0xFFF7AEA7 (sub_FFF7AE42) [Code_Near_Call]
;   <- 0xFFF7AEC1 (sub_FFF7AE42) [Code_Near_Call]
;   <- 0xFFF7AEDB (sub_FFF7AE42) [Code_Near_Call]
;   <- 0xFFF7AEF5 (sub_FFF7AE42) [Code_Near_Call]
;   <- 0xFFF7AF10 (sub_FFF7AE42) [Code_Near_Call]
;   <- 0xFFF7AF24 (sub_FFF7AE42) [Code_Near_Call]
;   <- 0xFFF7AF44 (sub_FFF7AE42) [Code_Near_Call]
;   <- 0xFFF7AF54 (sub_FFF7AE42) [Code_Near_Call]
;   <- 0xFFF7AF68 (sub_FFF7AE42) [Code_Near_Call]
;   <- 0xFFF7AF81 (sub_FFF7AE42) [Code_Near_Jump]
;   <- 0xFFF7B059 (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B0B3 (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B115 (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B162 (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B181 (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B202 (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B260 (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B2C6 (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B317 (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7BF86 (sub_FFF7BF4A) [Code_Near_Call]
;   ... (25 more callers)
; ============================================================================

sub_FFF7B83B:
  ; XREF IN: 0xFFF1B134(Code_Near_Call), 0xFFF1B24C(Code_Near_Call), 0xFFF54221(Code_Near_Call), 0xFFF54249(Code_Near_Call), 0xFFF54328(Code_Near_Call), 0xFFF544A4(Code_Near_Call), 0xFFF5B1D9(Code_Near_Call), 0xFFF5B226(Code_Near_Call), ... (+67)
  FFF7B83B  6E67              pushm   r6-r7
  FFF7B83D  EF25              mov.l   r2, r5
  FFF7B83F  FC3745            xor     r4, r5
  FFF7B842  FCDB57            scn.l   r5
  FFF7B845  7E15              neg     r5
  FFF7B847  6C11              shll    #1, r1
  FFF7B849  7E52              rolc    r2
  FFF7B84B  7E55              rolc    r5
  FFF7B84D  6C13              shll    #1, r3
  FFF7B84F  7E54              rolc    r4
  FFF7B851  7E55              rolc    r5
  FFF7B853  4724              cmp     r2, r4
  FFF7B855  240A              bgtu.b  loc_FFF7B85F  ; XREF OUT: 0xFFF7B85F:loc_FFF7B85F
  FFF7B857  1D                bne.s   loc_FFF7B85C  ; XREF OUT: 0xFFF7B85C:loc_FFF7B85C
  FFF7B858  4713              cmp     r1, r3
  FFF7B85A  2405              bgtu.b  loc_FFF7B85F  ; XREF OUT: 0xFFF7B85F:loc_FFF7B85F
loc_FFF7B85C:
  ; XREF IN: 0xFFF7B857(Code_Near_Jump)
  FFF7B85C  6A15              shar    #1, r5
  FFF7B85E  0F                bra.s   loc_FFF7B865  ; XREF OUT: 0xFFF7B865:loc_FFF7B865
loc_FFF7B85F:
  ; XREF IN: 0xFFF7B855(Code_Near_Jump), 0xFFF7B85A(Code_Near_Jump)
  FFF7B85F  FC4324            xchg    r2, r4
  FFF7B862  FC4313            xchg    r1, r3
loc_FFF7B865:
  ; XREF IN: 0xFFF7B85E(Code_Near_Jump)
  FFF7B865  EF26              mov.l   r2, r6
  FFF7B867  EF47              mov.l   r4, r7
  FFF7B869  6956              shlr    #15h, r6
  FFF7B86B  6957              shlr    #15h, r7
  FFF7B86D  7722FFFF1F        and     #1FFFFFh, r2
  FFF7B872  7724FFFF1F        and     #1FFFFFh, r4
  FFF7B877  7606FF07          cmp     #7FFh, r6
  FFF7B87B  3ADE00            beq.w   loc_FFF7B959  ; XREF OUT: 0xFFF7B959:loc_FFF7B959
  FFF7B87E  6107              cmp     #0, r7
  FFF7B880  3AF600            beq.w   loc_FFF7B976  ; XREF OUT: 0xFFF7B976:loc_FFF7B976
  FFF7B883  7734000020        or      #200000h, r4
loc_FFF7B888:
  ; XREF IN: 0xFFF7BA94(Code_Near_Jump)
  FFF7B888  7732000020        or      #200000h, r2
  FFF7B88D  6C11              shll    #1, r1
  FFF7B88F  7E52              rolc    r2
  FFF7B891  6C11              shll    #1, r1
  FFF7B893  7E52              rolc    r2
  FFF7B895  6C13              shll    #1, r3
  FFF7B897  7E54              rolc    r4
  FFF7B899  6C13              shll    #1, r3
  FFF7B89B  7E54              rolc    r4
  FFF7B89D  4367              sub     r6, r7
  FFF7B89F  2056              beq.b   loc_FFF7B8F5  ; XREF OUT: 0xFFF7B8F5:loc_FFF7B8F5
  FFF7B8A1  7507CA            cmp     #-36h, r7
  FFF7B8A4  2805              bge.b   loc_FFF7B8A9  ; XREF OUT: 0xFFF7B8A9:loc_FFF7B8A9
  FFF7B8A6  389900            bra.w   loc_FFF7B93F  ; XREF OUT: 0xFFF7B93F:loc_FFF7B93F
loc_FFF7B8A9:
  ; XREF IN: 0xFFF7B8A4(Code_Near_Jump)
  FFF7B8A9  7507E0            cmp     #-20h, r7
  FFF7B8AC  2B21              ble.b   loc_FFF7B8CD  ; XREF OUT: 0xFFF7B8CD:loc_FFF7B8CD
  FFF7B8AE  7E17              neg     r7
  FFF7B8B0  FC073E            neg     r3, r14
  FFF7B8B3  FC373E            xor     r3, r14
  FFF7B8B6  FD6073            shlr    r7, r3
  FFF7B8B9  FD607E            shlr    r7, r14
  FFF7B8BC  EF4F              mov.l   r4, r15
  FFF7B8BE  FD6074            shlr    r7, r4
  FFF7B8C1  7E17              neg     r7
  FFF7B8C3  717720            add     #20h, r7, r7 ; ' '
  FFF7B8C6  FD627F            shll    r7, r15
  FFF7B8C9  57F3              or      r15, r3
  FFF7B8CB  2E23              bra.b   loc_FFF7B8EE  ; XREF OUT: 0xFFF7B8EE:loc_FFF7B8EE
loc_FFF7B8CD:
  ; XREF IN: 0xFFF7B8AC(Code_Near_Jump)
  FFF7B8CD  6103              cmp     #0, r3
  FFF7B8CF  FCDBE1            scne.l  r14
  FFF7B8D2  EF43              mov.l   r4, r3
  FFF7B8D4  57E3              or      r14, r3
  FFF7B8D6  6604              mov.l   #0, r4
  FFF7B8D8  7507E0            cmp     #-20h, r7
  FFF7B8DB  201A              beq.b   loc_FFF7B8F5  ; XREF OUT: 0xFFF7B8F5:loc_FFF7B8F5
  FFF7B8DD  FC073E            neg     r3, r14
  FFF7B8E0  FC373E            xor     r3, r14
  FFF7B8E3  717720            add     #20h, r7, r7 ; ' '
  FFF7B8E6  7E17              neg     r7
  FFF7B8E8  FD6073            shlr    r7, r3
  FFF7B8EB  FD607E            shlr    r7, r14
loc_FFF7B8EE:
  ; XREF IN: 0xFFF7B8CB(Code_Near_Jump)
  FFF7B8EE  681E              shlr    #1, r14
  FFF7B8F0  FCDBE2            scgeu.l r14
  FFF7B8F3  57E3              or      r14, r3
loc_FFF7B8F5:
  ; XREF IN: 0xFFF7B89F(Code_Near_Jump), 0xFFF7B8DB(Code_Near_Jump)
  FFF7B8F5  6105              cmp     #0, r5
  FFF7B8F7  2805              bge.b   loc_FFF7B8FC  ; XREF OUT: 0xFFF7B8FC:loc_FFF7B8FC
  FFF7B8F9  38B900            bra.w   loc_FFF7B9B2  ; XREF OUT: 0xFFF7B9B2:loc_FFF7B9B2
loc_FFF7B8FC:
  ; XREF IN: 0xFFF7B8F7(Code_Near_Jump)
  FFF7B8FC  4B31              add     r3, r1
  FFF7B8FE  FC0B42            adc     r4, r2
  FFF7B901  740200000001      cmp     #1000000h, r2
  FFF7B907  2905              blt.b   loc_FFF7B90C  ; XREF OUT: 0xFFF7B90C:loc_FFF7B90C
  FFF7B909  388900            bra.w   loc_FFF7B992  ; XREF OUT: 0xFFF7B992:loc_FFF7B992
loc_FFF7B90C:
  ; XREF IN: 0xFFF7B907(Code_Near_Jump), 0xFFF7B969(Code_Near_Jump), 0xFFF7B9A1(Code_Near_Jump), 0xFFF7B9C4(Code_Near_Jump), 0xFFF7BA27(Code_Near_Jump), 0xFFF7BA48(Code_Near_Jump), 0xFFF7BA5D(Code_Near_Jump)
  FFF7B90C  6812              shlr    #1, r2
  FFF7B90E  7E41              rorc    r1
  FFF7B910  FCDB32            scgeu.l r3
  FFF7B913  5731              or      r3, r1
  FFF7B915  6603              mov.l   #0, r3
  FFF7B917  FD74C102          tst     #2, r1
  FFF7B91B  10                beq.s   loc_FFF7B923  ; XREF OUT: 0xFFF7B923:loc_FFF7B923
  FFF7B91C  FD74C105          tst     #5, r1
  FFF7B920  13                beq.s   loc_FFF7B923  ; XREF OUT: 0xFFF7B923:loc_FFF7B923
  FFF7B921  6623              mov.l   #2, r3
loc_FFF7B923:
  ; XREF IN: 0xFFF7B91B(Code_Near_Jump), 0xFFF7B920(Code_Near_Jump)
  FFF7B923  6812              shlr    #1, r2
  FFF7B925  7E41              rorc    r1
  FFF7B927  7722FFFFDF        and     #-200001h, r2
  FFF7B92C  6D56              shll    #15h, r6
  FFF7B92E  5762              or      r6, r2
  FFF7B930  4B31              add     r3, r1
  FFF7B932  FD742200          adc     #0, r2
  FFF7B936  6815              shlr    #1, r5
  FFF7B938  7E42              rorc    r2
  FFF7B93A  7E41              rorc    r1
loc_FFF7B93C:
  ; XREF IN: 0xFFF7BA62(Code_Near_Jump), 0xFFF7BA8A(Code_Near_Jump)
  FFF7B93C  3F6702            rtsd    #8, r6-r7
loc_FFF7B93F:
  ; XREF IN: 0xFFF7B8A6(Code_Near_Jump)
  FFF7B93F  6812              shlr    #1, r2
  FFF7B941  7E41              rorc    r1
  FFF7B943  6812              shlr    #1, r2
  FFF7B945  7E41              rorc    r1
  FFF7B947  7722FFFFDF        and     #-200001h, r2
loc_FFF7B94C:
  ; XREF IN: 0xFFF7B963(Code_Near_Jump), 0xFFF7B981(Code_Near_Jump), 0xFFF7B989(Code_Near_Jump), 0xFFF7B98D(Code_Near_Jump), 0xFFF7BA8D(Code_Near_Jump), 0xFFF7BAA6(Code_Near_Jump)
  FFF7B94C  6D56              shll    #15h, r6
  FFF7B94E  5762              or      r6, r2
  FFF7B950  6815              shlr    #1, r5
  FFF7B952  7E42              rorc    r2
  FFF7B954  7E41              rorc    r1
  FFF7B956  3F6702            rtsd    #8, r6-r7
loc_FFF7B959:
  ; XREF IN: 0xFFF7B87B(Code_Near_Jump)
  FFF7B959  EF24              mov.l   r2, r4
  FFF7B95B  5714              or      r1, r4
  FFF7B95D  6104              cmp     #0, r4
  FFF7B95F  210C              bne.b   loc_FFF7B96B  ; XREF OUT: 0xFFF7B96B:loc_FFF7B96B
  FFF7B961  6105              cmp     #0, r5
  FFF7B963  26E9              bpz.b   loc_FFF7B94C  ; XREF OUT: 0xFFF7B94C:loc_FFF7B94C
  FFF7B965  7607FF07          cmp     #7FFh, r7
  FFF7B969  21A3              bne.b   loc_FFF7B90C  ; XREF OUT: 0xFFF7B90C:loc_FFF7B90C
loc_FFF7B96B:
  ; XREF IN: 0xFFF7B95F(Code_Near_Jump)
  FFF7B96B  FB220000F87F      mov.l   #7FF80000h, r2
  FFF7B971  6601              mov.l   #0, r1
  FFF7B973  3F6702            rtsd    #8, r6-r7
loc_FFF7B976:
  ; XREF IN: 0xFFF7B880(Code_Near_Jump)
  FFF7B976  EF4E              mov.l   r4, r14
  FFF7B978  573E              or      r3, r14
  FFF7B97A  610E              cmp     #0, r14
  FFF7B97C  3BFD00            bne.w   loc_FFF7BA79  ; XREF OUT: 0xFFF7BA79:loc_FFF7BA79
  FFF7B97F  6106              cmp     #0, r6
  FFF7B981  21CB              bne.b   loc_FFF7B94C  ; XREF OUT: 0xFFF7B94C:loc_FFF7B94C
  FFF7B983  EF2E              mov.l   r2, r14
  FFF7B985  571E              or      r1, r14
  FFF7B987  610E              cmp     #0, r14
  FFF7B989  21C3              bne.b   loc_FFF7B94C  ; XREF OUT: 0xFFF7B94C:loc_FFF7B94C
  FFF7B98B  6105              cmp     #0, r5
  FFF7B98D  26BF              bpz.b   loc_FFF7B94C  ; XREF OUT: 0xFFF7B94C:loc_FFF7B94C
  FFF7B98F  3F6702            rtsd    #8, r6-r7
loc_FFF7B992:
  ; XREF IN: 0xFFF7B909(Code_Near_Jump)
  FFF7B992  6812              shlr    #1, r2
  FFF7B994  7E41              rorc    r1
  FFF7B996  FCDBE2            scgeu.l r14
  FFF7B999  57E1              or      r14, r1
  FFF7B99B  6216              add     #1, r6
  FFF7B99D  7606FF07          cmp     #7FFh, r6
  FFF7B9A1  3B6BFF            bne.w   loc_FFF7B90C  ; XREF OUT: 0xFFF7B90C:loc_FFF7B90C
  FFF7B9A4  FB2E0000E0        mov.l   #-200000h, r2
  FFF7B9A9  6601              mov.l   #0, r1
  FFF7B9AB  6815              shlr    #1, r5
  FFF7B9AD  7E42              rorc    r2
  FFF7B9AF  3F6702            rtsd    #8, r6-r7
loc_FFF7B9B2:
  ; XREF IN: 0xFFF7B8F9(Code_Near_Jump)
  FFF7B9B2  4331              sub     r3, r1
  FFF7B9B4  FC0342            sbb     r4, r2
  FFF7B9B7  6102              cmp     #0, r2
  FFF7B9B9  3AA700            beq.w   loc_FFF7BA60  ; XREF OUT: 0xFFF7BA60:loc_FFF7BA60
  FFF7B9BC  740200008000      cmp     #800000h, r2
  FFF7B9C2  2905              blt.b   loc_FFF7B9C7  ; XREF OUT: 0xFFF7B9C7:loc_FFF7B9C7
  FFF7B9C4  3848FF            bra.w   loc_FFF7B90C  ; XREF OUT: 0xFFF7B90C:loc_FFF7B90C
loc_FFF7B9C7:
  ; XREF IN: 0xFFF7B9C2(Code_Near_Jump), 0xFFF7BA6C(Code_Near_Jump), 0xFFF7BA76(Code_Near_Jump)
  FFF7B9C7  FD78C200FF        tst     #-100h, r2
  FFF7B9CC  210E              bne.b   loc_FFF7B9DA  ; XREF OUT: 0xFFF7B9DA:loc_FFF7B9DA
  FFF7B9CE  6D02              shll    #10h, r2
  FFF7B9D0  FD9013            shlr    #10h, r1, r3
  FFF7B9D3  6D01              shll    #10h, r1
  FFF7B9D5  5732              or      r3, r2
  FFF7B9D7  7166F0            add     #-10h, r6, r6
loc_FFF7B9DA:
  ; XREF IN: 0xFFF7B9CC(Code_Near_Jump)
  FFF7B9DA  FD7CC20000FF      tst     #-10000h, r2
  FFF7B9E0  210E              bne.b   loc_FFF7B9EE  ; XREF OUT: 0xFFF7B9EE:loc_FFF7B9EE
  FFF7B9E2  6C82              shll    #8, r2
  FFF7B9E4  FD9813            shlr    #18h, r1, r3
  FFF7B9E7  6C81              shll    #8, r1
  FFF7B9E9  5732              or      r3, r2
  FFF7B9EB  7166F8            add     #-8, r6, r6
loc_FFF7B9EE:
  ; XREF IN: 0xFFF7B9E0(Code_Near_Jump)
  FFF7B9EE  FD7CC20000F0      tst     #-100000h, r2
  FFF7B9F4  210E              bne.b   loc_FFF7BA02  ; XREF OUT: 0xFFF7BA02:loc_FFF7BA02
  FFF7B9F6  6C42              shll    #4, r2
  FFF7B9F8  FD9C13            shlr    #1Ch, r1, r3
  FFF7B9FB  6C41              shll    #4, r1
  FFF7B9FD  5732              or      r3, r2
  FFF7B9FF  7166FC            add     #-4, r6, r6
loc_FFF7BA02:
  ; XREF IN: 0xFFF7B9F4(Code_Near_Jump)
  FFF7BA02  FD7CC20000C0      tst     #-400000h, r2
  FFF7BA08  210D              bne.b   loc_FFF7BA15  ; XREF OUT: 0xFFF7BA15:loc_FFF7BA15
  FFF7BA0A  6C11              shll    #1, r1
  FFF7BA0C  7E52              rolc    r2
  FFF7BA0E  6C11              shll    #1, r1
  FFF7BA10  7E52              rolc    r2
  FFF7BA12  7166FE            add     #-2, r6, r6
loc_FFF7BA15:
  ; XREF IN: 0xFFF7BA08(Code_Near_Jump)
  FFF7BA15  FD7CC2000080      tst     #-800000h, r2
  FFF7BA1B  18                bne.s   loc_FFF7BA23  ; XREF OUT: 0xFFF7BA23:loc_FFF7BA23
  FFF7BA1C  6C11              shll    #1, r1
  FFF7BA1E  7E52              rolc    r2
  FFF7BA20  7166FF            add     #-1, r6, r6
loc_FFF7BA23:
  ; XREF IN: 0xFFF7BA1B(Code_Near_Jump)
  FFF7BA23  6106              cmp     #0, r6
  FFF7BA25  2B05              ble.b   loc_FFF7BA2A  ; XREF OUT: 0xFFF7BA2A:loc_FFF7BA2A
  FFF7BA27  38E5FE            bra.w   loc_FFF7B90C  ; XREF OUT: 0xFFF7B90C:loc_FFF7B90C
loc_FFF7BA2A:
  ; XREF IN: 0xFFF7BA25(Code_Near_Jump)
  FFF7BA2A  7166FF            add     #-1, r6, r6
  FFF7BA2D  7506E0            cmp     #-20h, r6
  FFF7BA30  2B1B              ble.b   loc_FFF7BA4B  ; XREF OUT: 0xFFF7BA4B:loc_FFF7BA4B
  FFF7BA32  EF23              mov.l   r2, r3
  FFF7BA34  7E16              neg     r6
  FFF7BA36  FD6061            shlr    r6, r1
  FFF7BA39  FD6062            shlr    r6, r2
  FFF7BA3C  7E16              neg     r6
  FFF7BA3E  716620            add     #20h, r6, r6 ; ' '
  FFF7BA41  FD6263            shll    r6, r3
  FFF7BA44  5731              or      r3, r1
  FFF7BA46  6606              mov.l   #0, r6
  FFF7BA48  38C4FE            bra.w   loc_FFF7B90C  ; XREF OUT: 0xFFF7B90C:loc_FFF7B90C
loc_FFF7BA4B:
  ; XREF IN: 0xFFF7BA30(Code_Near_Jump)
  FFF7BA4B  EF21              mov.l   r2, r1
  FFF7BA4D  6602              mov.l   #0, r2
  FFF7BA4F  7506E0            cmp     #-20h, r6
  FFF7BA52  11                beq.s   loc_FFF7BA5B  ; XREF OUT: 0xFFF7BA5B:loc_FFF7BA5B
  FFF7BA53  716620            add     #20h, r6, r6 ; ' '
  FFF7BA56  7E16              neg     r6
  FFF7BA58  FD6061            shlr    r6, r1
loc_FFF7BA5B:
  ; XREF IN: 0xFFF7BA52(Code_Near_Jump)
  FFF7BA5B  6606              mov.l   #0, r6
  FFF7BA5D  38AFFE            bra.w   loc_FFF7B90C  ; XREF OUT: 0xFFF7B90C:loc_FFF7B90C
loc_FFF7BA60:
  ; XREF IN: 0xFFF7B9B9(Code_Near_Jump)
  FFF7BA60  6101              cmp     #0, r1
  FFF7BA62  3ADAFE            beq.w   loc_FFF7B93C  ; XREF OUT: 0xFFF7B93C:loc_FFF7B93C
  FFF7BA65  FD70C1000000FF    tst     #-1000000h, r1
  FFF7BA6C  3B5BFF            bne.w   loc_FFF7B9C7  ; XREF OUT: 0xFFF7B9C7:loc_FFF7B9C7
  FFF7BA6F  EF12              mov.l   r1, r2
  FFF7BA71  7166E0            add     #-20h, r6, r6
  FFF7BA74  6601              mov.l   #0, r1
  FFF7BA76  3851FF            bra.w   loc_FFF7B9C7  ; XREF OUT: 0xFFF7B9C7:loc_FFF7B9C7
loc_FFF7BA79:
  ; XREF IN: 0xFFF7B97C(Code_Near_Jump)
  FFF7BA79  6106              cmp     #0, r6
  FFF7BA7B  2115              bne.b   loc_FFF7BA90  ; XREF OUT: 0xFFF7BA90:loc_FFF7BA90
  FFF7BA7D  6105              cmp     #0, r5
  FFF7BA7F  2818              bge.b   loc_FFF7BA97  ; XREF OUT: 0xFFF7BA97:loc_FFF7BA97
  FFF7BA81  4331              sub     r3, r1
  FFF7BA83  FC0342            sbb     r4, r2
  FFF7BA86  EF23              mov.l   r2, r3
  FFF7BA88  5713              or      r1, r3
  FFF7BA8A  3AB2FE            beq.w   loc_FFF7B93C  ; XREF OUT: 0xFFF7B93C:loc_FFF7B93C
  FFF7BA8D  38BFFE            bra.w   loc_FFF7B94C  ; XREF OUT: 0xFFF7B94C:loc_FFF7B94C
loc_FFF7BA90:
  ; XREF IN: 0xFFF7BA7B(Code_Near_Jump)
  FFF7BA90  6C13              shll    #1, r3
  FFF7BA92  7E54              rolc    r4
  FFF7BA94  38F4FD            bra.w   loc_FFF7B888  ; XREF OUT: 0xFFF7B888:loc_FFF7B888
loc_FFF7BA97:
  ; XREF IN: 0xFFF7BA7F(Code_Near_Jump)
  FFF7BA97  4B31              add     r3, r1
  FFF7BA99  FC0B42            adc     r4, r2
  FFF7BA9C  7702000020        cmp     #200000h, r2
  FFF7BAA1  FCDB38            scge.l  r3
  FFF7BAA4  4B36              add     r3, r6
  FFF7BAA6  38A6FE            bra.w   loc_FFF7B94C  ; XREF OUT: 0xFFF7B94C:loc_FFF7B94C
