; ============================================================================
; Function: sub_FFF00DCC
; Address:  0xFFF00DCC - 0xFFF00E04 (size=56 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF01121 (sub_FFF01121) [Code_Near_Call]
;   -> 0xFFF0093C (sub_FFF0093C) [Code_Near_Call]
; ============================================================================

sub_FFF00DCC:
  ; XREF IN: 0xFFF00591(Data_Offset)
  FFF00DCC  7EA6              push.l  r6
  FFF00DCE  5B16              movu.b  r1, r6
  FFF00DD0  FB52B0350100      mov.l   #byte_135B0, r5  ; XREF OUT: 0x000135B0:byte_135B0
  FFF00DD6  FEC654            movu.b  [r6, r5], r4
  FFF00DD9  7C14              btst    #1, r4
  FFF00DDB  210D              bne.b   loc_FFF00DE8  ; XREF OUT: 0xFFF00DE8:loc_FFF00DE8
  FFF00DDD  6016              sub     #1, r6
  FFF00DDF  5B61              movu.b  r6, r1
  FFF00DE1  05400300          bsr.a   sub_FFF01121  ; XREF OUT: 0xFFF01121:sub_FFF01121
  FFF00DE5  3F6601            rtsd    #4, r6-r6
loc_FFF00DE8:
  ; XREF IN: 0xFFF00DDB(Code_Near_Jump)
  FFF00DE8  6622              mov.l   #2, r2
  FFF00DEA  EF61              mov.l   r6, r1
  FFF00DEC  6016              sub     #1, r6
  FFF00DEE  054EFBFF          bsr.a   sub_FFF0093C  ; XREF OUT: 0xFFF0093C:sub_FFF0093C
  FFF00DF2  FB427C340100      mov.l   #byte_1347C, r4  ; XREF OUT: 0x0001347C:byte_1347C
  FFF00DF8  6C26              shll    #2, r6
  FFF00DFA  4B64              add     r6, r4
  FFF00DFC  EC45              mov.l   [r4], r5
  FFF00DFE  F85600            mov.l   #0, [r5]
  FFF00E01  3F6601            rtsd    #4, r6-r6
