; ============================================================================
; Function: sub_FFF49D8A
; Address:  0xFFF49D8A - 0xFFF49E23 (size=153 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF49A58 (sub_FFF499A6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF483D9 (sub_FFF483D9) [Code_Near_Call]
; ============================================================================

sub_FFF49D8A:
  ; XREF IN: 0xFFF49A58(Code_Near_Call)
  FFF49D8A  6E68              pushm   r6-r8
  FFF49D8C  EF27              mov.l   r2, r7
  FFF49D8E  EF16              mov.l   r1, r6
  FFF49D90  EF21              mov.l   r2, r1
  FFF49D92  6693              mov.l   #9, r3
  FFF49D94  754220            mov.l   #20h, r2 ; ' '
  FFF49D97  7548FF            mov.l   #-1, r8
  FFF49D9A  7F88              sstr.b
  FFF49D9C  EF71              mov.l   r7, r1
  FFF49D9E  C067              mov.b   [r6], [r7]
  FFF49DA0  6216              add     #1, r6
  FFF49DA2  FD3865            movu.b  [r6+], r5
  FFF49DA5  6603              mov.l   #0, r3
  FFF49DA7  807D              mov.b   r5, 1[r7]
  FFF49DA9  FD3865            movu.b  [r6+], r5
  FFF49DAC  6642              mov.l   #4, r2
  FFF49DAE  80F5              mov.b   r5, 2[r7]
  FFF49DB0  FD3865            movu.b  [r6+], r5
  FFF49DB3  80FD              mov.b   r5, 3[r7]
  FFF49DB5  FD3865            movu.b  [r6+], r5
  FFF49DB8  8175              mov.b   r5, 4[r7]
  FFF49DBA  FD3865            movu.b  [r6+], r5
  FFF49DBD  817D              mov.b   r5, 5[r7]
  FFF49DBF  FD3865            movu.b  [r6+], r5
  FFF49DC2  81F5              mov.b   r5, 6[r7]
  FFF49DC4  3C7730            mov.b   #30h, 7[r7] ; '0'
  FFF49DC7  3912E6            bsr.w   sub_FFF483D9  ; XREF OUT: 0xFFF483D9:sub_FFF483D9
  FFF49DCA  6111              cmp     #1, r1
  FFF49DCC  2052              beq.b   loc_FFF49E1E  ; XREF OUT: 0xFFF49E1E:loc_FFF49E1E
  FFF49DCE  717105            add     #5, r7, r1
  FFF49DD1  6603              mov.l   #0, r3
  FFF49DD3  6622              mov.l   #2, r2
  FFF49DD5  3904E6            bsr.w   sub_FFF483D9  ; XREF OUT: 0xFFF483D9:sub_FFF483D9
  FFF49DD8  6111              cmp     #1, r1
  FFF49DDA  2044              beq.b   loc_FFF49E1E  ; XREF OUT: 0xFFF49E1E:loc_FFF49E1E
  FFF49DDC  B0F4              movu.b  2[r7], r4
  FFF49DDE  755435            cmp     #35h, r4 ; '5'
  FFF49DE1  2A3D              bgt.b   loc_FFF49E1E  ; XREF OUT: 0xFFF49E1E:loc_FFF49E1E
  FFF49DE3  5875              movu.b  [r7], r5
  FFF49DE5  755539            cmp     #39h, r5 ; '9'
  FFF49DE8  2128              bne.b   loc_FFF49E10  ; XREF OUT: 0xFFF49E10:loc_FFF49E10
  FFF49DEA  B07D              movu.b  1[r7], r5
  FFF49DEC  755530            cmp     #30h, r5 ; '0'
  FFF49DEF  2A2F              bgt.b   loc_FFF49E1E  ; XREF OUT: 0xFFF49E1E:loc_FFF49E1E
  FFF49DF1  755530            cmp     #30h, r5 ; '0'
  FFF49DF4  211C              bne.b   loc_FFF49E10  ; XREF OUT: 0xFFF49E10:loc_FFF49E10
  FFF49DF6  755430            cmp     #30h, r4 ; '0'
  FFF49DF9  2125              bne.b   loc_FFF49E1E  ; XREF OUT: 0xFFF49E1E:loc_FFF49E1E
  FFF49DFB  B0FD              movu.b  3[r7], r5
  FFF49DFD  755530            cmp     #30h, r5 ; '0'
  FFF49E00  211E              bne.b   loc_FFF49E1E  ; XREF OUT: 0xFFF49E1E:loc_FFF49E1E
  FFF49E02  B17D              movu.b  5[r7], r5
  FFF49E04  755530            cmp     #30h, r5 ; '0'
  FFF49E07  2117              bne.b   loc_FFF49E1E  ; XREF OUT: 0xFFF49E1E:loc_FFF49E1E
  FFF49E09  B1F5              movu.b  6[r7], r5
  FFF49E0B  755530            cmp     #30h, r5 ; '0'
  FFF49E0E  2110              bne.b   loc_FFF49E1E  ; XREF OUT: 0xFFF49E1E:loc_FFF49E1E
loc_FFF49E10:
  ; XREF IN: 0xFFF49DE8(Code_Near_Jump), 0xFFF49DF4(Code_Near_Jump)
  FFF49E10  5865              movu.b  [r6], r5
  FFF49E12  75554E            cmp     #4Eh, r5 ; 'N'
  FFF49E15  15                beq.s   loc_FFF49E1A  ; XREF OUT: 0xFFF49E1A:loc_FFF49E1A
  FFF49E16  755553            cmp     #53h, r5 ; 'S'
  FFF49E19  1D                bne.s   loc_FFF49E1E  ; XREF OUT: 0xFFF49E1E:loc_FFF49E1E
loc_FFF49E1A:
  ; XREF IN: 0xFFF49E15(Code_Near_Jump)
  FFF49E1A  8275              mov.b   r5, 8[r7]
  FFF49E1C  6688              mov.l   #8, r8
loc_FFF49E1E:
  ; XREF IN: 0xFFF49DCC(Code_Near_Jump), 0xFFF49DDA(Code_Near_Jump), 0xFFF49DE1(Code_Near_Jump), 0xFFF49DEF(Code_Near_Jump), 0xFFF49DF9(Code_Near_Jump), 0xFFF49E00(Code_Near_Jump), 0xFFF49E07(Code_Near_Jump), 0xFFF49E0E(Code_Near_Jump), ... (+1)
  FFF49E1E  EF81              mov.l   r8, r1
  FFF49E20  3F6803            rtsd    #0Ch, r6-r8
