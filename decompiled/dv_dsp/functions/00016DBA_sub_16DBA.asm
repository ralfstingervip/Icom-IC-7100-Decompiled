; ============================================================================
; Function: sub_16DBA
; Address:  0x00016DBA - 0x00016DCB (size=17 bytes, chunks=1)
; Callers (2):
;   <- 0x00013F5A (sub_13EEE) [Code_Near_Call]
;   <- 0x00013F8A (sub_13EEE) [Code_Near_Call]
; Callees (1):
;   -> 0x000269B9 (sub_269B9) [Code_Near_Call]
; ============================================================================

sub_16DBA:
  ; XREF IN: 0x00013F5A(Code_Near_Call), 0x00013F8A(Code_Near_Call)
  00016DBA  2254              mov     T1, T0
  00016DBC  22A5              mov     AR2, T1
  00016DBE  4EFF              aadd    #-1, SP
  00016DC0  EC61AE            amar    *AR3, XAR2
  00016DC3  6C0269B9          call    sub_269B9  ; XREF OUT: 0x000269B9:sub_269B9
  00016DC7  4E01              aadd    #1, SP
  00016DC9  4804              ret
