; ============================================================================
; Function: sub_FFF010DA
; Address:  0xFFF010DA - 0xFFF01121 (size=71 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF00865 (sub_FFF00865) [Code_Near_Call]
;   -> 0xFFF01586 (sub_FFF01586) [Code_Near_Call]
;   -> 0xFFF0156D (sub_FFF0156D) [Code_Near_Call]
; ============================================================================

sub_FFF010DA:
  ; XREF IN: 0xFFF00690(Data_Offset)
  FFF010DA  7EA6              push.l  r6
  FFF010DC  FB52B0350100      mov.l   #byte_135B0, r5  ; XREF OUT: 0x000135B0:byte_135B0
  FFF010E2  EF12              mov.l   r1, r2
  FFF010E4  5851              movu.b  [r5], r1
  FFF010E6  FB427C340100      mov.l   #byte_1347C, r4  ; XREF OUT: 0x0001347C:byte_1347C
  FFF010EC  7115FF            add     #-1, r1, r5
  FFF010EF  6C25              shll    #2, r5
  FFF010F1  4B54              add     r5, r4
  FFF010F3  E342              mov.l   r2, [r4]
  FFF010F5  EC25              mov.l   [r2], r5
  FFF010F7  FB42DF350100      mov.l   #byte_135DF, r4  ; XREF OUT: 0x000135DF:byte_135DF
  FFF010FD  6015              sub     #1, r5
  FFF010FF  5B56              movu.b  r5, r6
  FFF01101  FEC645            movu.b  [r6, r4], r5
  FFF01104  6105              cmp     #0, r5
  FFF01106  2A12              bgt.b   loc_FFF01118  ; XREF OUT: 0xFFF01118:loc_FFF01118
  FFF01108  754220            mov.l   #20h, r2 ; ' '
  FFF0110B  055AF7FF          bsr.a   sub_FFF00865  ; XREF OUT: 0xFFF00865:sub_FFF00865
  FFF0110F  EF61              mov.l   r6, r1
  FFF01111  05750400          bsr.a   sub_FFF01586  ; XREF OUT: 0xFFF01586:sub_FFF01586
  FFF01115  3F6601            rtsd    #4, r6-r6
loc_FFF01118:
  ; XREF IN: 0xFFF01106(Code_Near_Jump)
  FFF01118  EF61              mov.l   r6, r1
  FFF0111A  05530400          bsr.a   sub_FFF0156D  ; XREF OUT: 0xFFF0156D:sub_FFF0156D
  FFF0111E  3F6601            rtsd    #4, r6-r6
