; ============================================================================
; Function: sub_FFF61DA0
; Address:  0xFFF61DA0 - 0xFFF61DD3 (size=51 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF33658 (sub_FFF3360D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9CEB8: '--------'
;   0xFFF9CEC1: '--------'
; ============================================================================

sub_FFF61DA0:
  ; XREF IN: 0xFFF33658(Code_Near_Call)
  FFF61DA0  7EA6              push.l  r6
  FFF61DA2  EF16              mov.l   r1, r6
  FFF61DA4  71124C            add     #4Ch, r1, r2 ; 'L'
  FFF61DA7  FB12B8CEF9FF      mov.l   #asc_FFF9CEB8, r1; "--------"  ; XREF OUT: 0xFFF9CEB8:asc_FFF9CEB8
  FFF61DAD  6683              mov.l   #8, r3
  FFF61DAF  054C9801          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF61DB3  6101              cmp     #0, r1
  FFF61DB5  2119              bne.b   loc_FFF61DCE  ; XREF OUT: 0xFFF61DCE:loc_FFF61DCE
  FFF61DB7  716255            add     #55h, r6, r2 ; 'U'
  FFF61DBA  FB12C1CEF9FF      mov.l   #asc_FFF9CEC1, r1; "--------"  ; XREF OUT: 0xFFF9CEC1:asc_FFF9CEC1
  FFF61DC0  6683              mov.l   #8, r3
  FFF61DC2  05399801          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF61DC6  6101              cmp     #0, r1
  FFF61DC8  1E                bne.s   loc_FFF61DCE  ; XREF OUT: 0xFFF61DCE:loc_FFF61DCE
  FFF61DC9  6601              mov.l   #0, r1
  FFF61DCB  3F6601            rtsd    #4, r6-r6
loc_FFF61DCE:
  ; XREF IN: 0xFFF61DB5(Code_Near_Jump), 0xFFF61DC8(Code_Near_Jump)
  FFF61DCE  6611              mov.l   #1, r1
  FFF61DD0  3F6601            rtsd    #4, r6-r6
