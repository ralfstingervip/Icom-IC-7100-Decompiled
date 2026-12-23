; ============================================================================
; Function: sub_FFF00FC0
; Address:  0xFFF00FC0 - 0xFFF01050 (size=144 bytes, chunks=1)
; Callees (6):
;   -> 0xFFF01152 (sub_FFF01152) [Code_Near_Call]
;   -> 0xFFF01224 (sub_FFF01224) [Code_Near_Call]
;   -> 0xFFF0119F (sub_FFF0119F) [Code_Near_Call]
;   -> 0xFFF009CB (sub_FFF0097A) [Code_Near_Call]
;   -> 0xFFF00865 (sub_FFF00865) [Code_Near_Call]
;   -> 0xFFF0124A (sub_FFF0124A) [Code_Near_Call]
; ============================================================================

sub_FFF00FC0:
  ; XREF IN: 0xFFF00663(Data_Offset)
  FFF00FC0  6E69              pushm   r6-r9
  FFF00FC2  FBF2B0350100      mov.l   #byte_135B0, r15  ; XREF OUT: 0x000135B0:byte_135B0
  FFF00FC8  58F3              movu.b  [r15], r3
  FFF00FCA  FB427C340100      mov.l   #byte_1347C, r4  ; XREF OUT: 0x0001347C:byte_1347C
  FFF00FD0  7135FF            add     #-1, r3, r5
  FFF00FD3  6C25              shll    #2, r5
  FFF00FD5  4B54              add     r5, r4
  FFF00FD7  E341              mov.l   r1, [r4]
  FFF00FD9  FB52B0350100      mov.l   #byte_135B0, r5  ; XREF OUT: 0x000135B0:byte_135B0
  FFF00FDF  6614              mov.l   #1, r4
  FFF00FE1  FE0354            mov.b   r4, [r3, r5]
  FFF00FE4  EC17              mov.l   [r1], r7
  FFF00FE6  EF19              mov.l   r1, r9
  FFF00FE8  ED1801            mov.l   4[r1], r8
  FFF00FEB  FB12CC340100      mov.l   #byte_134CC, r1  ; XREF OUT: 0x000134CC:byte_134CC
  FFF00FF1  5B72              movu.b  r7, r2
  FFF00FF3  055F0100          bsr.a   sub_FFF01152  ; XREF OUT: 0xFFF01152:sub_FFF01152
  FFF00FF7  7551FF            cmp     #-1, r1
  FFF00FFA  200E              beq.b   loc_FFF01008  ; XREF OUT: 0xFFF01008:loc_FFF01008
  FFF00FFC  6211              add     #1, r1
  FFF00FFE  EF82              mov.l   r8, r2
  FFF01000  5B11              movu.b  r1, r1
  FFF01002  05220200          bsr.a   sub_FFF01224  ; XREF OUT: 0xFFF01224:sub_FFF01224
  FFF01006  2E28              bra.b   loc_FFF0102E  ; XREF OUT: 0xFFF0102E:loc_FFF0102E
loc_FFF01008:
  ; XREF IN: 0xFFF00FFA(Code_Near_Jump)
  FFF01008  6017              sub     #1, r7
  FFF0100A  5B76              movu.b  r7, r6
  FFF0100C  FB5205360100      mov.l   #byte_13605, r5  ; XREF OUT: 0x00013605:byte_13605
  FFF01012  FE4653            mov.b   [r6, r5], r3
  FFF01015  6103              cmp     #0, r3
  FFF01017  2021              beq.b   loc_FFF01038  ; XREF OUT: 0xFFF01038:loc_FFF01038
  FFF01019  FB4206360100      mov.l   #byte_13606, r4  ; XREF OUT: 0x00013606:byte_13606
  FFF0101F  FE4645            mov.b   [r6, r4], r5
  FFF01022  4753              cmp     r5, r3
  FFF01024  2B14              ble.b   loc_FFF01038  ; XREF OUT: 0xFFF01038:loc_FFF01038
  FFF01026  EF82              mov.l   r8, r2
  FFF01028  EF61              mov.l   r6, r1
  FFF0102A  05750100          bsr.a   sub_FFF0119F  ; XREF OUT: 0xFFF0119F:sub_FFF0119F
loc_FFF0102E:
  ; XREF IN: 0xFFF01006(Code_Near_Jump)
  FFF0102E  F89600            mov.l   #0, [r9]
  FFF01031  059AF9FF          bsr.a   loc_FFF009CB  ; XREF OUT: 0xFFF009CB:loc_FFF009CB
  FFF01035  3F6904            rtsd    #10h, r6-r9
loc_FFF01038:
  ; XREF IN: 0xFFF01017(Code_Near_Jump), 0xFFF01024(Code_Near_Jump)
  FFF01038  FBF2B0350100      mov.l   #byte_135B0, r15  ; XREF OUT: 0x000135B0:byte_135B0
  FFF0103E  58F1              movu.b  [r15], r1
  FFF01040  754240            mov.l   #40h, r2 ; '@'
  FFF01043  0522F8FF          bsr.a   sub_FFF00865  ; XREF OUT: 0xFFF00865:sub_FFF00865
  FFF01047  EF61              mov.l   r6, r1
  FFF01049  05010200          bsr.a   sub_FFF0124A  ; XREF OUT: 0xFFF0124A:sub_FFF0124A
  FFF0104D  3F6904            rtsd    #10h, r6-r9
