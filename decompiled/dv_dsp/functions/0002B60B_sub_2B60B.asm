; ============================================================================
; Function: sub_2B60B
; Address:  0x0002B60B - 0x0002B624 (size=25 bytes, chunks=1)
; Callers (12):
;   <- 0x00022B96 (sub_22A89) [Code_Near_Call]
;   <- 0x00022BA1 (sub_22A89) [Code_Near_Call]
;   <- 0x00023106 (sub_22FE6) [Code_Near_Call]
;   <- 0x00023111 (sub_22FE6) [Code_Near_Call]
;   <- 0x00026BA0 (sub_26B22) [Code_Near_Call]
;   <- 0x00026BAF (sub_26B22) [Code_Near_Call]
;   <- 0x00028649 (sub_285CD) [Code_Near_Call]
;   <- 0x00028658 (sub_285CD) [Code_Near_Call]
;   <- 0x0002879D (sub_28756) [Code_Near_Call]
;   <- 0x00029B7A (sub_29A46) [Code_Near_Call]
;   <- 0x00029B8E (sub_29A46) [Code_Near_Call]
;   <- 0x00029BBD (sub_29A46) [Code_Near_Call]
; Callees (1):
;   -> 0x0002A734 (sub_2A734) [Code_Near_Call]
; ============================================================================

sub_2B60B:
  ; XREF IN: 0x00022B96(Code_Near_Call), 0x00022BA1(Code_Near_Call), 0x00023106(Code_Near_Call), 0x00023111(Code_Near_Call), 0x00026BA0(Code_Near_Call), 0x00026BAF(Code_Near_Call), 0x00028649(Code_Near_Call), 0x00028658(Code_Near_Call), ... (+4)
  0002B60B  50D5              pshboth XAR5
  0002B60D  2259              mov     T1, AR1
  0002B60F  2245              mov     T0, T1
  0002B611  EC01DE            amar    *AR0, XAR5
  0002B614  2394              || mov AR1, T0
  0002B616  EDA18F            mov     dbl(*AR5), XAR0
  0002B619  6C02A734          call    sub_2A734  ; XREF OUT: 0x0002A734:sub_2A734
  0002B61D  EBA185            mov     XAR0, dbl(*AR5)
  0002B620  50D4              popboth XAR5
  0002B622  4804              ret
