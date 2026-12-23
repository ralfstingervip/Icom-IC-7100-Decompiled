; ============================================================================
; Function: sub_FFF2FF4D
; Address:  0xFFF2FF4D - 0xFFF2FFAD (size=96 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF30662 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF30DC2 (sub_FFF30BDD) [Code_Near_Call]
; ============================================================================

sub_FFF2FF4D:
  ; XREF IN: 0xFFF30662(Code_Near_Call), 0xFFF30DC2(Code_Near_Call)
  FFF2FF4D  6E68              pushm   r6-r8
  FFF2FF4F  5B27              movu.b  r2, r7
  FFF2FF51  6623              mov.l   #2, r3
  FFF2FF53  754220            mov.l   #20h, r2 ; ' '
  FFF2FF56  EF18              mov.l   r1, r8
  FFF2FF58  6606              mov.l   #0, r6
  FFF2FF5A  7F88              sstr.b
  FFF2FF5C  7557FF            cmp     #-1, r7
  FFF2FF5F  203E              beq.b   loc_FFF2FF9D  ; XREF OUT: 0xFFF2FF9D:loc_FFF2FF9D
  FFF2FF61  6107              cmp     #0, r7
  FFF2FF63  203A              beq.b   loc_FFF2FF9D  ; XREF OUT: 0xFFF2FF9D:loc_FFF2FF9D
  FFF2FF65  755711            cmp     #11h, r7
  FFF2FF68  282C              bge.b   loc_FFF2FF94  ; XREF OUT: 0xFFF2FF94:loc_FFF2FF94
  FFF2FF6A  7174FF            add     #-1, r7, r4
  FFF2FF6D  EF45              mov.l   r4, r5
  FFF2FF6F  FD74850A          div     #0Ah, r5
  FFF2FF73  715530            add     #30h, r5, r5 ; '0'
  FFF2FF76  C385              mov.b   r5, [r8]
  FFF2FF78  5B55              movu.b  r5, r5
  FFF2FF7A  755530            cmp     #30h, r5 ; '0'
  FFF2FF7D  13                beq.s   loc_FFF2FF80  ; XREF OUT: 0xFFF2FF80:loc_FFF2FF80
  FFF2FF7E  6616              mov.l   #1, r6
loc_FFF2FF80:
  ; XREF IN: 0xFFF2FF7D(Code_Near_Jump)
  FFF2FF80  EF45              mov.l   r4, r5
  FFF2FF82  FD74850A          div     #0Ah, r5
  FFF2FF86  63A5              mul     #0Ah, r5
  FFF2FF88  4354              sub     r5, r4
  FFF2FF8A  714530            add     #30h, r4, r5 ; '0'
  FFF2FF8D  FE0685            mov.b   r5, [r6, r8]
  FFF2FF90  6216              add     #1, r6
  FFF2FF92  2E16              bra.b   loc_FFF2FFA8  ; XREF OUT: 0xFFF2FFA8:loc_FFF2FFA8
loc_FFF2FF94:
  ; XREF IN: 0xFFF2FF68(Code_Near_Jump)
  FFF2FF94  717530            add     #30h, r7, r5 ; '0'
  FFF2FF97  C385              mov.b   r5, [r8]
  FFF2FF99  6616              mov.l   #1, r6
  FFF2FF9B  2E0D              bra.b   loc_FFF2FFA8  ; XREF OUT: 0xFFF2FFA8:loc_FFF2FFA8
loc_FFF2FF9D:
  ; XREF IN: 0xFFF2FF5F(Code_Near_Jump), 0xFFF2FF63(Code_Near_Jump)
  FFF2FF9D  EF81              mov.l   r8, r1
  FFF2FF9F  6623              mov.l   #2, r3
  FFF2FFA1  75422D            mov.l   #2Dh, r2 ; '-'
  FFF2FFA4  7F88              sstr.b
  FFF2FFA6  6626              mov.l   #2, r6
loc_FFF2FFA8:
  ; XREF IN: 0xFFF2FF92(Code_Near_Jump), 0xFFF2FF9B(Code_Near_Jump)
  FFF2FFA8  5B61              movu.b  r6, r1
  FFF2FFAA  3F6803            rtsd    #0Ch, r6-r8
