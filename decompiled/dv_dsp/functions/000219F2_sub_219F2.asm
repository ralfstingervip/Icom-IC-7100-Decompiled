; ============================================================================
; Function: sub_219F2
; Address:  0x000219F2 - 0x00021A7C (size=138 bytes, chunks=1)
; Callers (1):
;   <- 0x00021B3D (sub_21A7C) [Code_Near_Call]
; Callees (2):
;   -> 0x000241D2 (sub_241D2) [Code_Near_Call]
;   -> 0x00024152 (sub_24152) [Code_Near_Call]
; ============================================================================

sub_219F2:
  ; XREF IN: 0x00021B3D(Code_Near_Call)
  000219F2  3876              psh     T3, T2
  000219F4  50D5              pshboth XAR5
  000219F6  50F5              pshboth XAR7
  000219F8  4EFD              aadd    #-3, SP
  000219FA  2246              mov     T0, T2
  000219FC  EC01FE            amar    *AR0, XAR7
  000219FF  4763              || bset FRCT
  00021A01  D3F506            mpym    *(AR7-T1), T2, AC0
  00021A04  100910            mant    AC0, AC0
  00021A07  D6F795            add     *AR7(T1), T1, AR1
  00021A0A  7B000FD9          add     #0Fh, AR1, AR5
  00021A0E  EB0008            mov     AC0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00021A11  4405              mov     hi(AC0), T1
  00021A13  ECFFAE            amar    *(AR7-T0B), XAR2
  00021A16  D3F915            mpym    +AR7, T1, AC1
  00021A19  D6FB9D            add     -AR7, AR5, AR1
  00021A1C  A4FD              mov     *(AR7+T0B), T0
  00021A1E  115930            || mant AC1, AC1
  00021A21  4662              bclr    FRCT
  00021A23  2479              add     T3, AR1
  00021A25  A541              mov     *AR2, T1
  00021A27  4518              || mov hi(AC1), AR0
  00021A29  6C0241D2          call    sub_241D2  ; XREF OUT: 0x000241D2:sub_241D2
  00021A2D  B000              mov     IER0 << #16, AC0  ; XREF OUT: 0x00000000:MMR_IER0
  00021A2F  4763              || bset FRCT
  00021A31  5808              mpy     T2, AC0
  00021A33  100920            mant    AC0, AC0
  00021A36  C4FD              mov     T0, *(AR7+T0B)
  00021A38  256D              || add T2, AR5
  00021A3A  7B000F9D          add     #0Fh, AR5, AR1
  00021A3E  ECE1AE            amar    *AR7, XAR2
  00021A41  4762              || bclr FRCT
  00021A43  A5ED0009          mov     *AR7(#9), T1
  00021A47  1409A4            aadd    #9, AR2
  00021A4A  4508              || mov hi(AC0), AR0
  00021A4C  A4ED0008          mov     *AR7(#8), T0
  00021A50  6C0241D2          call    sub_241D2  ; XREF OUT: 0x000241D2:sub_241D2
  00021A54  C4ED0008          mov     T0, *AR7(#8)
  00021A58  2245              mov     T0, T1
  00021A5A  043515            bcc     loc_21A72, T1 <= #0  ; XREF OUT: 0x00021A72:loc_21A72
  00021A5D  ECED9E0001        amar    *AR7(#1), XAR1
  00021A62  B0FD              mov     *(AR7+T0B) << #16, AC0
  00021A64  A4FF              mov     *(AR7-T0B), T0
  00021A66  A8ED0009          mov     *AR7(#9), AR0
  00021A6A  6C024152          call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  00021A6E  C4ED0000          mov     T0, *AR7(#0)
loc_21A72:
  ; XREF IN: 0x00021A5A(Code_Near_Jump)
  00021A72  4E03              aadd    #3, SP
  00021A74  50F4              popboth XAR7
  00021A76  50D4              popboth XAR5
  00021A78  3A76              pop     T3, T2
  00021A7A  4804              ret
