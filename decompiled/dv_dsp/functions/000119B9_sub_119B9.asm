; ============================================================================
; Function: sub_119B9
; Address:  0x000119B9 - 0x00011A12 (size=89 bytes, chunks=1)
; Callers (1):
;   <- 0x00011ADC (sub_11A4D) [Code_Near_Call]
; Callees (1):
;   -> 0x000116EC (sub_116EC) [Code_Near_Call]
; ============================================================================

sub_119B9:
  ; XREF IN: 0x00011ADC(Code_Near_Call)
  000119B9  5066              psh     T2
  000119BB  50D5              pshboth XAR5
  000119BD  4EFF              aadd    #-1, SP
  000119BF  EC318E0045AE      amar    *(#word_8B5C), XAR0  ; XREF OUT: 0x00008B5C:word_8B5C
  000119C5  2241              mov     T0, AC1
  000119C7  9080              mov     XAR0, AC0
  000119C9  7B005211          add     #52h, AC1
  000119CD  2410              add     AC1, AC0
  000119CF  900D              mov     AC0, XAR5
  000119D1  145284            aadd    #52h, AR0
  000119D4  76004158          mov     #41h, T1
  000119D8  76005B68          mov     #5Bh, T2
loc_119DC:
  ; XREF IN: 0x000119EA(Code_Near_Jump)
  000119DC  C5A1              mov     T1, *AR5
  000119DE  08FD0B            call    sub_116EC  ; XREF OUT: 0x000116EC:sub_116EC
  000119E1  040426            bcc     loc_11A0A, T0 == #0  ; XREF OUT: 0x00011A0A:loc_11A0A
  000119E4  4015              add     #1, T1
  000119E6  125460            cmp     T1 < T2, TC1
  000119E9  21                || nop
  000119EA  0464EF            bcc     loc_119DC, TC1  ; XREF OUT: 0x000119DC:loc_119DC
  000119ED  3C19              mov     #1, AR1
  000119EF  124C90            cmp     T0 != AR1, TC1
  000119F2  21                || nop
  000119F3  046414            bcc     loc_11A0A, TC1  ; XREF OUT: 0x00011A0A:loc_11A0A
  000119F6  E6A120            mov     #20h, *AR5
  000119F9  08FCF0            call    sub_116EC  ; XREF OUT: 0x000116EC:sub_116EC
  000119FC  3C19              mov     #1, AR1
  000119FE  124C90            cmp     T0 != AR1, TC1
  00011A01  21                || nop
  00011A02  6364              bcc     loc_11A0A, TC1  ; XREF OUT: 0x00011A0A:loc_11A0A
  00011A04  E6A12F            mov     #2Fh, *AR5
  00011A07  08FCE2            call    sub_116EC  ; XREF OUT: 0x000116EC:sub_116EC
loc_11A0A:
  ; XREF IN: 0x000119E1(Code_Near_Jump), 0x000119F3(Code_Near_Jump), 0x00011A02(Code_Near_Jump)
  00011A0A  4E01              aadd    #1, SP
  00011A0C  50D4              popboth XAR5
  00011A0E  5062              pop     T2
  00011A10  4804              ret
