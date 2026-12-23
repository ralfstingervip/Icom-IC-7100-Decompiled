; ============================================================================
; Function: sub_F221
; Address:  0x0000F221 - 0x0000F26C (size=75 bytes, chunks=1)
; Callers (1):
;   <- 0x0000F2D4 (_c_int00) [Code_Near_Call]
; Callees (1):
;   -> 0x0000F0FE (sub_F0FE) [Code_Near_Call]
; ============================================================================

sub_F221:
  ; XREF IN: 0x0000F2D4(Code_Near_Call)
  0000F221  7AFFFF0A          mov     #-1 << #16, AC0
  0000F225  7AFFFF1A          mov     #-1 << #16, AC1
  0000F229  7EFFFF00          or      #0FFFFh, AC0, AC0
  0000F22D  7EFFFF11          or      #0FFFFh, AC1, AC1
  0000F231  121C04            cmpu    AC1 != AC0, TC1
  0000F234  4EFF              aadd    #-1, SP
  0000F236  20                nop
  0000F237  20                nop
  0000F238  3C04              mov     #0, T0
  0000F23A  9EF4              xccpart !TC1
  0000F23C  9674              xcc     !TC1
  0000F23E  EC318E000000      amar    *(#IER0), XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  0000F244  04741D            bcc     loc_F264, !TC1  ; XREF OUT: 0x0000F264:loc_F264
  0000F247  7AFFFF0A          mov     #-1 << #16, AC0
  0000F24B  7EFFFF00          or      #0FFFFh, AC0, AC0
  0000F24F  900B              mov     AC0, XAR3
  0000F251  7AFFFF0A          mov     #-1 << #16, AC0
  0000F255  A461              mov     *AR3, T0
  0000F257  7EFFFF00          or      #0FFFFh, AC0, AC0
  0000F25B  900B              mov     AC0, XAR3
  0000F25D  1402B4            aadd    #2, AR3
  0000F260  90B0              mov     XAR3, AC0
  0000F262  9008              mov     AC0, XAR0
loc_F264:
  ; XREF IN: 0x0000F244(Code_Near_Jump)
  0000F264  6C00F0FE          call    sub_F0FE  ; XREF OUT: 0x0000F0FE:sub_F0FE
  0000F268  4E01              aadd    #1, SP
  0000F26A  4804              ret
