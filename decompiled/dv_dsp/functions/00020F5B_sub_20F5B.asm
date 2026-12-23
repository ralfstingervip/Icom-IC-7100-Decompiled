; ============================================================================
; Function: sub_20F5B
; Address:  0x00020F5B - 0x00020F74 (size=25 bytes, chunks=1)
; Callers (2):
;   <- 0x00020F8D (sub_20F74) [Code_Near_Call]
;   <- 0x00021359 (sub_2134A) [Code_Near_Call]
; ============================================================================

sub_20F5B:
  ; XREF IN: 0x00020F8D(Code_Near_Call), 0x00021359(Code_Near_Call)
  00020F5B  7C000294          sub     #2, T0, AR1
  00020F5F  529C              mov     AR1, CSR
  00020F61  4663              bset    FRCT
  00020F63  3C15              mov     #1, T1
  00020F65  3C00              mov     #0, AC0
  00020F67  B403              amar    *AR0+
  00020F69  4800              rpt     CSR
  00020F6B  D40304            macm    *AR0+, T1, AC0
  00020F6E  4115              || add #1, T1
  00020F70  4662              bclr    FRCT
  00020F72  4804              ret
