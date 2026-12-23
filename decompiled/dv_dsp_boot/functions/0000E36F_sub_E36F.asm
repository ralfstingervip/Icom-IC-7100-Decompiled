; ============================================================================
; Function: sub_E36F
; Address:  0x0000E36F - 0x0000E3CE (size=95 bytes, chunks=1)
; Callers (1):
;   <- 0x0000ECA0 (sub_EBAF) [Code_Near_Call]
; Callees (2):
;   -> 0x0000E2E5 (sub_E2E5) [Code_Near_Call]
;   -> 0x0000ED7D (sub_ED7D) [Code_Near_Call]
; ============================================================================

sub_E36F:
  ; XREF IN: 0x0000ECA0(Code_Near_Call)
  0000E36F  5066              psh     T2
  0000E371  50D5              pshboth XAR5
  0000E373  20                nop
  0000E374  20                nop
  0000E375  4EFF              aadd    #-1, SP
  0000E377  EC01DE            amar    *AR0, XAR5
  0000E37A  F0310004002CA0    cmp     *(#word_5940) == #4, TC1  ; XREF OUT: 0x00005940:word_5940
  0000E381  047442            bcc     loc_E3C6, !TC1  ; XREF OUT: 0x0000E3C6:loc_E3C6
  0000E384  04343B            bcc     loc_E3C2, T0 <= #0  ; XREF OUT: 0x0000E3C2:loc_E3C2
  0000E387  2246              mov     T0, T2
loc_E389:
  ; XREF IN: 0x0000E3BF(Code_Near_Jump)
  0000E389  EC31BE002C18      amar    *(#word_5830), XAR3  ; XREF OUT: 0x00005830:word_5830
  0000E38F  A931002C9C        mov     *(#word_5938), AR1  ; XREF OUT: 0x00005938:word_5938
  0000E394  90B0              mov     XAR3, AC0
  0000E396  7DFFFF19          and     #0FFFFh, AR1, AC1
  0000E39A  2410              add     AC1, AC0
  0000E39C  900A              mov     AC0, XAR2
  0000E39E  4019              add     #1, AR1
  0000E3A0  C931002C9C        mov     AR1, *(#word_5938)  ; XREF OUT: 0x00005938:word_5938
  0000E3A5  80A504            mov     *AR5+, *AR2
  0000E3A8  F0310081002C9C    cmp     *(#word_5938) == #129, TC1  ; XREF OUT: 0x00005938:word_5938
  0000E3AF  6674              bcc     loc_E3BD, !TC1  ; XREF OUT: 0x0000E3BD:loc_E3BD
  0000E3B1  E66100            mov     #0, *AR3
  0000E3B4  08FF2E            call    sub_E2E5  ; XREF OUT: 0x0000E2E5:sub_E2E5
  0000E3B7  E63101002C9C      mov     #1, *(#word_5938)  ; XREF OUT: 0x00005938:word_5938
loc_E3BD:
  ; XREF IN: 0x0000E3AF(Code_Near_Jump)
  0000E3BD  4216              sub     #1, T2
  0000E3BF  0416C7            bcc     loc_E389, T2 != #0  ; XREF OUT: 0x0000E389:loc_E389
loc_E3C2:
  ; XREF IN: 0x0000E384(Code_Near_Jump)
  0000E3C2  6C00ED7D          call    sub_ED7D  ; XREF OUT: 0x0000ED7D:sub_ED7D
loc_E3C6:
  ; XREF IN: 0x0000E381(Code_Near_Jump)
  0000E3C6  4E01              aadd    #1, SP
  0000E3C8  50D4              popboth XAR5
  0000E3CA  5062              pop     T2
  0000E3CC  4804              ret
