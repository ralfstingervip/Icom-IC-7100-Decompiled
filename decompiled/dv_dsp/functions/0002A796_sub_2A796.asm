; ============================================================================
; Function: sub_2A796
; Address:  0x0002A796 - 0x0002A7B2 (size=28 bytes, chunks=1)
; Callers (1):
;   <- 0x0002B16A (sub_2B133) [Code_Near_Call]
; ============================================================================

sub_2A796:
  ; XREF IN: 0x0002B16A(Code_Near_Call)
  0002A796  043415            bcc     loc_2A7AE, T0 <= #0  ; XREF OUT: 0x0002A7AE:loc_2A7AE
  0002A799  7C000194          sub     #1, T0, AR1
  0002A79D  529E              mov     AR1, BRC0
  0002A79F  EC01BE            amar    *AR0, XAR3
  0002A7A2  1490B0            aadd    AR1, AR3
  0002A7A5  4B83              || rptblocal loc_2A7AA  ; XREF OUT: 0x0002A7AA:loc_2A7AA
  0002A7A7  180110            and     #1, AC0, AC1
loc_2A7AA:
  ; XREF IN: 0x0002A7A5(Data_Informational)
  0002A7AA  C165              mov     AC1, *AR3-
  0002A7AC  4540              || sfts AC0, #-1
loc_2A7AE:
  ; XREF IN: 0x0002A796(Code_Near_Jump)
  0002A7AE  B407              amar    *(AR0+T0)
  0002A7B0  4804              ret
