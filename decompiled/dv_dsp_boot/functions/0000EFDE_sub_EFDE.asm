; ============================================================================
; Function: sub_EFDE
; Address:  0x0000EFDE - 0x0000F011 (size=51 bytes, chunks=1)
; Callers (1):
;   <- 0x0000F105 (sub_F0FE) [Code_Near_Call]
; ============================================================================

sub_EFDE:
  ; XREF IN: 0x0000F105(Code_Near_Call)
  0000EFDE  4EFF              aadd    #-1, SP
  0000EFE0  E651201C04        mov     #20h, port(#1C04h)
  0000EFE5  FB5100BF1C05      mov     #0BFh, port(#1C05h)
  0000EFEB  E60000            mov     #0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0000EFEE  20                nop
  0000EFEF  20                nop
  0000EFF0  760064A8          mov     #64h, AR2
  0000EFF4  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  0000EFF6  1298A4            cmpu    AR1 >= AR2, TC1
  0000EFF9  21                || nop
  0000EFFA  046410            bcc     loc_F00D, TC1  ; XREF OUT: 0x0000F00D:loc_F00D
loc_EFFD:
  ; XREF IN: 0x0000F00A(Code_Near_Jump)
  0000EFFD  F7000001          add     #1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0000F001  20                nop
  0000F002  20                nop
  0000F003  20                nop
  0000F004  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  0000F006  1294A4            cmpu    AR1 < AR2, TC1
  0000F009  21                || nop
  0000F00A  0464F0            bcc     loc_EFFD, TC1  ; XREF OUT: 0x0000EFFD:loc_EFFD
loc_F00D:
  ; XREF IN: 0x0000EFFA(Code_Near_Jump)
  0000F00D  4E01              aadd    #1, SP
  0000F00F  4804              ret
