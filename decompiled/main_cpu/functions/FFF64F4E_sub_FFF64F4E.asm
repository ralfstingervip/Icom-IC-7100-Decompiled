; ============================================================================
; Function: sub_FFF64F4E
; Address:  0xFFF64F4E - 0xFFF6502F (size=225 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF65B55 (sub_FFF65B4A) [Code_Near_Call]
; ============================================================================

sub_FFF64F4E:
  ; XREF IN: 0xFFF65B55(Code_Near_Call)
  FFF64F4E  6E68              pushm   r6-r8
  FFF64F50  EF37              mov.l   r3, r7
  FFF64F52  EF16              mov.l   r1, r6
  FFF64F54  75435C            mov.l   #5Ch, r3 ; '\'
  FFF64F57  FD2063            mov.b   r3, [r6+]
  FFF64F5A  754532            mov.l   #32h, r5 ; '2'
  FFF64F5D  EF62              mov.l   r6, r2
  FFF64F5F  FD2065            mov.b   r5, [r6+]
  FFF64F62  754830            mov.l   #30h, r8 ; '0'
  FFF64F65  FD2068            mov.b   r8, [r6+]
  FFF64F68  5875              movu.b  [r7], r5
  FFF64F6A  66AF              mov.l   #0Ah, r15
  FFF64F6C  FC23F5            div     r15, r5
  FFF64F6F  4B85              add     r8, r5
  FFF64F71  FD2065            mov.b   r5, [r6+]
  FFF64F74  5874              movu.b  [r7], r4
  FFF64F76  EF45              mov.l   r4, r5
  FFF64F78  FC23F5            div     r15, r5
  FFF64F7B  4FF5              mul     r15, r5
  FFF64F7D  4354              sub     r5, r4
  FFF64F7F  4B84              add     r8, r4
  FFF64F81  FD2064            mov.b   r4, [r6+]
  FFF64F84  B07D              movu.b  1[r7], r5
  FFF64F86  FC23F5            div     r15, r5
  FFF64F89  4B85              add     r8, r5
  FFF64F8B  FD2065            mov.b   r5, [r6+]
  FFF64F8E  B07C              movu.b  1[r7], r4
  FFF64F90  EF45              mov.l   r4, r5
  FFF64F92  FC23F5            div     r15, r5
  FFF64F95  4FF5              mul     r15, r5
  FFF64F97  4354              sub     r5, r4
  FFF64F99  4B84              add     r8, r4
  FFF64F9B  FD2064            mov.b   r4, [r6+]
  FFF64F9E  B0F5              movu.b  2[r7], r5
  FFF64FA0  FC23F5            div     r15, r5
  FFF64FA3  4B85              add     r8, r5
  FFF64FA5  FD2065            mov.b   r5, [r6+]
  FFF64FA8  B0F5              movu.b  2[r7], r5
  FFF64FAA  EF54              mov.l   r5, r4
  FFF64FAC  FC23F4            div     r15, r4
  FFF64FAF  4FF4              mul     r15, r4
  FFF64FB1  4345              sub     r4, r5
  FFF64FB3  4B85              add     r8, r5
  FFF64FB5  FD2065            mov.b   r5, [r6+]
  FFF64FB8  FB52A7160100      mov.l   #byte_116A7, r5  ; XREF OUT: 0x000116A7:byte_116A7
  FFF64FBE  5854              movu.b  [r5], r4
  FFF64FC0  6104              cmp     #0, r4
  FFF64FC2  17                beq.s   loc_FFF64FC9  ; XREF OUT: 0xFFF64FC9:loc_FFF64FC9
  FFF64FC3  714540            add     #40h, r4, r5 ; '@'
  FFF64FC6  FD2065            mov.b   r5, [r6+]
loc_FFF64FC9:
  ; XREF IN: 0xFFF64FC2(Code_Near_Jump)
  FFF64FC9  FD2063            mov.b   r3, [r6+]
  FFF64FCC  6683              mov.l   #8, r3
  FFF64FCE  EF61              mov.l   r6, r1
  FFF64FD0  7F8F              smovf
  FFF64FD2  6286              add     #8, r6
  FFF64FD4  75455F            mov.l   #5Fh, r5 ; '_'
  FFF64FD7  FD2065            mov.b   r5, [r6+]
  FFF64FDA  B0FD              movu.b  3[r7], r5
  FFF64FDC  66AF              mov.l   #0Ah, r15
  FFF64FDE  FC23F5            div     r15, r5
  FFF64FE1  4B85              add     r8, r5
  FFF64FE3  FD2065            mov.b   r5, [r6+]
  FFF64FE6  B0FC              movu.b  3[r7], r4
  FFF64FE8  EF45              mov.l   r4, r5
  FFF64FEA  FC23F5            div     r15, r5
  FFF64FED  4FF5              mul     r15, r5
  FFF64FEF  4354              sub     r5, r4
  FFF64FF1  4B84              add     r8, r4
  FFF64FF3  FD2064            mov.b   r4, [r6+]
  FFF64FF6  B175              movu.b  4[r7], r5
  FFF64FF8  FC23F5            div     r15, r5
  FFF64FFB  4B85              add     r8, r5
  FFF64FFD  FD2065            mov.b   r5, [r6+]
  FFF65000  B174              movu.b  4[r7], r4
  FFF65002  EF45              mov.l   r4, r5
  FFF65004  FC23F5            div     r15, r5
  FFF65007  4FF5              mul     r15, r5
  FFF65009  4354              sub     r5, r4
  FFF6500B  4B84              add     r8, r4
  FFF6500D  FD2064            mov.b   r4, [r6+]
  FFF65010  B17D              movu.b  5[r7], r5
  FFF65012  FC23F5            div     r15, r5
  FFF65015  4B85              add     r8, r5
  FFF65017  FD2065            mov.b   r5, [r6+]
  FFF6501A  B17C              movu.b  5[r7], r4
  FFF6501C  EF45              mov.l   r4, r5
  FFF6501E  FC23F5            div     r15, r5
  FFF65021  4FF5              mul     r15, r5
  FFF65023  4354              sub     r5, r4
  FFF65025  4B84              add     r8, r4
  FFF65027  C364              mov.b   r4, [r6]
  FFF65029  3C6100            mov.b   #0, 1[r6]
  FFF6502C  3F6803            rtsd    #0Ch, r6-r8
