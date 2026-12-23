; ============================================================================
; Function: sub_E3CE
; Address:  0x0000E3CE - 0x0000E406 (size=56 bytes, chunks=1)
; Callers (1):
;   <- 0x0000F11B (sub_F0FE) [Code_Near_Call]
; Callees (1):
;   -> 0x0000E70B (sub_E70B) [Code_Near_Call]
; ============================================================================

sub_E3CE:
  ; XREF IN: 0x0000F11B(Code_Near_Call)
  0000E3CE  4EFB              aadd    #-5, SP
  0000E3D0  9048              mov     XSP, XAR0
  0000E3D2  EC31BE03FFFC      amar    *(#3FFFCh), XAR3  ; XREF OUT: 0x0007FFF8
  0000E3D8  3C44              mov     #4, T0
  0000E3DA  90B0              mov     XAR3, AC0
  0000E3DC  6C00E70B          call    sub_E70B  ; XREF OUT: 0x0000E70B:sub_E70B
  0000E3E0  904A              mov     XSP, XAR2
  0000E3E2  EC31BE0079A5      amar    *(#word_F34A), XAR3  ; XREF OUT: 0x0000F34A:word_F34A
  0000E3E8  160039            mov     #3, BRC0
  0000E3EB  0E000C            rptb    loc_E3FC  ; XREF OUT: 0x0000E3FC:loc_E3FC
  0000E3EE  3D04              || mov #0, T0
  0000E3F0  8A418CA9          mov     *AR2, AR4
  0000E3F4  12CC94            cmpu    AR4 != AR1, TC1
  0000E3F7  21                || nop
  0000E3F8  6364              bcc     loc_E400, TC1  ; XREF OUT: 0x0000E400:loc_E400
  0000E3FA  B463              amar    *AR3+
loc_E3FC:
  ; XREF IN: 0x0000E3EB(Data_Informational)
  0000E3FC  B443              amar    *AR2+
  0000E3FE  4A02              b       loc_E402  ; XREF OUT: 0x0000E402:loc_E402
loc_E400:
  ; XREF IN: 0x0000E3F8(Code_Near_Jump)
  0000E400  3C14              mov     #1, T0
loc_E402:
  ; XREF IN: 0x0000E3FE(Code_Near_Jump)
  0000E402  4E05              aadd    #5, SP
  0000E404  4804              ret
