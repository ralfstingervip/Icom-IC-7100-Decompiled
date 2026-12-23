; ============================================================================
; Function: sub_FFF49E23
; Address:  0xFFF49E23 - 0xFFF49ECD (size=170 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF49A6D (sub_FFF499A6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF483D9 (sub_FFF483D9) [Code_Near_Call]
; ============================================================================

sub_FFF49E23:
  ; XREF IN: 0xFFF49A6D(Code_Near_Call)
  FFF49E23  6E68              pushm   r6-r8
  FFF49E25  EF27              mov.l   r2, r7
  FFF49E27  EF16              mov.l   r1, r6
  FFF49E29  EF21              mov.l   r2, r1
  FFF49E2B  66A3              mov.l   #0Ah, r3
  FFF49E2D  754220            mov.l   #20h, r2 ; ' '
  FFF49E30  7548FF            mov.l   #-1, r8
  FFF49E33  7F88              sstr.b
  FFF49E35  EF71              mov.l   r7, r1
  FFF49E37  C067              mov.b   [r6], [r7]
  FFF49E39  6216              add     #1, r6
  FFF49E3B  FD3865            movu.b  [r6+], r5
  FFF49E3E  6603              mov.l   #0, r3
  FFF49E40  807D              mov.b   r5, 1[r7]
  FFF49E42  FD3865            movu.b  [r6+], r5
  FFF49E45  6652              mov.l   #5, r2
  FFF49E47  80F5              mov.b   r5, 2[r7]
  FFF49E49  FD3865            movu.b  [r6+], r5
  FFF49E4C  80FD              mov.b   r5, 3[r7]
  FFF49E4E  FD3865            movu.b  [r6+], r5
  FFF49E51  8175              mov.b   r5, 4[r7]
  FFF49E53  FD3865            movu.b  [r6+], r5
  FFF49E56  817D              mov.b   r5, 5[r7]
  FFF49E58  FD3865            movu.b  [r6+], r5
  FFF49E5B  81F5              mov.b   r5, 6[r7]
  FFF49E5D  FD3865            movu.b  [r6+], r5
  FFF49E60  81FD              mov.b   r5, 7[r7]
  FFF49E62  3C7830            mov.b   #30h, 8[r7] ; '0'
  FFF49E65  3974E5            bsr.w   sub_FFF483D9  ; XREF OUT: 0xFFF483D9:sub_FFF483D9
  FFF49E68  6111              cmp     #1, r1
  FFF49E6A  205E              beq.b   loc_FFF49EC8  ; XREF OUT: 0xFFF49EC8:loc_FFF49EC8
  FFF49E6C  717106            add     #6, r7, r1
  FFF49E6F  6603              mov.l   #0, r3
  FFF49E71  6622              mov.l   #2, r2
  FFF49E73  3966E5            bsr.w   sub_FFF483D9  ; XREF OUT: 0xFFF483D9:sub_FFF483D9
  FFF49E76  6111              cmp     #1, r1
  FFF49E78  2050              beq.b   loc_FFF49EC8  ; XREF OUT: 0xFFF49EC8:loc_FFF49EC8
  FFF49E7A  B0FD              movu.b  3[r7], r5
  FFF49E7C  755535            cmp     #35h, r5 ; '5'
  FFF49E7F  2A49              bgt.b   loc_FFF49EC8  ; XREF OUT: 0xFFF49EC8:loc_FFF49EC8
  FFF49E81  5874              movu.b  [r7], r4
  FFF49E83  755431            cmp     #31h, r4 ; '1'
  FFF49E86  2A42              bgt.b   loc_FFF49EC8  ; XREF OUT: 0xFFF49EC8:loc_FFF49EC8
  FFF49E88  755431            cmp     #31h, r4 ; '1'
  FFF49E8B  212F              bne.b   loc_FFF49EBA  ; XREF OUT: 0xFFF49EBA:loc_FFF49EBA
  FFF49E8D  B07C              movu.b  1[r7], r4
  FFF49E8F  755438            cmp     #38h, r4 ; '8'
  FFF49E92  2A36              bgt.b   loc_FFF49EC8  ; XREF OUT: 0xFFF49EC8:loc_FFF49EC8
  FFF49E94  755438            cmp     #38h, r4 ; '8'
  FFF49E97  2123              bne.b   loc_FFF49EBA  ; XREF OUT: 0xFFF49EBA:loc_FFF49EBA
  FFF49E99  B0F4              movu.b  2[r7], r4
  FFF49E9B  755430            cmp     #30h, r4 ; '0'
  FFF49E9E  212A              bne.b   loc_FFF49EC8  ; XREF OUT: 0xFFF49EC8:loc_FFF49EC8
  FFF49EA0  755530            cmp     #30h, r5 ; '0'
  FFF49EA3  2125              bne.b   loc_FFF49EC8  ; XREF OUT: 0xFFF49EC8:loc_FFF49EC8
  FFF49EA5  B175              movu.b  4[r7], r5
  FFF49EA7  755530            cmp     #30h, r5 ; '0'
  FFF49EAA  211E              bne.b   loc_FFF49EC8  ; XREF OUT: 0xFFF49EC8:loc_FFF49EC8
  FFF49EAC  B1F5              movu.b  6[r7], r5
  FFF49EAE  755530            cmp     #30h, r5 ; '0'
  FFF49EB1  2117              bne.b   loc_FFF49EC8  ; XREF OUT: 0xFFF49EC8:loc_FFF49EC8
  FFF49EB3  B1FD              movu.b  7[r7], r5
  FFF49EB5  755530            cmp     #30h, r5 ; '0'
  FFF49EB8  2110              bne.b   loc_FFF49EC8  ; XREF OUT: 0xFFF49EC8:loc_FFF49EC8
loc_FFF49EBA:
  ; XREF IN: 0xFFF49E8B(Code_Near_Jump), 0xFFF49E97(Code_Near_Jump)
  FFF49EBA  5865              movu.b  [r6], r5
  FFF49EBC  755545            cmp     #45h, r5 ; 'E'
  FFF49EBF  15                beq.s   loc_FFF49EC4  ; XREF OUT: 0xFFF49EC4:loc_FFF49EC4
  FFF49EC0  755557            cmp     #57h, r5 ; 'W'
  FFF49EC3  1D                bne.s   loc_FFF49EC8  ; XREF OUT: 0xFFF49EC8:loc_FFF49EC8
loc_FFF49EC4:
  ; XREF IN: 0xFFF49EBF(Code_Near_Jump)
  FFF49EC4  827D              mov.b   r5, 9[r7]
  FFF49EC6  6698              mov.l   #9, r8
loc_FFF49EC8:
  ; XREF IN: 0xFFF49E6A(Code_Near_Jump), 0xFFF49E78(Code_Near_Jump), 0xFFF49E7F(Code_Near_Jump), 0xFFF49E86(Code_Near_Jump), 0xFFF49E92(Code_Near_Jump), 0xFFF49E9E(Code_Near_Jump), 0xFFF49EA3(Code_Near_Jump), 0xFFF49EAA(Code_Near_Jump), ... (+3)
  FFF49EC8  EF81              mov.l   r8, r1
  FFF49ECA  3F6803            rtsd    #0Ch, r6-r8
