; ============================================================================
; Function: sub_FFF7476F
; Address:  0xFFF7476F - 0xFFF747FB (size=140 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF74F61 (sub_FFF74EB4) [Code_Near_Call]
;   <- 0xFFF75015 (sub_FFF74EB4) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF74720 (sub_FFF74720) [Code_Near_Call]
;   -> 0xFFF7A5BE (sub_FFF7A5BE) [Code_Near_Call]
; ============================================================================

sub_FFF7476F:
  ; XREF IN: 0xFFF74F61(Code_Near_Call), 0xFFF75015(Code_Near_Call)
  FFF7476F  6E6B              pushm   r6-r11
  FFF74771  6080              sub     #8, sp
  FFF74773  EF26              mov.l   r2, r6
  FFF74775  EF19              mov.l   r1, r9
  FFF74777  EF01              mov.l   sp, r1
  FFF74779  EF32              mov.l   r3, r2
  FFF7477B  39A5FF            bsr.w   sub_FFF74720  ; XREF OUT: 0xFFF74720:sub_FFF74720
  FFF7477E  EF1A              mov.l   r1, r10
  FFF74780  EF68              mov.l   r6, r8
  FFF74782  6607              mov.l   #0, r7
  FFF74784  2E18              bra.b   loc_FFF7479C  ; XREF OUT: 0xFFF7479C:loc_FFF7479C
loc_FFF74786:
  ; XREF IN: 0xFFF747A3(Code_Near_Jump)
  FFF74786  75552E            cmp     #2Eh, r5 ; '.'
  FFF74789  201C              beq.b   loc_FFF747A5  ; XREF OUT: 0xFFF747A5:loc_FFF747A5
  FFF7478B  EF81              mov.l   r8, r1
  FFF7478D  05315E00          bsr.a   sub_FFF7A5BE  ; XREF OUT: 0xFFF7A5BE:sub_FFF7A5BE
  FFF74791  FF251B            add     r1, r11, r5
  FFF74794  6185              cmp     #8, r5
  FFF74796  2A0F              bgt.b   loc_FFF747A5  ; XREF OUT: 0xFFF747A5:loc_FFF747A5
  FFF74798  4B17              add     r1, r7
  FFF7479A  4B18              add     r1, r8
loc_FFF7479C:
  ; XREF IN: 0xFFF74784(Code_Near_Jump)
  FFF7479C  5885              movu.b  [r8], r5
  FFF7479E  FF2BA7            add     r10, r7, r11
  FFF747A1  6105              cmp     #0, r5
  FFF747A3  21E3              bne.b   loc_FFF74786  ; XREF OUT: 0xFFF74786:loc_FFF74786
loc_FFF747A5:
  ; XREF IN: 0xFFF74789(Code_Near_Jump), 0xFFF74796(Code_Near_Jump)
  FFF747A5  EF73              mov.l   r7, r3
  FFF747A7  EF91              mov.l   r9, r1
  FFF747A9  EF62              mov.l   r6, r2
  FFF747AB  7F8F              smovf
  FFF747AD  5885              movu.b  [r8], r5
  FFF747AF  6105              cmp     #0, r5
  FFF747B1  2019              beq.b   loc_FFF747CA  ; XREF OUT: 0xFFF747CA:loc_FFF747CA
  FFF747B3  75552E            cmp     #2Eh, r5 ; '.'
  FFF747B6  2014              beq.b   loc_FFF747CA  ; XREF OUT: 0xFFF747CA:loc_FFF747CA
  FFF747B8  6685              mov.l   #8, r5
  FFF747BA  FF06B5            sub     r11, r5, r6
  FFF747BD  200F              beq.b   loc_FFF747CC  ; XREF OUT: 0xFFF747CC:loc_FFF747CC
  FFF747BF  FF2197            add     r9, r7, r1
  FFF747C2  EF63              mov.l   r6, r3
  FFF747C4  75425F            mov.l   #5Fh, r2 ; '_'
  FFF747C7  7F88              sstr.b
  FFF747C9  0B                bra.s   loc_FFF747CC  ; XREF OUT: 0xFFF747CC:loc_FFF747CC
loc_FFF747CA:
  ; XREF IN: 0xFFF747B1(Code_Near_Jump), 0xFFF747B6(Code_Near_Jump)
  FFF747CA  6606              mov.l   #0, r6
loc_FFF747CC:
  ; XREF IN: 0xFFF747BD(Code_Near_Jump), 0xFFF747C9(Code_Near_Jump)
  FFF747CC  FF2176            add     r7, r6, r1
  FFF747CF  4B91              add     r9, r1
  FFF747D1  EF02              mov.l   sp, r2
  FFF747D3  EFA3              mov.l   r10, r3
  FFF747D5  7F8F              smovf
  FFF747D7  2E0F              bra.b   loc_FFF747E6  ; XREF OUT: 0xFFF747E6:loc_FFF747E6
loc_FFF747D9:
  ; XREF IN: 0xFFF747EA(Code_Near_Jump)
  FFF747D9  75552E            cmp     #2Eh, r5 ; '.'
  FFF747DC  2010              beq.b   loc_FFF747EC  ; XREF OUT: 0xFFF747EC:loc_FFF747EC
  FFF747DE  EF81              mov.l   r8, r1
  FFF747E0  05DE5D00          bsr.a   sub_FFF7A5BE  ; XREF OUT: 0xFFF7A5BE:sub_FFF7A5BE
  FFF747E4  4B18              add     r1, r8
loc_FFF747E6:
  ; XREF IN: 0xFFF747D7(Code_Near_Jump)
  FFF747E6  5885              movu.b  [r8], r5
  FFF747E8  6105              cmp     #0, r5
  FFF747EA  21EF              bne.b   loc_FFF747D9  ; XREF OUT: 0xFFF747D9:loc_FFF747D9
loc_FFF747EC:
  ; XREF IN: 0xFFF747DC(Code_Near_Jump)
  FFF747EC  FF216B            add     r6, r11, r1
  FFF747EF  4B91              add     r9, r1
  FFF747F1  EF82              mov.l   r8, r2
  FFF747F3  FB36FF            mov.l   #-1, r3
  FFF747F6  7F87              smovu
  FFF747F8  3F6B08            rtsd    #20h, r6-r11
