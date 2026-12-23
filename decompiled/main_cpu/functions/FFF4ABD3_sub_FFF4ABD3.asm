; ============================================================================
; Function: sub_FFF4ABD3
; Address:  0xFFF4ABD3 - 0xFFF4AC54 (size=129 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF11894 (sub_FFF1178D) [Code_Near_Call]
; ============================================================================

sub_FFF4ABD3:
  ; XREF IN: 0xFFF11894(Code_Near_Call)
  FFF4ABD3  6E69              pushm   r6-r9
  FFF4ABD5  EF17              mov.l   r1, r7
  FFF4ABD7  B019              movu.b  1[r1], r1
  FFF4ABD9  EF28              mov.l   r2, r8
  FFF4ABDB  FB32FFFFFF7F      mov.l   #7FFFFFFFh, r3
  FFF4ABE1  755118            cmp     #18h, r1
  FFF4ABE4  226B              bgeu.b  loc_FFF4AC4F  ; XREF OUT: 0xFFF4AC4F:loc_FFF4AC4F
  FFF4ABE6  598901            movu.b  1[r8], r9
  FFF4ABE9  755918            cmp     #18h, r9
  FFF4ABEC  2263              bgeu.b  loc_FFF4AC4F  ; XREF OUT: 0xFFF4AC4F:loc_FFF4AC4F
  FFF4ABEE  B0F4              movu.b  2[r7], r4
  FFF4ABF0  75543C            cmp     #3Ch, r4 ; '<'
  FFF4ABF3  225C              bgeu.b  loc_FFF4AC4F  ; XREF OUT: 0xFFF4AC4F:loc_FFF4AC4F
  FFF4ABF5  598502            movu.b  2[r8], r5
  FFF4ABF8  75553C            cmp     #3Ch, r5 ; '<'
  FFF4ABFB  2254              bgeu.b  loc_FFF4AC4F  ; XREF OUT: 0xFFF4AC4F:loc_FFF4AC4F
  FFF4ABFD  5873              movu.b  [r7], r3
  FFF4ABFF  6606              mov.l   #0, r6
  FFF4AC01  EF62              mov.l   r6, r2
  FFF4AC03  75531F            cmp     #1Fh, r3
  FFF4AC06  2A19              bgt.b   loc_FFF4AC1F  ; XREF OUT: 0xFFF4AC1F:loc_FFF4AC1F
  FFF4AC08  588F              movu.b  [r8], r15
  FFF4AC0A  755F1F            cmp     #1Fh, r15
  FFF4AC0D  2A12              bgt.b   loc_FFF4AC1F  ; XREF OUT: 0xFFF4AC1F:loc_FFF4AC1F
  FFF4AC0F  EF32              mov.l   r3, r2
  FFF4AC11  7712805101        mul     #15180h, r2
  FFF4AC16  EF26              mov.l   r2, r6
  FFF4AC18  EFF2              mov.l   r15, r2
  FFF4AC1A  7712805101        mul     #15180h, r2
loc_FFF4AC1F:
  ; XREF IN: 0xFFF4AC06(Code_Near_Jump), 0xFFF4AC0D(Code_Near_Jump)
  FFF4AC1F  7611100E          mul     #0E10h, r1
  FFF4AC23  4B16              add     r1, r6
  FFF4AC25  75143C            mul     #3Ch, r4 ; '<'
  FFF4AC28  4B46              add     r4, r6
  FFF4AC2A  EF94              mov.l   r9, r4
  FFF4AC2C  7614100E          mul     #0E10h, r4
  FFF4AC30  4B42              add     r4, r2
  FFF4AC32  EF54              mov.l   r5, r4
  FFF4AC34  B0FD              movu.b  3[r7], r5
  FFF4AC36  75143C            mul     #3Ch, r4 ; '<'
  FFF4AC39  4B42              add     r4, r2
  FFF4AC3B  75553C            cmp     #3Ch, r5 ; '<'
  FFF4AC3E  2804              bge.b   loc_FFF4AC42  ; XREF OUT: 0xFFF4AC42:loc_FFF4AC42
  FFF4AC40  4B56              add     r5, r6
loc_FFF4AC42:
  ; XREF IN: 0xFFF4AC3E(Code_Near_Jump)
  FFF4AC42  598503            movu.b  3[r8], r5
  FFF4AC45  75553C            cmp     #3Ch, r5 ; '<'
  FFF4AC48  2804              bge.b   loc_FFF4AC4C  ; XREF OUT: 0xFFF4AC4C:loc_FFF4AC4C
  FFF4AC4A  4B52              add     r5, r2
loc_FFF4AC4C:
  ; XREF IN: 0xFFF4AC48(Code_Near_Jump)
  FFF4AC4C  FF0326            sub     r2, r6, r3
loc_FFF4AC4F:
  ; XREF IN: 0xFFF4ABE4(Code_Near_Jump), 0xFFF4ABEC(Code_Near_Jump), 0xFFF4ABF3(Code_Near_Jump), 0xFFF4ABFB(Code_Near_Jump)
  FFF4AC4F  EF31              mov.l   r3, r1
  FFF4AC51  3F6904            rtsd    #10h, r6-r9
