; ============================================================================
; Function: sub_FFF0B75E
; Address:  0xFFF0B75E - 0xFFF0B771 (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
; ============================================================================

sub_FFF0B75E:
  ; XREF IN: 0xFFF7DCB8(Data_Offset)
  FFF0B75E  7EA6              push.l  r6
  FFF0B760  EF16              mov.l   r1, r6
  FFF0B762  75411E            mov.l   #1Eh, r1
  FFF0B765  0564F200          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF0B769  C361              mov.b   r1, [r6]
  FFF0B76B  716101            add     #1, r6, r1
  FFF0B76E  3F6601            rtsd    #4, r6-r6
