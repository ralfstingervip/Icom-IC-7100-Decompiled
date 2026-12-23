; ============================================================================
; Function: sub_FFF21D6D
; Address:  0xFFF21D6D - 0xFFF21DD7 (size=106 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF21D5F (sub_FFF21D5D) [Code_Near_Call]
;   <- 0xFFF21D67 (sub_FFF21D65) [Code_Near_Call]
;   <- 0xFFF21DD9 (sub_FFF21DD7) [Code_Near_Jump]
; Callees (5):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF36DC8 (sub_FFF36DC8) [Code_Near_Call]
;   -> 0xFFF2ADDD (sub_FFF2ADDD) [Code_Near_Call]
;   -> 0xFFF2AD84 (sub_FFF2AD84) [Code_Near_Call]
; ============================================================================

sub_FFF21D6D:
  ; XREF IN: 0xFFF21D5F(Code_Near_Call), 0xFFF21D67(Code_Near_Call), 0xFFF21DD9(Code_Near_Jump)
  FFF21D6D  6E67              pushm   r6-r7
  FFF21D6F  EF17              mov.l   r1, r7
  FFF21D71  05C3CB01          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF21D75  059DCC01          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF21D79  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF21D7F  6626              mov.l   #2, r6
  FFF21D81  F5564A            btst    #6, 4Ah[r5].b
  FFF21D84  1E                bne.s   loc_FFF21D8A  ; XREF OUT: 0xFFF21D8A:loc_FFF21D8A
  FFF21D85  F5574A            btst    #7, 4Ah[r5].b
  FFF21D88  201A              beq.b   loc_FFF21DA2  ; XREF OUT: 0xFFF21DA2:loc_FFF21DA2
loc_FFF21D8A:
  ; XREF IN: 0xFFF21D84(Code_Near_Jump)
  FFF21D8A  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF21D90  B145              movu.b  4[r4], r5
  FFF21D92  64F5              and     #0Fh, r5
  FFF21D94  6185              cmp     #8, r5
  FFF21D96  210C              bne.b   loc_FFF21DA2  ; XREF OUT: 0xFFF21DA2:loc_FFF21DA2
  FFF21D98  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF21D9E  F457              btst    #7, [r5].b
  FFF21DA0  2132              bne.b   loc_FFF21DD2  ; XREF OUT: 0xFFF21DD2:loc_FFF21DD2
loc_FFF21DA2:
  ; XREF IN: 0xFFF21D88(Code_Near_Jump), 0xFFF21D96(Code_Near_Jump)
  FFF21DA2  05265001          bsr.a   sub_FFF36DC8  ; XREF OUT: 0xFFF36DC8:sub_FFF36DC8
  FFF21DA6  6101              cmp     #0, r1
  FFF21DA8  212A              bne.b   loc_FFF21DD2  ; XREF OUT: 0xFFF21DD2:loc_FFF21DD2
  FFF21DAA  FB3209D40000      mov.l   #byte_D409, r3  ; XREF OUT: 0x0000D409:byte_D409
  FFF21DB0  5835              movu.b  [r3], r5
  FFF21DB2  755564            cmp     #64h, r5 ; 'd'
  FFF21DB5  290F              blt.b   loc_FFF21DC4  ; XREF OUT: 0xFFF21DC4:loc_FFF21DC4
  FFF21DB7  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF21DBD  B94D              movu.w  0Ah[r4], r5
  FFF21DBF  755529            cmp     #29h, r5 ; ')'
  FFF21DC2  2110              bne.b   loc_FFF21DD2  ; XREF OUT: 0xFFF21DD2:loc_FFF21DD2
loc_FFF21DC4:
  ; XREF IN: 0xFFF21DB5(Code_Near_Jump)
  FFF21DC4  B039              movu.b  1[r3], r1
  FFF21DC6  5B72              movu.b  r7, r2
  FFF21DC8  05159000          bsr.a   sub_FFF2ADDD  ; XREF OUT: 0xFFF2ADDD:sub_FFF2ADDD
  FFF21DCC  05B88F00          bsr.a   sub_FFF2AD84  ; XREF OUT: 0xFFF2AD84:sub_FFF2AD84
  FFF21DD0  6616              mov.l   #1, r6
loc_FFF21DD2:
  ; XREF IN: 0xFFF21DA0(Code_Near_Jump), 0xFFF21DA8(Code_Near_Jump), 0xFFF21DC2(Code_Near_Jump)
  FFF21DD2  EF61              mov.l   r6, r1
  FFF21DD4  3F6702            rtsd    #8, r6-r7
