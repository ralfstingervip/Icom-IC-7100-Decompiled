; ============================================================================
; Function: sub_16413
; Address:  0x00016413 - 0x00016437 (size=36 bytes, chunks=1)
; Callers (4):
;   <- 0x0001643B (sub_16437) [Code_Near_Call]
;   <- 0x00016440 (sub_16437) [Code_Near_Call]
;   <- 0x00016463 (sub_16437) [Code_Near_Call]
;   <- 0x0001646C (sub_16437) [Code_Near_Call]
; ============================================================================

sub_16413:
  ; XREF IN: 0x0001643B(Code_Near_Call), 0x00016440(Code_Near_Call), 0x00016463(Code_Near_Call), 0x0001646C(Code_Near_Call)
  00016413  DF3193002DFD      mov     uns(low_byte(*(#word_5BFA))), AR1  ; XREF OUT: 0x00005BFA:word_5BFA
  00016419  7A00000A          mov     #0 << #16, AC0
  0001641D  7DFFFF19          and     #0FFFFh, AR1, AC1
  00016421  7E3DFF00          or      #3DFFh, AC0, AC0
  00016425  2410              add     AC1, AC0
  00016427  900B              mov     AC0, XAR3
  00016429  4019              add     #1, AR1
  0001642B  18FF99            and     #0FFh, AR1, AR1
  0001642E  C461              mov     T0, *AR3
  00016430  C931002DFD        mov     AR1, *(#word_5BFA)  ; XREF OUT: 0x00005BFA:word_5BFA
  00016435  4804              ret
