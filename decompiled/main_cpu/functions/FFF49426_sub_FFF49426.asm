; ============================================================================
; Function: sub_FFF49426
; Address:  0xFFF49426 - 0xFFF4947C (size=86 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF49554 (sub_FFF494F2) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5CD2A (sub_FFF5CD2A) [Code_Near_Call]
;   -> 0xFFF5CD8B (sub_FFF5CD8B) [Code_Near_Call]
; ============================================================================

sub_FFF49426:
  ; XREF IN: 0xFFF49554(Code_Near_Call)
  FFF49426  6E6B              pushm   r6-r11
  FFF49428  6607              mov.l   #0, r7
  FFF4942A  EF7A              mov.l   r7, r10
  FFF4942C  EF78              mov.l   r7, r8
  FFF4942E  EF29              mov.l   r2, r9
  FFF49430  EF1B              mov.l   r1, r11
loc_FFF49432:
  ; XREF IN: 0xFFF49454(Code_Near_Jump)
  FFF49432  7286D007          add     #7D0h, r8, r6
  FFF49436  75431F            mov.l   #1Fh, r3
  FFF49439  66C2              mov.l   #0Ch, r2
  FFF4943B  5F61              movu.w  r6, r1
  FFF4943D  05ED3801          bsr.a   sub_FFF5CD2A  ; XREF OUT: 0xFFF5CD2A:sub_FFF5CD2A
  FFF49441  4B17              add     r1, r7
  FFF49443  4797              cmp     r9, r7
  FFF49445  2411              bgtu.b  loc_FFF49456  ; XREF OUT: 0xFFF49456:loc_FFF49456
  FFF49447  6218              add     #1, r8
  FFF49449  5B88              movu.b  r8, r8
  FFF4944B  EF7A              mov.l   r7, r10
  FFF4944D  7286D007          add     #7D0h, r8, r6
  FFF49451  755863            cmp     #63h, r8 ; 'c'
  FFF49454  29DE              blt.b   loc_FFF49432  ; XREF OUT: 0xFFF49432:loc_FFF49432
loc_FFF49456:
  ; XREF IN: 0xFFF49445(Code_Near_Jump)
  FFF49456  43A9              sub     r10, r9
  FFF49458  5F61              movu.w  r6, r1
  FFF4945A  5F92              movu.w  r9, r2
  FFF4945C  052F3901          bsr.a   sub_FFF5CD8B  ; XREF OUT: 0xFFF5CD8B:sub_FFF5CD8B
  FFF49460  EF15              mov.l   r1, r5
  FFF49462  FD748564          div     #64h, r5 ; 'd'
  FFF49466  C3B8              mov.b   r8, [r11]
  FFF49468  C7B501            mov.b   r5, 1[r11]
  FFF4946B  EF15              mov.l   r1, r5
  FFF4946D  FD748564          div     #64h, r5 ; 'd'
  FFF49471  751564            mul     #64h, r5 ; 'd'
  FFF49474  4351              sub     r5, r1
  FFF49476  C7B102            mov.b   r1, 2[r11]
  FFF49479  3F6B06            rtsd    #18h, r6-r11
