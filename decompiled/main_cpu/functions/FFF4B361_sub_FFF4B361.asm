; ============================================================================
; Function: sub_FFF4B361
; Address:  0xFFF4B361 - 0xFFF4B3A5 (size=68 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0FE42 (sub_FFF0FE1D) [Code_Near_Call]
;   <- 0xFFF1FFD8 (sub_FFF1FFCB) [Code_Near_Call]
;   <- 0xFFF1FFFE (sub_FFF1FFF1) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF59FB1 (sub_FFF59FB1) [Code_Near_Call]
;   -> 0xFFF1AD69 (sub_FFF1AD69) [Code_Near_Call]
;   -> 0xFFF4B46E (sub_FFF4B46E) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Call]
; ============================================================================

sub_FFF4B361:
  ; XREF IN: 0xFFF0FE42(Code_Near_Call), 0xFFF1FFD8(Code_Near_Call), 0xFFF1FFFE(Code_Near_Call)
  FFF4B361  6E68              pushm   r6-r8
  FFF4B363  EF17              mov.l   r1, r7
  FFF4B365  054CEC00          bsr.a   sub_FFF59FB1  ; XREF OUT: 0xFFF59FB1:sub_FFF59FB1
  FFF4B369  6608              mov.l   #0, r8
  FFF4B36B  FBF21AD60000      mov.l   #byte_D61A, r15  ; XREF OUT: 0x0000D61A:byte_D61A
  FFF4B371  6101              cmp     #0, r1
  FFF4B373  1E                bne.s   loc_FFF4B379  ; XREF OUT: 0xFFF4B379:loc_FFF4B379
  FFF4B374  F8F400            mov.b   #0, [r15]
  FFF4B377  2E29              bra.b   loc_FFF4B3A0  ; XREF OUT: 0xFFF4B3A0:loc_FFF4B3A0
loc_FFF4B379:
  ; XREF IN: 0xFFF4B373(Code_Near_Jump)
  FFF4B379  58F6              movu.b  [r15], r6
  FFF4B37B  6011              sub     #1, r1
  FFF4B37D  5B74              movu.b  r7, r4
  FFF4B37F  6602              mov.l   #0, r2
  FFF4B381  5B13              movu.b  r1, r3
  FFF4B383  EF61              mov.l   r6, r1
  FFF4B385  05E4F9FC          bsr.a   sub_FFF1AD69  ; XREF OUT: 0xFFF1AD69:sub_FFF1AD69
  FFF4B389  4716              cmp     r1, r6
  FFF4B38B  2015              beq.b   loc_FFF4B3A0  ; XREF OUT: 0xFFF4B3A0:loc_FFF4B3A0
  FFF4B38D  FBF21AD60000      mov.l   #byte_D61A, r15  ; XREF OUT: 0x0000D61A:byte_D61A
  FFF4B393  C3F1              mov.b   r1, [r15]
  FFF4B395  39D900            bsr.w   sub_FFF4B46E  ; XREF OUT: 0xFFF4B46E:sub_FFF4B46E
  FFF4B398  6601              mov.l   #0, r1
  FFF4B39A  05BFD3FD          bsr.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
  FFF4B39E  6618              mov.l   #1, r8
loc_FFF4B3A0:
  ; XREF IN: 0xFFF4B377(Code_Near_Jump), 0xFFF4B38B(Code_Near_Jump)
  FFF4B3A0  EF81              mov.l   r8, r1
  FFF4B3A2  3F6803            rtsd    #0Ch, r6-r8
