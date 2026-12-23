; ============================================================================
; Function: sub_FFF01152
; Address:  0xFFF01152 - 0xFFF0119F (size=77 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF00E39 (sub_FFF00E04) [Code_Near_Call]
;   <- 0xFFF00FF3 (sub_FFF00FC0) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF00A10 (sub_FFF00A10) [Code_Near_Call]
;   -> 0xFFF01673 (sub_FFF01673) [Code_Near_Call]
;   -> 0xFFF016DC (sub_FFF016DC) [Code_Near_Call]
; ============================================================================

sub_FFF01152:
  ; XREF IN: 0xFFF00E39(Code_Near_Call), 0xFFF00FF3(Code_Near_Call)
  FFF01152  6E69              pushm   r6-r9
  FFF01154  EF19              mov.l   r1, r9
  FFF01156  EF28              mov.l   r2, r8
  FFF01158  05B8F8FF          bsr.a   sub_FFF00A10  ; XREF OUT: 0xFFF00A10:sub_FFF00A10
  FFF0115C  EF16              mov.l   r1, r6
  FFF0115E  7551FF            cmp     #-1, r1
  FFF01161  2039              beq.b   loc_FFF0119A  ; XREF OUT: 0xFFF0119A:loc_FFF0119A
  FFF01163  7547FF            mov.l   #-1, r7
  FFF01166  5B88              movu.b  r8, r8
loc_FFF01168:
  ; XREF IN: 0xFFF01198(Code_Near_Jump)
  FFF01168  FB327C340100      mov.l   #byte_1347C, r3  ; XREF OUT: 0x0001347C:byte_1347C
  FFF0116E  FDC265            shll    #2, r6, r5
  FFF01171  4B53              add     r5, r3
  FFF01173  EC34              mov.l   [r3], r4
  FFF01175  EC45              mov.l   [r4], r5
  FFF01177  5B55              movu.b  r5, r5
  FFF01179  4785              cmp     r8, r5
  FFF0117B  210E              bne.b   loc_FFF01189  ; XREF OUT: 0xFFF01189:loc_FFF01189
  FFF0117D  EF91              mov.l   r9, r1
  FFF0117F  EF62              mov.l   r6, r2
  FFF01181  5B73              movu.b  r7, r3
  FFF01183  05F00400          bsr.a   sub_FFF01673  ; XREF OUT: 0xFFF01673:sub_FFF01673
  FFF01187  2E13              bra.b   loc_FFF0119A  ; XREF OUT: 0xFFF0119A:loc_FFF0119A
loc_FFF01189:
  ; XREF IN: 0xFFF0117B(Code_Near_Jump)
  FFF01189  EF91              mov.l   r9, r1
  FFF0118B  EF62              mov.l   r6, r2
  FFF0118D  054F0500          bsr.a   sub_FFF016DC  ; XREF OUT: 0xFFF016DC:sub_FFF016DC
  FFF01191  EF67              mov.l   r6, r7
  FFF01193  EF16              mov.l   r1, r6
  FFF01195  7551FF            cmp     #-1, r1
  FFF01198  21D0              bne.b   loc_FFF01168  ; XREF OUT: 0xFFF01168:loc_FFF01168
loc_FFF0119A:
  ; XREF IN: 0xFFF01161(Code_Near_Jump), 0xFFF01187(Code_Near_Jump)
  FFF0119A  EF61              mov.l   r6, r1
  FFF0119C  3F6904            rtsd    #10h, r6-r9
