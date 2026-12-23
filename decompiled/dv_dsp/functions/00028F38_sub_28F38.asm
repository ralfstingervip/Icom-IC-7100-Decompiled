; ============================================================================
; Function: sub_28F38
; Address:  0x00028F38 - 0x00028F54 (size=28 bytes, chunks=1)
; Callers (1):
;   <- 0x00028F7D (sub_28F54) [Code_Near_Call]
; ============================================================================

sub_28F38:
  ; XREF IN: 0x00028F7D(Code_Near_Call)
  00028F38  7C0001A5          sub     #1, T1, AR2
  00028F3C  3C00              mov     #0, AC0
  00028F3E  043411            bcc     locret_28F52, T0 <= #0  ; XREF OUT: 0x00028F52:locret_28F52
  00028F41  7C000194          sub     #1, T0, AR1
  00028F45  529E              mov     AR1, BRC0
  00028F47  34A5              neg     AR2, T1
  00028F49  4A85              rptblocal loc_28F50  ; XREF OUT: 0x00028F50:loc_28F50
  00028F4B  DD0317            mov     *AR0+ << T1, AC1
  00028F4E  4450              sfts    AC0, #1
loc_28F50:
  ; XREF IN: 0x00028F49(Data_Informational)
  00028F50  2A10              or      AC1, AC0
locret_28F52:
  ; XREF IN: 0x00028F3E(Code_Near_Jump)
  00028F52  4804              ret
