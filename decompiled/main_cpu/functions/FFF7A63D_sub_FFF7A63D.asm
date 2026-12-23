; ============================================================================
; Function: sub_FFF7A63D
; Address:  0xFFF7A63D - 0xFFF7A655 (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7A65A (sub_FFF7A655) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF78653 (sub_FFF78653) [Code_Near_Call]
;   -> 0xFFF7A5F7 (sub_FFF7A5F7) [Code_Near_Call]
; ============================================================================

sub_FFF7A63D:
  ; XREF IN: 0xFFF7A65A(Code_Near_Call)
  FFF7A63D  7EA6              push.l  r6
  FFF7A63F  71160C            add     #0Ch, r1, r6
  FFF7A642  EF61              mov.l   r6, r1
  FFF7A644  6612              mov.l   #1, r2
  FFF7A646  050DE0FF          bsr.a   sub_FFF78653  ; XREF OUT: 0xFFF78653:sub_FFF78653
  FFF7A64A  6101              cmp     #0, r1
  FFF7A64C  1E                bne.s   loc_FFF7A652  ; XREF OUT: 0xFFF7A652:loc_FFF7A652
  FFF7A64D  EF61              mov.l   r6, r1
  FFF7A64F  39A8FF            bsr.w   sub_FFF7A5F7  ; XREF OUT: 0xFFF7A5F7:sub_FFF7A5F7
loc_FFF7A652:
  ; XREF IN: 0xFFF7A64C(Code_Near_Jump)
  FFF7A652  3F6601            rtsd    #4, r6-r6
