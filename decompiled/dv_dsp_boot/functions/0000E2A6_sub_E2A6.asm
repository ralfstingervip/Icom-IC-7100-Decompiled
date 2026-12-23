; ============================================================================
; Function: sub_E2A6
; Address:  0x0000E2A6 - 0x0000E2E5 (size=63 bytes, chunks=1)
; Callers (2):
;   <- 0x0000E32A (sub_E2E5) [Code_Near_Call]
;   <- 0x0000E358 (sub_E2E5) [Code_Near_Call]
; Callees (4):
;   -> 0x0000E7E9 (sub_E7E9) [Code_Near_Call]
;   -> 0x0000E69C (sub_E69C) [Code_Near_Call]
;   -> 0x0000E55F (sub_E55F) [Code_Near_Call]
;   -> 0x0000E828 (sub_E828) [Code_Near_Call]
; ============================================================================

sub_E2A6:
  ; XREF IN: 0x0000E32A(Code_Near_Call), 0x0000E358(Code_Near_Call)
  0000E2A6  5066              psh     T2
  0000E2A8  50D5              pshboth XAR5
  0000E2AA  20                nop
  0000E2AB  20                nop
  0000E2AC  4EFD              aadd    #-3, SP
  0000E2AE  EC01DE            amar    *AR0, XAR5
  0000E2B1  EB0008            mov     AC0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  0000E2B4  2346              || mov T0, T2
  0000E2B6  6C00E7E9          call    sub_E7E9  ; XREF OUT: 0x0000E7E9:sub_E7E9
  0000E2BA  6C00E69C          call    sub_E69C  ; XREF OUT: 0x0000E69C:sub_E69C
  0000E2BE  EC0048            btst    @0, T0, TC1
  0000E2C1  6574              bcc     loc_E2CD, !TC1  ; XREF OUT: 0x0000E2CD:loc_E2CD
loc_E2C3:
  ; XREF IN: 0x0000E2CA(Code_Near_Jump)
  0000E2C3  6C00E69C          call    sub_E69C  ; XREF OUT: 0x0000E69C:sub_E69C
  0000E2C7  EC0048            btst    @0, T0, TC1
  0000E2CA  0464F6            bcc     loc_E2C3, TC1  ; XREF OUT: 0x0000E2C3:loc_E2C3
loc_E2CD:
  ; XREF IN: 0x0000E2C1(Code_Near_Jump)
  0000E2CD  ED0008            mov     dbl(IER0), AC0  ; XREF OUT: 0x00000000:MMR_IER0
  0000E2D0  ECA18E            amar    *AR5, XAR0
  0000E2D3  2364              || mov T2, T0
  0000E2D5  6C00E55F          call    sub_E55F  ; XREF OUT: 0x0000E55F:sub_E55F
  0000E2D9  6C00E828          call    sub_E828  ; XREF OUT: 0x0000E828:sub_E828
  0000E2DD  4E03              aadd    #3, SP
  0000E2DF  50D4              popboth XAR5
  0000E2E1  5062              pop     T2
  0000E2E3  4804              ret
