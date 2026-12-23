; ============================================================================
; Function: sub_FFF61DD3
; Address:  0xFFF61DD3 - 0xFFF61E07 (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF33669 (sub_FFF3360D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9CED0: "--.--.---'- ---.--.---'-"
;   0xFFF9CEE9: '------.-m'
; ============================================================================

sub_FFF61DD3:
  ; XREF IN: 0xFFF33669(Code_Near_Call)
  FFF61DD3  7EA6              push.l  r6
  FFF61DD5  EF16              mov.l   r1, r6
  FFF61DD7  711264            add     #64h, r1, r2 ; 'd'
  FFF61DDA  FB12D0CEF9FF      mov.l   #asc_FFF9CED0, r1; "--.--.---'- ---.--.---'-"  ; XREF OUT: 0xFFF9CED0:asc_FFF9CED0
  FFF61DE0  754318            mov.l   #18h, r3
  FFF61DE3  05189801          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF61DE7  6101              cmp     #0, r1
  FFF61DE9  2119              bne.b   loc_FFF61E02  ; XREF OUT: 0xFFF61E02:loc_FFF61E02
  FFF61DEB  71627D            add     #7Dh, r6, r2 ; '}'
  FFF61DEE  FB12E9CEF9FF      mov.l   #aM_3, r1; "------.-m"  ; XREF OUT: 0xFFF9CEE9:aM_3
  FFF61DF4  6693              mov.l   #9, r3
  FFF61DF6  05059801          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF61DFA  6101              cmp     #0, r1
  FFF61DFC  1E                bne.s   loc_FFF61E02  ; XREF OUT: 0xFFF61E02:loc_FFF61E02
  FFF61DFD  6601              mov.l   #0, r1
  FFF61DFF  3F6601            rtsd    #4, r6-r6
loc_FFF61E02:
  ; XREF IN: 0xFFF61DE9(Code_Near_Jump), 0xFFF61DFC(Code_Near_Jump)
  FFF61E02  6611              mov.l   #1, r1
  FFF61E04  3F6601            rtsd    #4, r6-r6
