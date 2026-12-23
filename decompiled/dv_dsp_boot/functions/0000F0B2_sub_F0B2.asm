; ============================================================================
; Function: sub_F0B2
; Address:  0x0000F0B2 - 0x0000F0FE (size=76 bytes, chunks=1)
; Callers (1):
;   <- 0x0000F100 (sub_F0FE) [Code_Near_Call]
; ============================================================================

sub_F0B2:
  ; XREF IN: 0x0000F100(Code_Near_Call)
  0000F0B2  FB31FFFF000001    mov     #-1, *(#IFR0)  ; XREF OUT: 0x00000002:MMR_IFR0
  0000F0B9  FB31FFFF000046    mov     #-1, *(#IFR1)  ; XREF OUT: 0x0000008C:MMR_IFR1
  0000F0C0  E63100000000      mov     #0, *(#IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  0000F0C6  E63100000045      mov     #0, *(#IER1)  ; XREF OUT: 0x0000008A:MMR_IER1
  0000F0CC  20                nop
  0000F0CD  20                nop
  0000F0CE  76FFFFA8          mov     #-1, AR2
  0000F0D2  A931000049        mov     *(#IVPD), AR1  ; XREF OUT: 0x00000092:MMR_IVPD
  0000F0D7  129CA4            cmpu    AR1 != AR2, TC1
  0000F0DA  21                || nop
  0000F0DB  67E4              bcc     loc_F0EC, TC1  ; XREF OUT: 0x0000F0EC:loc_F0EC
  0000F0DD  A93100004A        mov     *(#IVPH), AR1  ; XREF OUT: 0x00000094:MMR_IVPH
  0000F0E2  129CA4            cmpu    AR1 != AR2, TC1
  0000F0E5  21                || nop
  0000F0E6  3C14              mov     #1, T0
  0000F0E8  9EF4              xccpart !TC1
  0000F0EA  6174              bcc     loc_F0EE, !TC1  ; XREF OUT: 0x0000F0EE:loc_F0EE
loc_F0EC:
  ; XREF IN: 0x0000F0DB(Code_Near_Jump)
  0000F0EC  3C04              mov     #0, T0
loc_F0EE:
  ; XREF IN: 0x0000F0EA(Code_Near_Jump)
  0000F0EE  FB3100FF000049    mov     #0FFh, *(#IVPD)  ; XREF OUT: 0x00000092:MMR_IVPD
  0000F0F5  FB3100FF00004A    mov     #0FFh, *(#IVPH)  ; XREF OUT: 0x00000094:MMR_IVPH
  0000F0FC  4804              ret
