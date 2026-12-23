; ============================================================================
; Function: sub_FFF65953
; Address:  0xFFF65953 - 0xFFF6596A (size=23 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF6AFDF (sub_FFF6AFB8) [Code_Near_Call]
;   <- 0xFFF6AFE5 (sub_FFF6AFB8) [Code_Near_Call]
;   <- 0xFFF6AFEB (sub_FFF6AFB8) [Code_Near_Call]
; ============================================================================

sub_FFF65953:
  ; XREF IN: 0xFFF6AFDF(Code_Near_Call), 0xFFF6AFE5(Code_Near_Call), 0xFFF6AFEB(Code_Near_Call)
  FFF65953  5B11              movu.b  r1, r1
  FFF65955  755110            cmp     #10h, r1
  FFF65958  2811              bge.b   loc_FFF65969  ; XREF OUT: 0xFFF65969:loc_FFF65969
  FFF6595A  FB52E478F8FF      mov.l   #unk_FFF878E4, r5  ; XREF OUT: 0xFFF878E4:unk_FFF878E4
  FFF65960  6C31              shll    #3, r1
  FFF65962  4B15              add     r1, r5
  FFF65964  EC54              mov.l   [r5], r4
  FFF65966  F84400            mov.b   #0, [r4]
loc_FFF65969:
  ; XREF IN: 0xFFF65958(Code_Near_Jump)
  FFF65969  02                rts
