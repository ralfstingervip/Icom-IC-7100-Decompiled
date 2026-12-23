; ============================================================================
; Function: sub_FFF54F6F
; Address:  0xFFF54F6F - 0xFFF54F8D (size=30 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF544FA (sub_FFF544F5) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5B712 (sub_FFF5B712) [Code_Near_Call]
;   -> 0xFFF5B49D (sub_FFF5B49D) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EF28: '                '
; ============================================================================

sub_FFF54F6F:
  ; XREF IN: 0xFFF544FA(Code_Near_Call)
  FFF54F6F  7EA6              push.l  r6
  FFF54F71  05A16700          bsr.a   sub_FFF5B712  ; XREF OUT: 0xFFF5B712:sub_FFF5B712
  FFF54F75  6616              mov.l   #1, r6
loc_FFF54F77:
  ; XREF IN: 0xFFF54F88(Code_Near_Jump)
  FFF54F77  EF61              mov.l   r6, r1
  FFF54F79  FB2228EFF9FF      mov.l   #asc_FFF9EF28, r2; "                "  ; XREF OUT: 0xFFF9EF28:asc_FFF9EF28
  FFF54F7F  6216              add     #1, r6
  FFF54F81  051C6500          bsr.a   sub_FFF5B49D  ; XREF OUT: 0xFFF5B49D:sub_FFF5B49D
  FFF54F85  75561A            cmp     #1Ah, r6
  FFF54F88  2BEF              ble.b   loc_FFF54F77  ; XREF OUT: 0xFFF54F77:loc_FFF54F77
  FFF54F8A  3F6601            rtsd    #4, r6-r6
