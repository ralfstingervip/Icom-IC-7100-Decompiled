; ============================================================================
; Function: sub_165FE
; Address:  0x000165FE - 0x0001662E (size=48 bytes, chunks=1)
; Callers (1):
;   <- 0x000142AF (sub_14201) [Code_Near_Call]
; ============================================================================

sub_165FE:
  ; XREF IN: 0x000142AF(Code_Near_Call)
  000165FE  9080              mov     XAR0, AC0
  00016600  2241              mov     T0, AC1
  00016602  76FFF091          bfxtr   #0FFF0h, AC1, AR1
  00016606  7DFFFF29          and     #0FFFFh, AR1, AC2
  0001660A  2420              add     AC2, AC0
  0001660C  900B              mov     AC0, XAR3
  0001660E  7A00000A          mov     #0 << #16, AC0
  00016612  3719              || not AC1, AR1
  00016614  7E526600          or      #5266h, AC0, AC0
  00016618  180F19            and     #0Fh, AR1, AC1
  0001661B  2410              add     AC1, AC0
  0001661D  900A              mov     AC0, XAR2
  0001661F  AA41              mov     *AR2, AR2
  00016621  DA619A            or      *AR3, AR2, AR1
  00016624  36AA              not     AR2
  00016626  28A9              and     AR2, AR1
  00016628  9E85              xccpart T1 == #0
  0001662A  C961              mov     AR1, *AR3
  0001662C  4804              ret
