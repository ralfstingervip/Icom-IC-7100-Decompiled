; ============================================================================
; Function: sub_FFF622F0
; Address:  0xFFF622F0 - 0xFFF62578 (size=648 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF63AE4 (sub_FFF63AAA) [Code_Near_Call]
; Strings referenced (8):
;   0xFFF9F0B8: 'LIST'
;   0xFFF9F078: 'INFO'
;   0xFFF9F0BD: 'ICRD'
;   0xFFF9F07D: 'INAM'
;   0xFFF9F082: 'ICMT'
;   0xFFF9F0C2: 'ISFT'
;   0xFFF9F0C7: 'IC-7100 Ver'
;   0xFFF9F0D3: '1.11'
; ============================================================================

sub_FFF622F0:
  ; XREF IN: 0xFFF63AE4(Code_Near_Call)
  FFF622F0  6E6D              pushm   r6-r13
  FFF622F2  6040              sub     #4, sp
  FFF622F4  EF28              mov.l   r2, r8
  FFF622F6  EF16              mov.l   r1, r6
  FFF622F8  FB22B8F0F9FF      mov.l   #aList, r2; "LIST"  ; XREF OUT: 0xFFF9F0B8:aList
  FFF622FE  6653              mov.l   #5, r3
  FFF62300  E301              mov.l   r1, 4+var_4[sp]
  FFF62302  7F87              smovu
  FFF62304  6246              add     #4, r6
  FFF62306  660B              mov.l   #0, r11
  FFF62308  EF6D              mov.l   r6, r13
  FFF6230A  FD206B            mov.b   r11, [r6+]
  FFF6230D  FD206B            mov.b   r11, [r6+]
  FFF62310  FD206B            mov.b   r11, [r6+]
  FFF62313  FD206B            mov.b   r11, [r6+]
  FFF62316  FB2278F0F9FF      mov.l   #aInfo, r2; "INFO"  ; XREF OUT: 0xFFF9F078:aInfo
  FFF6231C  EF61              mov.l   r6, r1
  FFF6231E  6653              mov.l   #5, r3
  FFF62320  7F87              smovu
  FFF62322  6246              add     #4, r6
  FFF62324  FB22BDF0F9FF      mov.l   #aIcrd, r2; "ICRD"  ; XREF OUT: 0xFFF9F0BD:aIcrd
  FFF6232A  EF61              mov.l   r6, r1
  FFF6232C  6653              mov.l   #5, r3
  FFF6232E  7F87              smovu
  FFF62330  6246              add     #4, r6
  FFF62332  66B5              mov.l   #0Bh, r5
  FFF62334  FD2065            mov.b   r5, [r6+]
  FFF62337  FD206B            mov.b   r11, [r6+]
  FFF6233A  FD206B            mov.b   r11, [r6+]
  FFF6233D  FD206B            mov.b   r11, [r6+]
  FFF62340  718A15            add     #15h, r8, r10
  FFF62343  EFA2              mov.l   r10, r2
  FFF62345  66A3              mov.l   #0Ah, r3
  FFF62347  EF61              mov.l   r6, r1
  FFF62349  7F8F              smovf
  FFF6234B  62A6              add     #0Ah, r6
  FFF6234D  FD206B            mov.b   r11, [r6+]
  FFF62350  FD206B            mov.b   r11, [r6+]
  FFF62353  5885              movu.b  [r8], r5
  FFF62355  6105              cmp     #0, r5
  FFF62357  3ADA01            beq.w   loc_FFF62531  ; XREF OUT: 0xFFF62531:loc_FFF62531
  FFF6235A  FB227DF0F9FF      mov.l   #aInam, r2; "INAM"  ; XREF OUT: 0xFFF9F07D:aInam
  FFF62360  EF61              mov.l   r6, r1
  FFF62362  6653              mov.l   #5, r3
  FFF62364  7F87              smovu
  FFF62366  6246              add     #4, r6
  FFF62368  754546            mov.l   #46h, r5 ; 'F'
  FFF6236B  FD2065            mov.b   r5, [r6+]
  FFF6236E  FD206B            mov.b   r11, [r6+]
  FFF62371  6607              mov.l   #0, r7
  FFF62373  FD206B            mov.b   r11, [r6+]
  FFF62376  FF0C77            sub     r7, r7, r12
  FFF62379  FD206B            mov.b   r11, [r6+]
  FFF6237C  5BC1              movu.b  r12, r1
  FFF6237E  FB96FF            mov.l   #-1, r9
  FFF62381  4B61              add     r6, r1
  FFF62383  FB2231CEF9FF      mov.l   #(aFmtDatalistic7+0Ch), r2; "IC-7100 Voice Recorder Data"  ; XREF OUT: 0xFFF9CE31
  FFF62389  EF93              mov.l   r9, r3
  FFF6238B  7F87              smovu
  FFF6238D  71751B            add     #1Bh, r7, r5
  FFF62390  4375              sub     r7, r5
  FFF62392  5B51              movu.b  r5, r1
  FFF62394  4B61              add     r6, r1
  FFF62396  6623              mov.l   #2, r3
  FFF62398  754220            mov.l   #20h, r2 ; ' '
  FFF6239B  7F88              sstr.b
  FFF6239D  71751D            add     #1Dh, r7, r5
  FFF623A0  4375              sub     r7, r5
  FFF623A2  5B51              movu.b  r5, r1
  FFF623A4  4B61              add     r6, r1
  FFF623A6  EF82              mov.l   r8, r2
  FFF623A8  EF93              mov.l   r9, r3
  FFF623AA  7F87              smovu
  FFF623AC  717527            add     #27h, r7, r5 ; '''
  FFF623AF  4375              sub     r7, r5
  FFF623B1  5B51              movu.b  r5, r1
  FFF623B3  4B61              add     r6, r1
  FFF623B5  6613              mov.l   #1, r3
  FFF623B7  754220            mov.l   #20h, r2 ; ' '
  FFF623BA  7F88              sstr.b
  FFF623BC  717528            add     #28h, r7, r5 ; '('
  FFF623BF  4375              sub     r7, r5
  FFF623C1  5B51              movu.b  r5, r1
  FFF623C3  4B61              add     r6, r1
  FFF623C5  71820B            add     #0Bh, r8, r2
  FFF623C8  EF93              mov.l   r9, r3
  FFF623CA  7F87              smovu
  FFF623CC  71752E            add     #2Eh, r7, r5 ; '.'
  FFF623CF  4375              sub     r7, r5
  FFF623D1  5B51              movu.b  r5, r1
  FFF623D3  4B61              add     r6, r1
  FFF623D5  6613              mov.l   #1, r3
  FFF623D7  754220            mov.l   #20h, r2 ; ' '
  FFF623DA  7F88              sstr.b
  FFF623DC  71752F            add     #2Fh, r7, r5 ; '/'
  FFF623DF  4375              sub     r7, r5
  FFF623E1  5B51              movu.b  r5, r1
  FFF623E3  4B61              add     r6, r1
  FFF623E5  718212            add     #12h, r8, r2
  FFF623E8  EF93              mov.l   r9, r3
  FFF623EA  7F87              smovu
  FFF623EC  717531            add     #31h, r7, r5 ; '1'
  FFF623EF  4375              sub     r7, r5
  FFF623F1  5B51              movu.b  r5, r1
  FFF623F3  4B61              add     r6, r1
  FFF623F5  6613              mov.l   #1, r3
  FFF623F7  754220            mov.l   #20h, r2 ; ' '
  FFF623FA  7F88              sstr.b
  FFF623FC  717532            add     #32h, r7, r5 ; '2'
  FFF623FF  4375              sub     r7, r5
  FFF62401  5B51              movu.b  r5, r1
  FFF62403  4B61              add     r6, r1
  FFF62405  EFA2              mov.l   r10, r2
  FFF62407  EF93              mov.l   r9, r3
  FFF62409  7F87              smovu
  FFF6240B  71753C            add     #3Ch, r7, r5 ; '<'
  FFF6240E  4375              sub     r7, r5
  FFF62410  5B51              movu.b  r5, r1
  FFF62412  4B61              add     r6, r1
  FFF62414  6613              mov.l   #1, r3
  FFF62416  754220            mov.l   #20h, r2 ; ' '
  FFF62419  7F88              sstr.b
  FFF6241B  71743D            add     #3Dh, r7, r4 ; '='
  FFF6241E  4374              sub     r7, r4
  FFF62420  5B41              movu.b  r4, r1
  FFF62422  4B61              add     r6, r1
  FFF62424  718220            add     #20h, r8, r2 ; ' '
  FFF62427  EF93              mov.l   r9, r3
  FFF62429  7F87              smovu
  FFF6242B  717445            add     #45h, r7, r4 ; 'E'
  FFF6242E  4374              sub     r7, r4
  FFF62430  5B45              movu.b  r4, r5
  FFF62432  4B65              add     r6, r5
  FFF62434  716646            add     #46h, r6, r6 ; 'F'
  FFF62437  F85400            mov.b   #0, [r5]
  FFF6243A  FB2282F0F9FF      mov.l   #aIcmt, r2; "ICMT"  ; XREF OUT: 0xFFF9F082:aIcmt
  FFF62440  EF61              mov.l   r6, r1
  FFF62442  6653              mov.l   #5, r3
  FFF62444  7F87              smovu
  FFF62446  6246              add     #4, r6
  FFF62448  75455E            mov.l   #5Eh, r5 ; '^'
  FFF6244B  FD2065            mov.b   r5, [r6+]
  FFF6244E  FD206B            mov.b   r11, [r6+]
  FFF62451  FD206B            mov.b   r11, [r6+]
  FFF62454  FD206B            mov.b   r11, [r6+]
  FFF62457  5BC1              movu.b  r12, r1
  FFF62459  4B61              add     r6, r1
  FFF6245B  718229            add     #29h, r8, r2 ; ')'
  FFF6245E  EF93              mov.l   r9, r3
  FFF62460  7F87              smovu
  FFF62462  717418            add     #18h, r7, r4
  FFF62465  4374              sub     r7, r4
  FFF62467  5B41              movu.b  r4, r1
  FFF62469  4B61              add     r6, r1
  FFF6246B  6613              mov.l   #1, r3
  FFF6246D  754220            mov.l   #20h, r2 ; ' '
  FFF62470  7F88              sstr.b
  FFF62472  717519            add     #19h, r7, r5
  FFF62475  4375              sub     r7, r5
  FFF62477  5B51              movu.b  r5, r1
  FFF62479  4B61              add     r6, r1
  FFF6247B  718242            add     #42h, r8, r2 ; 'B'
  FFF6247E  EF93              mov.l   r9, r3
  FFF62480  7F87              smovu
  FFF62482  717522            add     #22h, r7, r5 ; '"'
  FFF62485  4375              sub     r7, r5
  FFF62487  5B51              movu.b  r5, r1
  FFF62489  4B61              add     r6, r1
  FFF6248B  6613              mov.l   #1, r3
  FFF6248D  754220            mov.l   #20h, r2 ; ' '
  FFF62490  7F88              sstr.b
  FFF62492  717523            add     #23h, r7, r5 ; '#'
  FFF62495  4375              sub     r7, r5
  FFF62497  5B51              movu.b  r5, r1
  FFF62499  4B61              add     r6, r1
  FFF6249B  71824C            add     #4Ch, r8, r2 ; 'L'
  FFF6249E  EF93              mov.l   r9, r3
  FFF624A0  7F87              smovu
  FFF624A2  71752B            add     #2Bh, r7, r5 ; '+'
  FFF624A5  4375              sub     r7, r5
  FFF624A7  5B51              movu.b  r5, r1
  FFF624A9  4B61              add     r6, r1
  FFF624AB  6613              mov.l   #1, r3
  FFF624AD  754220            mov.l   #20h, r2 ; ' '
  FFF624B0  7F88              sstr.b
  FFF624B2  71752C            add     #2Ch, r7, r5 ; ','
  FFF624B5  4375              sub     r7, r5
  FFF624B7  5B51              movu.b  r5, r1
  FFF624B9  4B61              add     r6, r1
  FFF624BB  718255            add     #55h, r8, r2 ; 'U'
  FFF624BE  EF93              mov.l   r9, r3
  FFF624C0  7F87              smovu
  FFF624C2  717534            add     #34h, r7, r5 ; '4'
  FFF624C5  4375              sub     r7, r5
  FFF624C7  5B51              movu.b  r5, r1
  FFF624C9  4B61              add     r6, r1
  FFF624CB  6613              mov.l   #1, r3
  FFF624CD  754220            mov.l   #20h, r2 ; ' '
  FFF624D0  7F88              sstr.b
  FFF624D2  717435            add     #35h, r7, r4 ; '5'
  FFF624D5  4374              sub     r7, r4
  FFF624D7  5B41              movu.b  r4, r1
  FFF624D9  4B61              add     r6, r1
  FFF624DB  71825E            add     #5Eh, r8, r2 ; '^'
  FFF624DE  EF93              mov.l   r9, r3
  FFF624E0  7F87              smovu
  FFF624E2  71753A            add     #3Ah, r7, r5 ; ':'
  FFF624E5  4375              sub     r7, r5
  FFF624E7  5B51              movu.b  r5, r1
  FFF624E9  4B61              add     r6, r1
  FFF624EB  6613              mov.l   #1, r3
  FFF624ED  754220            mov.l   #20h, r2 ; ' '
  FFF624F0  7F88              sstr.b
  FFF624F2  71753B            add     #3Bh, r7, r5 ; ';'
  FFF624F5  4375              sub     r7, r5
  FFF624F7  5B51              movu.b  r5, r1
  FFF624F9  4B61              add     r6, r1
  FFF624FB  718264            add     #64h, r8, r2 ; 'd'
  FFF624FE  EF93              mov.l   r9, r3
  FFF62500  7F87              smovu
  FFF62502  717553            add     #53h, r7, r5 ; 'S'
  FFF62505  4375              sub     r7, r5
  FFF62507  5B51              movu.b  r5, r1
  FFF62509  4B61              add     r6, r1
  FFF6250B  6613              mov.l   #1, r3
  FFF6250D  754220            mov.l   #20h, r2 ; ' '
  FFF62510  7F88              sstr.b
  FFF62512  717554            add     #54h, r7, r5 ; 'T'
  FFF62515  4375              sub     r7, r5
  FFF62517  5B51              movu.b  r5, r1
  FFF62519  4B61              add     r6, r1
  FFF6251B  71827D            add     #7Dh, r8, r2 ; '}'
  FFF6251E  EF93              mov.l   r9, r3
  FFF62520  7F87              smovu
  FFF62522  71755D            add     #5Dh, r7, r5 ; ']'
  FFF62525  4375              sub     r7, r5
  FFF62527  5B55              movu.b  r5, r5
  FFF62529  4B65              add     r6, r5
  FFF6252B  F85400            mov.b   #0, [r5]
  FFF6252E  71665E            add     #5Eh, r6, r6 ; '^'
loc_FFF62531:
  ; XREF IN: 0xFFF62357(Code_Near_Jump)
  FFF62531  FB22C2F0F9FF      mov.l   #aIsft, r2; "ISFT"  ; XREF OUT: 0xFFF9F0C2:aIsft
  FFF62537  EF61              mov.l   r6, r1
  FFF62539  6653              mov.l   #5, r3
  FFF6253B  7F87              smovu
  FFF6253D  6246              add     #4, r6
  FFF6253F  754510            mov.l   #10h, r5
  FFF62542  FD2065            mov.b   r5, [r6+]
  FFF62545  FD206B            mov.b   r11, [r6+]
  FFF62548  FD206B            mov.b   r11, [r6+]
  FFF6254B  FD206B            mov.b   r11, [r6+]
  FFF6254E  FB22C7F0F9FF      mov.l   #aIc7100Ver, r2; "IC-7100 Ver"  ; XREF OUT: 0xFFF9F0C7:aIc7100Ver
  FFF62554  EF61              mov.l   r6, r1
  FFF62556  66C3              mov.l   #0Ch, r3
  FFF62558  7F87              smovu
  FFF6255A  62B6              add     #0Bh, r6
  FFF6255C  FB42D3F0F9FF      mov.l   #a111_0, r4; "1.11"  ; XREF OUT: 0xFFF9F0D3:a111_0
  FFF62562  E046              mov.l   [r4], [r6]
  FFF62564  6246              add     #4, r6
  FFF62566  F86400            mov.b   #0, [r6]
  FFF62569  068006            sub     [sp].l, r6
  FFF6256C  7165F9            add     #-7, r6, r5
  FFF6256F  C3D5              mov.b   r5, [r13]
  FFF62571  6285              add     #8, r5
  FFF62573  5B51              movu.b  r5, r1
  FFF62575  3F6D09            rtsd    #24h, r6-r13
