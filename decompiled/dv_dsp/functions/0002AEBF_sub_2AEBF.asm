; ============================================================================
; Function: sub_2AEBF
; Address:  0x0002AEBF - 0x0002AF19 (size=90 bytes, chunks=1)
; Callers (1):
;   <- 0x00022A4C (sub_22A1D) [Code_Near_Call]
; Callees (2):
;   -> 0x00028383 (sub_28383) [Code_Near_Call]
;   -> 0x0002AE60 (sub_2AE60) [Code_Near_Call]
; ============================================================================

sub_2AEBF:
  ; XREF IN: 0x00022A4C(Code_Near_Call)
  0002AEBF  3876              psh     T3, T2
  0002AEC1  50D5              pshboth XAR5
  0002AEC3  50E5              pshboth XAR6
  0002AEC5  50F5              pshboth XAR7
  0002AEC7  EC01DE            amar    *AR0, XAR5
  0002AECA  EC218E            amar    *AR1, XAR0
  0002AECD  2357              || mov T1, T3
  0002AECF  4EFE              aadd    #-2, SP
  0002AED1  EC41FE            amar    *AR2, XAR7
  0002AED4  2346              || mov T0, T2
  0002AED6  6C028383          call    sub_28383  ; XREF OUT: 0x00028383:sub_28383
  0002AEDA  224E              mov     T0, AR6
  0002AEDC  CE00              mov     AR6, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0002AEDE  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  0002AEE1  2375              || mov T3, T1
  0002AEE3  ECE19E            amar    *AR7, XAR1
  0002AEE6  2364              || mov T2, T0
  0002AEE8  08FF75            call    sub_2AE60  ; XREF OUT: 0x0002AE60:sub_2AE60
  0002AEEB  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  0002AEED  C9A1              mov     AR1, *AR5
  0002AEEF  763E6698          mov     #3E66h, AR1
  0002AEF3  1298E0            cmp     AR1 >= AR6, TC1
  0002AEF6  046412            bcc     loc_2AF0B, TC1  ; XREF OUT: 0x0002AF0B:loc_2AF0B
  0002AEF9  76020008          mov     #200h, AC0
  0002AEFD  23E1              || mov AR6, AC1
  0002AEFF  D70011            sub     IER0, AC1  ; XREF OUT: 0x00000000:MMR_IER0
  0002AF02  120810            cmp     AC0 >= AC1, TC1
  0002AF05  3C14              mov     #1, T0
  0002AF07  9EF4              xccpart !TC1
  0002AF09  6174              bcc     loc_2AF0D, !TC1  ; XREF OUT: 0x0002AF0D:loc_2AF0D
loc_2AF0B:
  ; XREF IN: 0x0002AEF6(Code_Near_Jump)
  0002AF0B  3C04              mov     #0, T0
loc_2AF0D:
  ; XREF IN: 0x0002AF09(Code_Near_Jump)
  0002AF0D  4E02              aadd    #2, SP
  0002AF0F  50F4              popboth XAR7
  0002AF11  50E4              popboth XAR6
  0002AF13  50D4              popboth XAR5
  0002AF15  3A76              pop     T3, T2
  0002AF17  4804              ret
