; ============================================================================
; Function: sub_28B1C
; Address:  0x00028B1C - 0x00028B54 (size=56 bytes, chunks=1)
; Callers (2):
;   <- 0x00028BB2 (sub_28B54) [Code_Near_Call]
;   <- 0x00028BF0 (sub_28B54) [Code_Near_Call]
; Callees (1):
;   -> 0x000240D0 (sub_240D0) [Code_Near_Call]
; ============================================================================

sub_28B1C:
  ; XREF IN: 0x00028BB2(Code_Near_Call), 0x00028BF0(Code_Near_Call)
  00028B1C  4EFF              aadd    #-1, SP
  00028B1E  7A00000A          mov     #0 << #16, AC0
  00028B22  9E84              xccpart T0 == #0
  00028B24  040427            bcc     loc_28B4E, T0 == #0  ; XREF OUT: 0x00028B4E:loc_28B4E
  00028B27  6C0240D0          call    sub_240D0  ; XREF OUT: 0x000240D0:sub_240D0
  00028B2B  7A78001A          mov     #7800h << #16, AC1
  00028B2F  105535            sfts    AC1, #-11
  00028B32  2410              add     AC1, AC0
  00028B34  121400            cmp     AC1 < AC0, TC1
  00028B37  67E4              bcc     loc_28B48, TC1  ; XREF OUT: 0x00028B48:loc_28B48
  00028B39  3C01              mov     #0, AC1
  00028B3B  105535            sfts    AC1, #-11
  00028B3E  120810            cmp     AC0 >= AC1, TC1
  00028B41  1A0001            or      #0, AC1, AC0
  00028B44  9EF4              xccpart !TC1
  00028B46  4A03              b       loc_28B4B  ; XREF OUT: 0x00028B4B:loc_28B4B
loc_28B48:
  ; XREF IN: 0x00028B37(Code_Near_Jump)
  00028B48  1A0001            or      #0, AC1, AC0
loc_28B4B:
  ; XREF IN: 0x00028B46(Code_Near_Jump)
  00028B4B  10050B            sfts    AC0, #11
loc_28B4E:
  ; XREF IN: 0x00028B24(Code_Near_Jump)
  00028B4E  4404              mov     hi(AC0), T0
  00028B50  4E01              aadd    #1, SP
  00028B52  4804              ret
