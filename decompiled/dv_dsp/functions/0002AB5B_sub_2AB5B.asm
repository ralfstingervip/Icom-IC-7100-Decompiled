; ============================================================================
; Function: sub_2AB5B
; Address:  0x0002AB5B - 0x0002ABFB (size=160 bytes, chunks=1)
; Callers (2):
;   <- 0x00022B8B (sub_22A89) [Code_Near_Call]
;   <- 0x0002307D (sub_22FE6) [Code_Near_Call]
; Callees (2):
;   -> 0x0002AB1D (sub_2AB1D) [Code_Near_Call]
;   -> 0x000294E6 (sub_294E6) [Code_Near_Call]
; ============================================================================

sub_2AB5B:
  ; XREF IN: 0x00022B8B(Code_Near_Call), 0x0002307D(Code_Near_Call)
  0002AB5B  3876              psh     T3, T2
  0002AB5D  50D5              pshboth XAR5
  0002AB5F  50E5              pshboth XAR6
  0002AB61  50F5              pshboth XAR7
  0002AB63  22B6              mov     AR3, T2
  0002AB65  EC21FE            amar    *AR1, XAR7
  0002AB68  2357              || mov T1, T3
  0002AB6A  EC01DE            amar    *AR0, XAR5
  0002AB6D  3D19              || mov #1, AR1
  0002AB6F  EC41EE            amar    *AR2, XAR6
  0002AB72  134090            || cmp T0 == AR1, TC1
  0002AB75  4EFE              aadd    #-2, SP
  0002AB77  04645C            bcc     loc_2ABD6, TC1  ; XREF OUT: 0x0002ABD6:loc_2ABD6
  0002AB7A  3C29              mov     #2, AR1
  0002AB7C  124090            cmp     T0 == AR1, TC1
  0002AB7F  046424            bcc     loc_2ABA6, TC1  ; XREF OUT: 0x0002ABA6:loc_2ABA6
  0002AB82  76767498          mov     #7674h, AR1
  0002AB86  E6A100            mov     #0, *AR5
  0002AB89  136090            || cmp T2 == AR1, TC1
  0002AB8C  7C000657          sub     #6, T3, T1
  0002AB90  9EF4              xccpart !TC1
  0002AB92  76003E08          mov     #3Eh, AC0
  0002AB96  9EF4              xccpart !TC1
  0002AB98  7C000657          sub     #6, T3, T1
  0002AB9C  9EE4              xccpart TC1
  0002AB9E  76003C08          mov     #3Ch, AC0
  0002ABA2  9EE4              xccpart TC1
  0002ABA4  4A1D              b       loc_2ABC3  ; XREF OUT: 0x0002ABC3:loc_2ABC3
loc_2ABA6:
  ; XREF IN: 0x0002AB7F(Code_Near_Jump)
  0002ABA6  76767498          mov     #7674h, AR1
  0002ABAA  126090            cmp     T2 == AR1, TC1
  0002ABAD  FBE14000          mov     #4000h, *AR7
  0002ABB1  046415            bcc     loc_2ABC9, TC1  ; XREF OUT: 0x0002ABC9:loc_2ABC9
  0002ABB4  FBA16014          mov     #6014h, *AR5
  0002ABB8  E6C10E            mov     #0Eh, *AR6
  0002ABBB  76003E08          mov     #3Eh, AC0
loc_2ABBF:
  ; XREF IN: 0x0002ABD4(Code_Near_Jump)
  0002ABBF  7C000657          sub     #6, T3, T1
loc_2ABC3:
  ; XREF IN: 0x0002ABA4(Code_Near_Jump)
  0002ABC3  5C05              sfts    AC0, T1
  0002ABC5  C000              mov     AC0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0002ABC7  4A24              b       loc_2ABED  ; XREF OUT: 0x0002ABED:loc_2ABED
loc_2ABC9:
  ; XREF IN: 0x0002ABB1(Code_Near_Jump)
  0002ABC9  FBA15000          mov     #5000h, *AR5
  0002ABCD  76003C08          mov     #3Ch, AC0
  0002ABD1  E6C10F            mov     #0Fh, *AR6
  0002ABD4  4A69              b       loc_2ABBF  ; XREF OUT: 0x0002ABBF:loc_2ABBF
loc_2ABD6:
  ; XREF IN: 0x0002AB77(Code_Near_Jump)
  0002ABD6  A4E1              mov     *AR7, T0
  0002ABD8  08FF42            call    sub_2AB1D  ; XREF OUT: 0x0002AB1D:sub_2AB1D
  0002ABDB  C400              mov     T0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0002ABDD  ECC19E            amar    *AR6, XAR1
  0002ABE0  236A              || mov T2, AR2
  0002ABE2  ECE18E            amar    *AR7, XAR0
  0002ABE5  2375              || mov T3, T1
  0002ABE7  6C0294E6          call    sub_294E6  ; XREF OUT: 0x000294E6:sub_294E6
  0002ABEB  C4A1              mov     T0, *AR5
loc_2ABED:
  ; XREF IN: 0x0002ABC7(Code_Near_Jump)
  0002ABED  A400              mov     IER0, T0  ; XREF OUT: 0x00000000:MMR_IER0
  0002ABEF  4E02              aadd    #2, SP
  0002ABF1  50F4              popboth XAR7
  0002ABF3  50E4              popboth XAR6
  0002ABF5  50D4              popboth XAR5
  0002ABF7  3A76              pop     T3, T2
  0002ABF9  4804              ret
