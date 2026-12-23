; ============================================================================
; Function: sub_16CD0
; Address:  0x00016CD0 - 0x00016CE1 (size=17 bytes, chunks=1)
; Callers (2):
;   <- 0x00014022 (sub_13EEE) [Code_Near_Call]
;   <- 0x0001403C (sub_13EEE) [Code_Near_Call]
; Callees (1):
;   -> 0x00028C0C (sub_28C0C) [Code_Near_Call]
; ============================================================================

sub_16CD0:
  ; XREF IN: 0x00014022(Code_Near_Call), 0x0001403C(Code_Near_Call)
  00016CD0  22A5              mov     AR2, T1
  00016CD2  22BA              mov     AR3, AR2
  00016CD4  4EFF              aadd    #-1, SP
  00016CD6  EC81BE            amar    *AR4, XAR3
  00016CD9  6C028C0C          call    sub_28C0C  ; XREF OUT: 0x00028C0C:sub_28C0C
  00016CDD  4E01              aadd    #1, SP
  00016CDF  4804              ret
