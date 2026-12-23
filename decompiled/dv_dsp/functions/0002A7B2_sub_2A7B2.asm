; ============================================================================
; Function: sub_2A7B2
; Address:  0x0002A7B2 - 0x0002A7C7 (size=21 bytes, chunks=1)
; Callers (4):
;   <- 0x0002A7F0 (sub_2A7C7) [Code_Near_Call]
;   <- 0x0002A80C (sub_2A7C7) [Code_Near_Call]
;   <- 0x0002B14D (sub_2B133) [Code_Near_Call]
;   <- 0x0002B5F6 (sub_2B5E8) [Code_Near_Call]
; ============================================================================

sub_2A7B2:
  ; XREF IN: 0x0002A7F0(Code_Near_Call), 0x0002A80C(Code_Near_Call), 0x0002B14D(Code_Near_Call), 0x0002B5F6(Code_Near_Call)
  0002A7B2  3C00              mov     #0, AC0
  0002A7B4  66B4              bcc     loc_2A7C3, T0 <= #0  ; XREF OUT: 0x0002A7C3:loc_2A7C3
  0002A7B6  7C000194          sub     #1, T0, AR1
  0002A7BA  529E              mov     AR1, BRC0
  0002A7BC  4A82              rptblocal loc_2A7C0  ; XREF OUT: 0x0002A7C0:loc_2A7C0
  0002A7BE  4450              sfts    AC0, #1
loc_2A7C0:
  ; XREF IN: 0x0002A7BC(Data_Informational)
  0002A7C0  DA0300            or      *AR0+, AC0, AC0
loc_2A7C3:
  ; XREF IN: 0x0002A7B4(Code_Near_Jump)
  0002A7C3  2204              mov     AC0, T0
  0002A7C5  4804              ret
