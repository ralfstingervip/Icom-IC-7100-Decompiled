; ============================================================================
; Function: sub_164AF
; Address:  0x000164AF - 0x00016523 (size=116 bytes, chunks=1)
; Callers (2):
;   <- 0x000133DC (sub_133B3) [Code_Near_Call]
;   <- 0x00013868 (sub_1384F) [Code_Near_Call]
; ============================================================================

sub_164AF:
  ; XREF IN: 0x000133DC(Code_Near_Call), 0x00013868(Code_Near_Call)
  000164AF  224B              mov     T0, AR3
  000164B1  A931002DFB        mov     *(#word_5BF6), AR1  ; XREF OUT: 0x00005BF6:word_5BF6
  000164B6  7D0FFFA9          and     #0FFFh, AR1, AR2
  000164BA  A931002DFC        mov     *(#word_5BF8), AR1  ; XREF OUT: 0x00005BF8:word_5BF8
  000164BF  7D0FFF99          and     #0FFFh, AR1, AR1
  000164C3  1294A4            cmpu    AR1 < AR2, TC1
  000164C6  21                || nop
  000164C7  04641A            bcc     loc_164E4, TC1  ; XREF OUT: 0x000164E4:loc_164E4
  000164CA  12A494            cmpu    AR2 < AR1, TC1
  000164CD  21                || nop
  000164CE  3C04              mov     #0, T0
  000164D0  9EF4              xccpart !TC1
  000164D2  04744C            bcc     locret_16521, !TC1  ; XREF OUT: 0x00016521:locret_16521
  000164D5  269A              sub     AR1, AR2
  000164D7  7B10004A          add     #1000h, AR2, T0
  000164DB  12B444            cmpu    AR3 < T0, TC1
  000164DE  21                || nop
  000164DF  046413            bcc     loc_164F5, TC1  ; XREF OUT: 0x000164F5:loc_164F5
  000164E2  4A13              b       loc_164F7  ; XREF OUT: 0x000164F7:loc_164F7
loc_164E4:
  ; XREF IN: 0x000164C7(Code_Near_Jump)
  000164E4  22A4              mov     AR2, T0
  000164E6  2694              sub     AR1, T0
  000164E8  12A094            cmpu    AR2 == AR1, TC1
  000164EB  21                || nop
  000164EC  046432            bcc     locret_16521, TC1  ; XREF OUT: 0x00016521:locret_16521
  000164EF  12B844            cmpu    AR3 >= T0, TC1
  000164F2  21                || nop
  000164F3  6164              bcc     loc_164F7, TC1  ; XREF OUT: 0x000164F7:loc_164F7
loc_164F5:
  ; XREF IN: 0x000164DF(Code_Near_Jump)
  000164F5  22B4              mov     AR3, T0
loc_164F7:
  ; XREF IN: 0x000164E2(Code_Near_Jump), 0x000164F3(Code_Near_Jump)
  000164F7  040422            bcc     loc_1651C, T0 == #0  ; XREF OUT: 0x0001651C:loc_1651C
  000164FA  7C0001A4          sub     #1, T0, AR2
  000164FE  52AE              mov     AR2, BRC0
  00016500  EC31BE002DFB      amar    *(#word_5BF6), XAR3  ; XREF OUT: 0x00005BF6:word_5BF6
  00016506  4A92              rptblocal loc_1651A  ; XREF OUT: 0x0001651A:loc_1651A
  00016508  7DFFFF19          and     #0FFFFh, AR1, AC1
  0001650C  90B0              mov     XAR3, AC0
  0001650E  2410              add     AC1, AC0
  00016510  900A              mov     AC0, XAR2
  00016512  4019              add     #1, AR1
  00016514  7D0FFF99          and     #0FFFh, AR1, AR1
  00016518  AA59              mov     *AR2(short(#4)), AR2
loc_1651A:
  ; XREF IN: 0x00016506(Data_Informational)
  0001651A  CA03              mov     AR2, *AR0+
loc_1651C:
  ; XREF IN: 0x000164F7(Code_Near_Jump)
  0001651C  C931002DFC        mov     AR1, *(#word_5BF8)  ; XREF OUT: 0x00005BF8:word_5BF8
locret_16521:
  ; XREF IN: 0x000164D2(Code_Near_Jump), 0x000164EC(Code_Near_Jump)
  00016521  4804              ret
