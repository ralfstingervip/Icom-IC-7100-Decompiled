; ============================================================================
; Function: sub_FFF58960
; Address:  0xFFF58960 - 0xFFF589CC (size=108 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF57DF3 (sub_FFF57D52) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF58904 (sub_FFF58904) [Code_Near_Call]
;   -> 0xFFF58946 (sub_FFF58946) [Code_Near_Call]
;   -> 0xFFF58922 (sub_FFF58922) [Code_Near_Call]
; ============================================================================

sub_FFF58960:
  ; XREF IN: 0xFFF57DF3(Code_Near_Call)
  FFF58960  6E67              pushm   r6-r7
  FFF58962  6605              mov.l   #0, r5
  FFF58964  FBF24A430000      mov.l   #byte_434A, r15  ; XREF OUT: 0x0000434A:byte_434A
  FFF5896A  C3F5              mov.b   r5, [r15]
  FFF5896C  C7F504            mov.b   r5, 4[r15]
  FFF5896F  C7F508            mov.b   r5, 8[r15]
  FFF58972  5815              movu.b  [r1], r5
  FFF58974  EF37              mov.l   r3, r7
  FFF58976  EF26              mov.l   r2, r6
  FFF58978  EF14              mov.l   r1, r4
  FFF5897A  FB124A430000      mov.l   #byte_434A, r1  ; XREF OUT: 0x0000434A:byte_434A
  FFF58980  75552F            cmp     #2Fh, r5 ; '/'
  FFF58983  1F                bne.s   loc_FFF5898A  ; XREF OUT: 0xFFF5898A:loc_FFF5898A
  FFF58984  EF42              mov.l   r4, r2
  FFF58986  397EFF            bsr.w   sub_FFF58904  ; XREF OUT: 0xFFF58904:sub_FFF58904
  FFF58989  08                bra.s   loc_FFF58991  ; XREF OUT: 0xFFF58991:loc_FFF58991
loc_FFF5898A:
  ; XREF IN: 0xFFF58983(Code_Near_Jump)
  FFF5898A  6603              mov.l   #0, r3
  FFF5898C  EF42              mov.l   r4, r2
  FFF5898E  39B8FF            bsr.w   sub_FFF58946  ; XREF OUT: 0xFFF58946:sub_FFF58946
loc_FFF58991:
  ; XREF IN: 0xFFF58989(Code_Near_Jump)
  FFF58991  FB124E430000      mov.l   #byte_434E, r1  ; XREF OUT: 0x0000434E:byte_434E
  FFF58997  EF62              mov.l   r6, r2
  FFF58999  3989FF            bsr.w   sub_FFF58922  ; XREF OUT: 0xFFF58922:sub_FFF58922
  FFF5899C  FB1252430000      mov.l   #byte_4352, r1  ; XREF OUT: 0x00004352:byte_4352
  FFF589A2  EF72              mov.l   r7, r2
  FFF589A4  397EFF            bsr.w   sub_FFF58922  ; XREF OUT: 0xFFF58922:sub_FFF58922
  FFF589A7  FBF24A430000      mov.l   #byte_434A, r15  ; XREF OUT: 0x0000434A:byte_434A
  FFF589AD  58F5              movu.b  [r15], r5
  FFF589AF  6105              cmp     #0, r5
  FFF589B1  1C                bne.s   loc_FFF589B5  ; XREF OUT: 0xFFF589B5:loc_FFF589B5
  FFF589B2  F8F403            mov.b   #3, [r15]
loc_FFF589B5:
  ; XREF IN: 0xFFF589B1(Code_Near_Jump)
  FFF589B5  59F504            movu.b  4[r15], r5
  FFF589B8  6105              cmp     #0, r5
  FFF589BA  1D                bne.s   loc_FFF589BF  ; XREF OUT: 0xFFF589BF:loc_FFF589BF
  FFF589BB  F9F40403          mov.b   #3, 4[r15]
loc_FFF589BF:
  ; XREF IN: 0xFFF589BA(Code_Near_Jump)
  FFF589BF  59F508            movu.b  8[r15], r5
  FFF589C2  6105              cmp     #0, r5
  FFF589C4  1D                bne.s   loc_FFF589C9  ; XREF OUT: 0xFFF589C9:loc_FFF589C9
  FFF589C5  F9F40803          mov.b   #3, 8[r15]
loc_FFF589C9:
  ; XREF IN: 0xFFF589C4(Code_Near_Jump)
  FFF589C9  3F6702            rtsd    #8, r6-r7
