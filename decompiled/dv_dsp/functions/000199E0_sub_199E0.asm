; ============================================================================
; Function: sub_199E0
; Address:  0x000199E0 - 0x000199FF (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0x00015635 (sub_15091) [Code_Near_Call]
; ============================================================================

sub_199E0:
  ; XREF IN: 0x00015635(Code_Near_Call)
  000199E0  4EFF              aadd    #-1, SP
  000199E2  225C              mov     T1, AR4
  000199E4  3351              || abs T1, AC1
  000199E6  C100              mov     AC1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  000199E8  3340              || abs T0, AC0
  000199EA  4682              bclr    SXMD
  000199EC  4D0F              || rpt #0Fh
  000199EE  DE0003            subc    IER0, AC0  ; XREF OUT: 0x00000000:MMR_IER0
  000199F1  4683              bset    SXMD
  000199F3  2C4C              xor     T0, AR4
  000199F5  2204              mov     AC0, T0
  000199F7  3444              neg     T0
  000199F9  9EAC              xccpart AR4 < #0
  000199FB  4E01              aadd    #1, SP
  000199FD  4804              ret
