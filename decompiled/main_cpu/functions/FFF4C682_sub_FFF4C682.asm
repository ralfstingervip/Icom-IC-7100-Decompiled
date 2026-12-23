; ============================================================================
; Function: sub_FFF4C682
; Address:  0xFFF4C682 - 0xFFF4C693 (size=17 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF37221 (sub_FFF37194) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4C680 (sub_FFF4C680) [Code_Near_Call]
; ============================================================================

sub_FFF4C682:
  ; XREF IN: 0xFFF37221(Code_Near_Call)
  FFF4C682  7EA6              push.l  r6
  FFF4C684  39FCFF            bsr.w   sub_FFF4C680  ; XREF OUT: 0xFFF4C680:sub_FFF4C680
  FFF4C687  6606              mov.l   #0, r6
  FFF4C689  6101              cmp     #0, r1
  FFF4C68B  1B                bne.s   loc_FFF4C68E  ; XREF OUT: 0xFFF4C68E:loc_FFF4C68E
  FFF4C68C  6636              mov.l   #3, r6
loc_FFF4C68E:
  ; XREF IN: 0xFFF4C68B(Code_Near_Jump)
  FFF4C68E  EF61              mov.l   r6, r1
  FFF4C690  3F6601            rtsd    #4, r6-r6
