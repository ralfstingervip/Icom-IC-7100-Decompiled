; ============================================================================
; Function: sub_2A823
; Address:  0x0002A823 - 0x0002A837 (size=20 bytes, chunks=1)
; ============================================================================

sub_2A823:
  0002A823  3C00              mov     #0, AC0
  0002A825  6734              bcc     locret_2A835, T0 <= #0  ; XREF OUT: 0x0002A835:locret_2A835
  0002A827  7C000194          sub     #1, T0, AR1
  0002A82B  529E              mov     AR1, BRC0
  0002A82D  4A84              rptblocal loc_2A833  ; XREF OUT: 0x0002A833:loc_2A833
  0002A82F  A103              mov     *AR0+, AC1
  0002A831  4550              || sfts AC0, #1
loc_2A833:
  ; XREF IN: 0x0002A82D(Data_Informational)
  0002A833  2A10              or      AC1, AC0
locret_2A835:
  ; XREF IN: 0x0002A825(Code_Near_Jump)
  0002A835  4804              ret
