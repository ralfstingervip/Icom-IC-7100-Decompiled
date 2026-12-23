; ============================================================================
; Function: sub_FFF34916
; Address:  0xFFF34916 - 0xFFF34970 (size=90 bytes, chunks=1)
; Callees (11):
;   -> 0xFFF559B2 (sub_FFF559B2) [Code_Near_Call]
;   -> 0xFFF5589B (sub_FFF5589B) [Code_Near_Call]
;   -> 0xFFF55953 (sub_FFF55953) [Code_Near_Call]
;   -> 0xFFF34866 (sub_FFF34866) [Code_Near_Call]
;   -> 0xFFF5595C (sub_FFF5595C) [Code_Near_Call]
;   -> 0xFFF559A9 (sub_FFF559A9) [Code_Near_Call]
;   -> 0xFFF56582 (sub_FFF56582) [Code_Near_Call]
;   -> 0xFFF3C300 (sub_FFF3C300) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
;   -> 0xFFF55E6A (sub_FFF55E6A) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF34916:
  ; XREF IN: 0xFFF7FD8C(Data_Offset), 0xFFF7FD98(Data_Offset)
  FFF34916  7EA6              push.l  r6
  FFF34918  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF3491E  5851              movu.b  [r5], r1
  FFF34920  05921002          bsr.a   sub_FFF559B2  ; XREF OUT: 0xFFF559B2:sub_FFF559B2
  FFF34924  05770F02          bsr.a   sub_FFF5589B  ; XREF OUT: 0xFFF5589B:sub_FFF5589B
  FFF34928  6131              cmp     #3, r1
  FFF3492A  203B              beq.b   loc_FFF34965  ; XREF OUT: 0xFFF34965:loc_FFF34965
  FFF3492C  05271002          bsr.a   sub_FFF55953  ; XREF OUT: 0xFFF55953:sub_FFF55953
  FFF34930  6121              cmp     #2, r1
  FFF34932  19                bne.s   loc_FFF3493B  ; XREF OUT: 0xFFF3493B:loc_FFF3493B
  FFF34933  6631              mov.l   #3, r1
  FFF34935  3931FF            bsr.w   sub_FFF34866  ; XREF OUT: 0xFFF34866:sub_FFF34866
  FFF34938  3F6601            rtsd    #4, r6-r6
loc_FFF3493B:
  ; XREF IN: 0xFFF34932(Code_Near_Jump)
  FFF3493B  6141              cmp     #4, r1
  FFF3493D  211E              bne.b   loc_FFF3495B  ; XREF OUT: 0xFFF3495B:loc_FFF3495B
  FFF3493F  051D1002          bsr.a   sub_FFF5595C  ; XREF OUT: 0xFFF5595C:sub_FFF5595C
  FFF34943  EF16              mov.l   r1, r6
  FFF34945  05641002          bsr.a   sub_FFF559A9  ; XREF OUT: 0xFFF559A9:sub_FFF559A9
  FFF34949  EF12              mov.l   r1, r2
  FFF3494B  EF61              mov.l   r6, r1
  FFF3494D  05351C02          bsr.a   sub_FFF56582  ; XREF OUT: 0xFFF56582:sub_FFF56582
  FFF34951  754177            mov.l   #77h, r1 ; 'w'
  FFF34954  05AC7900          bsr.a   sub_FFF3C300  ; XREF OUT: 0xFFF3C300:sub_FFF3C300
  FFF34958  3F6601            rtsd    #4, r6-r6
loc_FFF3495B:
  ; XREF IN: 0xFFF3493D(Code_Near_Jump)
  FFF3495B  75417C            mov.l   #7Ch, r1 ; '|'
  FFF3495E  058F7700          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF34962  3F6601            rtsd    #4, r6-r6
loc_FFF34965:
  ; XREF IN: 0xFFF3492A(Code_Near_Jump)
  FFF34965  05051502          bsr.a   sub_FFF55E6A  ; XREF OUT: 0xFFF55E6A:sub_FFF55E6A
  FFF34969  05067600          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF3496D  3F6601            rtsd    #4, r6-r6
