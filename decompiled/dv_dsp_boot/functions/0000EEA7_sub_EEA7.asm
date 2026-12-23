; ============================================================================
; Function: sub_EEA7
; Address:  0x0000EEA7 - 0x0000EEC8 (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0x0000ED6D (sub_ED68) [Code_Near_Call]
; Callees (1):
;   -> 0x0000E977 (sub_E977) [Code_Near_Call]
; ============================================================================

sub_EEA7:
  ; XREF IN: 0x0000ED6D(Code_Near_Call)
  0000EEA7  4EFF              aadd    #-1, SP
  0000EEA9  EC31BE002800      amar    *(#word_5000), XAR3  ; XREF OUT: 0x00005000:word_5000
  0000EEAF  0C0306            rpt     #306h
  0000EEB2  E66300            mov     #0, *AR3+
  0000EEB5  6C00E977          call    sub_E977  ; XREF OUT: 0x0000E977:sub_E977
  0000EEB9  A9511C0A          mov     port(#1C0Ah), AR1
  0000EEBD  EC1E92            bclr    @0Fh, AR1
  0000EEC0  C9511C0A          mov     AR1, port(#1C0Ah)
  0000EEC4  4E01              aadd    #1, SP
  0000EEC6  4804              ret
