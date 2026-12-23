; ============================================================================
; Function: sub_2A734
; Address:  0x0002A734 - 0x0002A751 (size=29 bytes, chunks=1)
; Callers (4):
;   <- 0x000267F6 (sub_26766) [Code_Near_Call]
;   <- 0x0002A776 (sub_2A751) [Code_Near_Call]
;   <- 0x0002A78D (sub_2A751) [Code_Near_Call]
;   <- 0x0002B619 (sub_2B60B) [Code_Near_Call]
; ============================================================================

sub_2A734:
  ; XREF IN: 0x000267F6(Code_Near_Call), 0x0002A776(Code_Near_Call), 0x0002A78D(Code_Near_Call), 0x0002B619(Code_Near_Call)
  0002A734  043515            bcc     loc_2A74C, T1 <= #0  ; XREF OUT: 0x0002A74C:loc_2A74C
  0002A737  7C000195          sub     #1, T1, AR1
  0002A73B  529E              mov     AR1, BRC0
  0002A73D  EC01BE            amar    *AR0, XAR3
  0002A740  1490B0            aadd    AR1, AR3
  0002A743  4B85              || rptblocal loc_2A74A  ; XREF OUT: 0x0002A74A:loc_2A74A
  0002A745  4444              sfts    T0, #-1
  0002A747  190104            || and #1, T0, AC0
loc_2A74A:
  ; XREF IN: 0x0002A743(Data_Informational)
  0002A74A  C065              mov     AC0, *AR3-
loc_2A74C:
  ; XREF IN: 0x0002A734(Code_Near_Jump)
  0002A74C  145080            aadd    T1, AR0
  0002A74F  4904              || ret
