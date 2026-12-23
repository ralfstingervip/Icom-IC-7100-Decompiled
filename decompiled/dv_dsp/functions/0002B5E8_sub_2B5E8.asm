; ============================================================================
; Function: sub_2B5E8
; Address:  0x0002B5E8 - 0x0002B60B (size=35 bytes, chunks=1)
; Callers (9):
;   <- 0x00022C12 (sub_22BEB) [Code_Near_Call]
;   <- 0x00022C1D (sub_22BEB) [Code_Near_Call]
;   <- 0x00028802 (sub_287E7) [Code_Near_Call]
;   <- 0x0002880D (sub_287E7) [Code_Near_Call]
;   <- 0x00029214 (sub_291D3) [Code_Near_Call]
;   <- 0x00029223 (sub_291D3) [Code_Near_Call]
;   <- 0x00029359 (sub_2931F) [Code_Near_Call]
;   <- 0x00029CC9 (sub_29BCB) [Code_Near_Call]
;   <- 0x00029CD6 (sub_29BCB) [Code_Near_Call]
; Callees (1):
;   -> 0x0002A7B2 (sub_2A7B2) [Code_Near_Call]
; ============================================================================

sub_2B5E8:
  ; XREF IN: 0x00022C12(Code_Near_Call), 0x00022C1D(Code_Near_Call), 0x00028802(Code_Near_Call), 0x0002880D(Code_Near_Call), 0x00029214(Code_Near_Call), 0x00029223(Code_Near_Call), 0x00029359(Code_Near_Call), 0x00029CC9(Code_Near_Call), ... (+1)
  0002B5E8  5066              psh     T2
  0002B5EA  50D5              pshboth XAR5
  0002B5EC  4EFF              aadd    #-1, SP
  0002B5EE  EC01DE            amar    *AR0, XAR5
  0002B5F1  2346              || mov T0, T2
  0002B5F3  EDA18F            mov     dbl(*AR5), XAR0
  0002B5F6  6C02A7B2          call    sub_2A7B2  ; XREF OUT: 0x0002A7B2:sub_2A7B2
  0002B5FA  EDA1BF            mov     dbl(*AR5), XAR3
  0002B5FD  8EA1BB10B560      mov     XAR3, dbl(*AR5)
  0002B603  4E01              aadd    #1, SP
  0002B605  50D4              popboth XAR5
  0002B607  5062              pop     T2
  0002B609  4804              ret
