; ============================================================================
; Function: sub_281D3
; Address:  0x000281D3 - 0x000281F5 (size=34 bytes, chunks=1)
; Callers (1):
;   <- 0x0002822A (sub_2821D) [Code_Near_Call]
; ============================================================================

sub_281D3:
  ; XREF IN: 0x0002822A(Code_Near_Call)
  000281D3  3C0A              mov     #0, AR2
  000281D5  043410            bcc     loc_281E8, T0 <= #0  ; XREF OUT: 0x000281E8:loc_281E8
  000281D8  7C000194          sub     #1, T0, AR1
  000281DC  529E              mov     AR1, BRC0
  000281DE  A903              mov     *AR0+, AR1
  000281E0  4A82              rptblocal loc_281E4  ; XREF OUT: 0x000281E4:loc_281E4
  000281E2  3299              abs     AR1
loc_281E4:
  ; XREF IN: 0x000281E0(Data_Informational)
  000281E4  A903              mov     *AR0+, AR1
  000281E6  2F9A              || max AR1, AR2
loc_281E8:
  ; XREF IN: 0x000281D5(Code_Near_Jump)
  000281E8  52A0              mov     AR2, hi(AC0)
  000281EA  3C05              mov     #0, T1
  000281EC  100810            exp     AC0, T1
  000281EF  9E90              xccpart AC0 != #0
  000281F1  3454              neg     T1, T0
  000281F3  4804              ret
