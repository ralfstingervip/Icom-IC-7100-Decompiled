; ============================================================================
; Function: sub_FFF32E6D
; Address:  0xFFF32E6D - 0xFFF32F4A (size=221 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF2F1B9 (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF2F26A (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF33C84 (sub_FFF33A74) [Code_Near_Call]
;   <- 0xFFF33C8D (sub_FFF33A74) [Code_Near_Call]
;   <- 0xFFF33E10 (sub_FFF33C9F) [Code_Near_Call]
;   <- 0xFFF33E20 (sub_FFF33C9F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Jump]
; ============================================================================

sub_FFF32E6D:
  ; XREF IN: 0xFFF2F1B9(Code_Near_Call), 0xFFF2F26A(Code_Near_Call), 0xFFF33C84(Code_Near_Call), 0xFFF33C8D(Code_Near_Call), 0xFFF33E10(Code_Near_Call), 0xFFF33E20(Code_Near_Call)
  FFF32E6D  6E69              pushm   r6-r9
  FFF32E6F  754F3C            mov.l   #3Ch, r15 ; '<'
  FFF32E72  EF25              mov.l   r2, r5
  FFF32E74  FC27F5            divu    r15, r5
  FFF32E77  4FF5              mul     r15, r5
  FFF32E79  FF0652            sub     r5, r2, r6
  FFF32E7C  FC27F2            divu    r15, r2
  FFF32E7F  EF25              mov.l   r2, r5
  FFF32E81  EF24              mov.l   r2, r4
  FFF32E83  FC27F4            divu    r15, r4
  FFF32E86  FC27F2            divu    r15, r2
  FFF32E89  4FF4              mul     r15, r4
  FFF32E8B  5B39              movu.b  r3, r9
  FFF32E8D  5B23              movu.b  r2, r3
  FFF32E8F  4345              sub     r4, r5
  FFF32E91  EF18              mov.l   r1, r8
  FFF32E93  711701            add     #1, r1, r7
  FFF32E96  5B54              movu.b  r5, r4
  FFF32E98  61A3              cmp     #0Ah, r3
  FFF32E9A  2913              blt.b   loc_FFF32EAD  ; XREF OUT: 0xFFF32EAD:loc_FFF32EAD
  FFF32E9C  6189              cmp     #8, r9
  FFF32E9E  296C              blt.b   loc_FFF32F0A  ; XREF OUT: 0xFFF32F0A:loc_FFF32F0A
  FFF32EA0  EF35              mov.l   r3, r5
  FFF32EA2  FD74850A          div     #0Ah, r5
  FFF32EA6  715530            add     #30h, r5, r5 ; '0'
  FFF32EA9  C315              mov.b   r5, [r1]
  FFF32EAB  2E0D              bra.b   loc_FFF32EB8  ; XREF OUT: 0xFFF32EB8:loc_FFF32EB8
loc_FFF32EAD:
  ; XREF IN: 0xFFF32E9A(Code_Near_Jump)
  FFF32EAD  6103              cmp     #0, r3
  FFF32EAF  2020              beq.b   loc_FFF32ECF  ; XREF OUT: 0xFFF32ECF:loc_FFF32ECF
  FFF32EB1  6189              cmp     #8, r9
  FFF32EB3  2957              blt.b   loc_FFF32F0A  ; XREF OUT: 0xFFF32F0A:loc_FFF32F0A
  FFF32EB5  F81420            mov.b   #20h, [r1] ; ' '
loc_FFF32EB8:
  ; XREF IN: 0xFFF32EAB(Code_Near_Jump)
  FFF32EB8  EF35              mov.l   r3, r5
  FFF32EBA  FD74850A          div     #0Ah, r5
  FFF32EBE  63A5              mul     #0Ah, r5
  FFF32EC0  4353              sub     r5, r3
  FFF32EC2  713530            add     #30h, r3, r5 ; '0'
  FFF32EC5  717101            add     #1, r7, r1
  FFF32EC8  C375              mov.b   r5, [r7]
  FFF32ECA  F8143A            mov.b   #3Ah, [r1] ; ':'
  FFF32ECD  2E16              bra.b   loc_FFF32EE3  ; XREF OUT: 0xFFF32EE3:loc_FFF32EE3
loc_FFF32ECF:
  ; XREF IN: 0xFFF32EAF(Code_Near_Jump)
  FFF32ECF  61A4              cmp     #0Ah, r4
  FFF32ED1  2921              blt.b   loc_FFF32EF2  ; XREF OUT: 0xFFF32EF2:loc_FFF32EF2
  FFF32ED3  6189              cmp     #8, r9
  FFF32ED5  2935              blt.b   loc_FFF32F0A  ; XREF OUT: 0xFFF32F0A:loc_FFF32F0A
  FFF32ED7  F81420            mov.b   #20h, [r1] ; ' '
  FFF32EDA  717101            add     #1, r7, r1
  FFF32EDD  F87420            mov.b   #20h, [r7] ; ' '
  FFF32EE0  F81420            mov.b   #20h, [r1] ; ' '
loc_FFF32EE3:
  ; XREF IN: 0xFFF32ECD(Code_Near_Jump)
  FFF32EE3  EF45              mov.l   r4, r5
  FFF32EE5  FD74850A          div     #0Ah, r5
  FFF32EE9  6211              add     #1, r1
  FFF32EEB  715530            add     #30h, r5, r5 ; '0'
  FFF32EEE  C315              mov.b   r5, [r1]
  FFF32EF0  2E18              bra.b   loc_FFF32F08  ; XREF OUT: 0xFFF32F08:loc_FFF32F08
loc_FFF32EF2:
  ; XREF IN: 0xFFF32ED1(Code_Near_Jump)
  FFF32EF2  6189              cmp     #8, r9
  FFF32EF4  2916              blt.b   loc_FFF32F0A  ; XREF OUT: 0xFFF32F0A:loc_FFF32F0A
  FFF32EF6  F81420            mov.b   #20h, [r1] ; ' '
  FFF32EF9  717101            add     #1, r7, r1
  FFF32EFC  754520            mov.l   #20h, r5 ; ' '
  FFF32EFF  F87420            mov.b   #20h, [r7] ; ' '
  FFF32F02  FD2015            mov.b   r5, [r1+]
  FFF32F05  F81420            mov.b   #20h, [r1] ; ' '
loc_FFF32F08:
  ; XREF IN: 0xFFF32EF0(Code_Near_Jump)
  FFF32F08  6211              add     #1, r1
loc_FFF32F0A:
  ; XREF IN: 0xFFF32E9E(Code_Near_Jump), 0xFFF32EB3(Code_Near_Jump), 0xFFF32ED5(Code_Near_Jump), 0xFFF32EF4(Code_Near_Jump)
  FFF32F0A  66A3              mov.l   #0Ah, r3
  FFF32F0C  EF45              mov.l   r4, r5
  FFF32F0E  FC2335            div     r3, r5
  FFF32F11  4F35              mul     r3, r5
  FFF32F13  4354              sub     r5, r4
  FFF32F15  714530            add     #30h, r4, r5 ; '0'
  FFF32F18  FD2015            mov.b   r5, [r1+]
  FFF32F1B  75453A            mov.l   #3Ah, r5 ; ':'
  FFF32F1E  5B66              movu.b  r6, r6
  FFF32F20  FD2015            mov.b   r5, [r1+]
  FFF32F23  EF65              mov.l   r6, r5
  FFF32F25  FC2335            div     r3, r5
  FFF32F28  715530            add     #30h, r5, r5 ; '0'
  FFF32F2B  C315              mov.b   r5, [r1]
  FFF32F2D  EF65              mov.l   r6, r5
  FFF32F2F  FC2335            div     r3, r5
  FFF32F32  4F35              mul     r3, r5
  FFF32F34  4356              sub     r5, r6
  FFF32F36  716430            add     #30h, r6, r4 ; '0'
  FFF32F39  801C              mov.b   r4, 1[r1]
  FFF32F3B  66F4              mov.l   #0Fh, r4
  FFF32F3D  754330            mov.l   #30h, r3 ; '0'
  FFF32F40  EF81              mov.l   r8, r1
  FFF32F42  EF92              mov.l   r9, r2
  FFF32F44  6F69              popm    r6-r9
  FFF32F46  040D51FF          bra.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
