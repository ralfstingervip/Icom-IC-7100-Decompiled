; ============================================================================
; Function: sub_FFF343B0
; Address:  0xFFF343B0 - 0xFFF34425 (size=117 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF566E4 (sub_FFF566E4) [Code_Near_Call]
;   -> 0xFFF56E91 (sub_FFF56E91) [Code_Near_Call]
;   -> 0xFFF4D14F (sub_FFF4D14F) [Code_Near_Call]
; ============================================================================

sub_FFF343B0:
  ; XREF IN: 0xFFF7FCA0(Data_Offset)
  FFF343B0  6E67              pushm   r6-r7
  FFF343B2  6040              sub     #4, sp
  FFF343B4  EF17              mov.l   r1, r7
  FFF343B6  052E2302          bsr.a   sub_FFF566E4  ; XREF OUT: 0xFFF566E4:sub_FFF566E4
  FFF343BA  6616              mov.l   #1, r6
  FFF343BC  6111              cmp     #1, r1
  FFF343BE  17                beq.s   loc_FFF343C5  ; XREF OUT: 0xFFF343C5:loc_FFF343C5
  FFF343BF  6121              cmp     #2, r1
  FFF343C1  2050              beq.b   loc_FFF34411  ; XREF OUT: 0xFFF34411:loc_FFF34411
  FFF343C3  2E50              bra.b   loc_FFF34413  ; XREF OUT: 0xFFF34413:loc_FFF34413
loc_FFF343C5:
  ; XREF IN: 0xFFF343BE(Code_Near_Jump)
  FFF343C5  FB22FBAA0000      mov.l   #byte_AAFB, r2  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF343CB  5824              movu.b  [r2], r4
  FFF343CD  FB52FC080000      mov.l   #byte_8FC, r5  ; XREF OUT: 0x000008FC:byte_8FC
  FFF343D3  FED451            movu.w  [r4, r5], r1
  FFF343D6  5B11              movu.b  r1, r1
  FFF343D8  05B92A02          bsr.a   sub_FFF56E91  ; XREF OUT: 0xFFF56E91:sub_FFF56E91
  FFF343DC  E301              mov.l   r1, 4+var_4[sp]
  FFF343DE  5805              movu.b  4+var_4[sp], r5
  FFF343E0  6115              cmp     #1, r5
  FFF343E2  2123              bne.b   loc_FFF34405  ; XREF OUT: 0xFFF34405:loc_FFF34405
  FFF343E4  056B8D01          bsr.a   sub_FFF4D14F  ; XREF OUT: 0xFFF4D14F:sub_FFF4D14F
  FFF343E8  6101              cmp     #0, r1
  FFF343EA  2127              bne.b   loc_FFF34411  ; XREF OUT: 0xFFF34411:loc_FFF34411
  FFF343EC  FB22FBAA0000      mov.l   #byte_AAFB, r2  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF343F2  5824              movu.b  [r2], r4
  FFF343F4  FB3244090000      mov.l   #byte_944, r3  ; XREF OUT: 0x00000944:byte_944
  FFF343FA  6C34              shll    #3, r4
  FFF343FC  FEC434            movu.b  [r4, r3], r4
  FFF343FF  75542F            cmp     #2Fh, r4 ; '/'
  FFF34402  16                beq.s   loc_FFF34408  ; XREF OUT: 0xFFF34408:loc_FFF34408
  FFF34403  2E0E              bra.b   loc_FFF34411  ; XREF OUT: 0xFFF34411:loc_FFF34411
loc_FFF34405:
  ; XREF IN: 0xFFF343E2(Code_Near_Jump)
  FFF34405  6125              cmp     #2, r5
  FFF34407  1C                bne.s   loc_FFF3440B  ; XREF OUT: 0xFFF3440B:loc_FFF3440B
loc_FFF34408:
  ; XREF IN: 0xFFF34402(Code_Near_Jump)
  FFF34408  6616              mov.l   #1, r6
  FFF3440A  09                bra.s   loc_FFF34413  ; XREF OUT: 0xFFF34413:loc_FFF34413
loc_FFF3440B:
  ; XREF IN: 0xFFF34407(Code_Near_Jump)
  FFF3440B  6135              cmp     #3, r5
  FFF3440D  14                beq.s   loc_FFF34411  ; XREF OUT: 0xFFF34411:loc_FFF34411
  FFF3440E  6626              mov.l   #2, r6
  FFF34410  0B                bra.s   loc_FFF34413  ; XREF OUT: 0xFFF34413:loc_FFF34413
loc_FFF34411:
  ; XREF IN: 0xFFF343C1(Code_Near_Jump), 0xFFF343EA(Code_Near_Jump), 0xFFF34403(Code_Near_Jump), 0xFFF3440D(Code_Near_Jump)
  FFF34411  6606              mov.l   #0, r6
loc_FFF34413:
  ; XREF IN: 0xFFF343C3(Code_Near_Jump), 0xFFF3440A(Code_Near_Jump), 0xFFF34410(Code_Near_Jump)
  FFF34413  6116              cmp     #1, r6
  FFF34415  10                beq.s   loc_FFF3441D  ; XREF OUT: 0xFFF3441D:loc_FFF3441D
  FFF34416  6126              cmp     #2, r6
  FFF34418  1D                bne.s   loc_FFF3441D  ; XREF OUT: 0xFFF3441D:loc_FFF3441D
  FFF34419  F87400            mov.b   #0, [r7]
  FFF3441C  0C                bra.s   loc_FFF34420  ; XREF OUT: 0xFFF34420:loc_FFF34420
loc_FFF3441D:
  ; XREF IN: 0xFFF34415(Code_Near_Jump), 0xFFF34418(Code_Near_Jump)
  FFF3441D  F87401            mov.b   #1, [r7]
loc_FFF34420:
  ; XREF IN: 0xFFF3441C(Code_Near_Jump)
  FFF34420  EF61              mov.l   r6, r1
  FFF34422  3F6703            rtsd    #0Ch, r6-r7
