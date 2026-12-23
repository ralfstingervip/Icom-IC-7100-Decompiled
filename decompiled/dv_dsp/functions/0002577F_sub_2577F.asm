; ============================================================================
; Function: sub_2577F
; Address:  0x0002577F - 0x00025824 (size=165 bytes, chunks=1)
; Callers (1):
;   <- 0x00023D84 (sub_23CEF) [Code_Near_Call]
; Callees (4):
;   -> 0x0002961C (sub_2961C) [Code_Near_Call]
;   -> 0x000255EB (sub_255EB) [Code_Near_Call]
;   -> 0x0002955C (sub_2955C) [Code_Near_Call]
;   -> 0x00025662 (sub_25662) [Code_Near_Call]
; ============================================================================

sub_2577F:
  ; XREF IN: 0x00023D84(Code_Near_Call)
  0002577F  3876              psh     T3, T2
  00025781  50D5              pshboth XAR5
  00025783  50F5              pshboth XAR7
  00025785  50E5              pshboth XAR6
  00025787  F79AFEE298        add     #-11Eh, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  0002578C  904E              mov     XSP, XAR6
  0002578E  ECCDDE00E4        amar    *AR6(#0E4h), XAR5
  00025793  B4A3              amar    *AR5+
  00025795  3D00              || mov #0, AC0
  00025797  EC00FE            amar    IER0, XAR7  ; XREF OUT: 0x00000000:MMR_IER0
  0002579A  EBE308            mov     AC0, dbl(*AR7+)
  0002579D  EBCD9500E0        mov     XAR1, dbl(*AR6(#0E0h))
  000257A2  EBCD8500E2        mov     XAR0, dbl(*AR6(#0E2h))
  000257A7  E6CDE200E4        mov     #-1Eh, *AR6(#0E4h)
  000257AC  EDCDAF00E0        mov     dbl(*AR6(#0E0h)), XAR2
  000257B1  ECA19E            amar    *AR5, XAR1
  000257B4  ECE18E            amar    *AR7, XAR0
  000257B7  2347              || mov T0, T3
  000257B9  6C02961C          call    sub_2961C  ; XREF OUT: 0x0002961C:sub_2961C
  000257BD  ECA1AE            amar    *AR5, XAR2
  000257C0  ECE19E            amar    *AR7, XAR1
  000257C3  ECE18E            amar    *AR7, XAR0
  000257C6  2346              || mov T0, T2
  000257C8  08FE20            call    sub_255EB  ; XREF OUT: 0x000255EB:sub_255EB
  000257CB  ECE0FE            amar    @g_dv_dsp_ver_2+0Ch, XAR7; DV DSP version string 2 (UTF-16BE): '2.00-0000'  ; XREF OUT: 0x000000E0
  000257CE  EDCDAF00E0        mov     dbl(*AR6(#0E0h)), XAR2
  000257D3  C4CD011C          mov     T0, *AR6(#11Ch)
  000257D7  3C00              mov     #0, AC0
  000257D9  E6CDE200E4        mov     #-1Eh, *AR6(#0E4h)
  000257DE  EBE308            mov     AC0, dbl(*AR7+)
  000257E1  2374              || mov T3, T0
  000257E3  ECE18E            amar    *AR7, XAR0
  000257E6  ECA19E            amar    *AR5, XAR1
  000257E9  2365              || mov T2, T1
  000257EB  6C02955C          call    sub_2955C  ; XREF OUT: 0x0002955C:sub_2955C
  000257EF  ECA1AE            amar    *AR5, XAR2
  000257F2  ECE19E            amar    *AR7, XAR1
  000257F5  ECE18E            amar    *AR7, XAR0
  000257F8  2364              || mov T2, T0
  000257FA  08FDEE            call    sub_255EB  ; XREF OUT: 0x000255EB:sub_255EB
  000257FD  2245              mov     T0, T1
  000257FF  A4CD011C          mov     *AR6(#11Ch), T0
  00025803  ECE0AE            amar    @g_dv_dsp_ver_2+0Ch, XAR2; DV DSP version string 2 (UTF-16BE): '2.00-0000'  ; XREF OUT: 0x000000E0
  00025806  237B              || mov T3, AR3
  00025808  EDCD8F00E2        mov     dbl(*AR6(#0E2h)), XAR0
  0002580D  EC009E            amar    IER0, XAR1  ; XREF OUT: 0x00000000:MMR_IER0
  00025810  236C              || mov T2, AR4
  00025812  08FE4D            call    sub_25662  ; XREF OUT: 0x00025662:sub_25662
  00025815  F79A011E98        add     #11Eh, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  0002581A  50E4              popboth XAR6
  0002581C  50F4              popboth XAR7
  0002581E  50D4              popboth XAR5
  00025820  3A76              pop     T3, T2
  00025822  4804              ret
