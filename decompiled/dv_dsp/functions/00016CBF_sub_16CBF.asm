; ============================================================================
; Function: sub_16CBF
; Address:  0x00016CBF - 0x00016CD0 (size=17 bytes, chunks=1)
; Callers (2):
;   <- 0x00013D4D (sub_13D0B) [Code_Near_Call]
;   <- 0x00013D74 (sub_13D0B) [Code_Near_Call]
; Callees (1):
;   -> 0x00024CE8 (sub_24CE8) [Code_Near_Call]
; ============================================================================

sub_16CBF:
  ; XREF IN: 0x00013D4D(Code_Near_Call), 0x00013D74(Code_Near_Call)
  00016CBF  2254              mov     T1, T0
  00016CC1  4EFF              aadd    #-1, SP
  00016CC3  22B5              mov     AR3, T1
  00016CC5  ED04BF            mov     dbl(ST0_55), XAR3  ; XREF OUT: 0x00000004:MMR_ST0_55
  00016CC8  6C024CE8          call    sub_24CE8  ; XREF OUT: 0x00024CE8:sub_24CE8
  00016CCC  4E01              aadd    #1, SP
  00016CCE  4804              ret
