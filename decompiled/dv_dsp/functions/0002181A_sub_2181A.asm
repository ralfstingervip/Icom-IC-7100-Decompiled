; ============================================================================
; Function: sub_2181A
; Address:  0x0002181A - 0x000218BF (size=165 bytes, chunks=1)
; Callers (1):
;   <- 0x0002ADD1 (sub_2AD9C) [Code_Near_Call]
; Callees (4):
;   -> 0x0002A629 (sub_2A629) [Code_Near_Call]
;   -> 0x000210AF (sub_210AF) [Code_Near_Call]
;   -> 0x000213DB (sub_213DB) [Code_Near_Call]
;   -> 0x00021602 (sub_21602) [Code_Near_Call]
; ============================================================================

sub_2181A:
  ; XREF IN: 0x0002ADD1(Code_Near_Call)
  0002181A  3876              psh     T3, T2
  0002181C  50D5              pshboth XAR5
  0002181E  50E5              pshboth XAR6
  00021820  50F5              pshboth XAR7
  00021822  76008048          mov     #80h, T0
  00021826  2346              || mov T0, T2
  00021828  4EFA              aadd    #-6, SP
  0002182A  EC21FE            amar    *AR1, XAR7
  0002182D  EC41DE            amar    *AR2, XAR5
  00021830  EC01EE            amar    *AR0, XAR6
  00021833  EC049E            amar    ST0_55, XAR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00021836  FB0600FF          mov     #0FFh, ST1_55  ; XREF OUT: 0x00000006:MMR_ST1_55
  0002183A  C604              mov     T2, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002183C  ECE18E            amar    *AR7, XAR0
  0002183F  2357              || mov T1, T3
  00021841  6C02A629          call    sub_2A629  ; XREF OUT: 0x0002A629:sub_2A629
  00021845  EB0808            mov     AC0, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00021848  A908              mov     ST3_55, AR1  ; XREF OUT: 0x00000008:MMR_ST3_55
  0002184A  040964            bcc     loc_218B1, AR1 == #0  ; XREF OUT: 0x000218B1:loc_218B1
  0002184D  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002184F  3FDA              || mov #-0Dh, AR2
  00021851  1294A0            cmp     AR1 < AR2, TC1
  00021854  04645A            bcc     loc_218B1, TC1  ; XREF OUT: 0x000218B1:loc_218B1
  00021857  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00021859  A4B9              mov     +AR5, T0
  0002185B  C900              mov     AR1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0002185D  EC068E            amar    ST1_55, XAR0  ; XREF OUT: 0x00000006:MMR_ST1_55
  00021860  ECE1AE            amar    *AR7, XAR2
  00021863  AC08              mov     ST3_55, AR4  ; XREF OUT: 0x00000008:MMR_ST3_55
  00021865  2365              || mov T2, T1
  00021867  ECC19E            amar    *AR6, XAR1
  0002186A  237B              || mov T3, AR3
  0002186C  08F840            call    sub_210AF  ; XREF OUT: 0x000210AF:sub_210AF
  0002186F  3C19              mov     #1, AR1
  00021871  124090            cmp     T0 == AR1, TC1
  00021874  04643A            bcc     loc_218B1, TC1  ; XREF OUT: 0x000218B1:loc_218B1
  00021877  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00021879  EC068E            amar    ST1_55, XAR0  ; XREF OUT: 0x00000006:MMR_ST1_55
  0002187C  C900              mov     AR1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0002187E  ECE1BE            amar    *AR7, XAR3
  00021881  ECA1AE            amar    *AR5, XAR2
  00021884  AC08              mov     ST3_55, AR4  ; XREF OUT: 0x00000008:MMR_ST3_55
  00021886  2364              || mov T2, T0
  00021888  ECC19E            amar    *AR6, XAR1
  0002188B  2375              || mov T3, T1
  0002188D  08FB4B            call    sub_213DB  ; XREF OUT: 0x000213DB:sub_213DB
  00021890  3C19              mov     #1, AR1
  00021892  124090            cmp     T0 == AR1, TC1
  00021895  046419            bcc     loc_218B1, TC1  ; XREF OUT: 0x000218B1:loc_218B1
  00021898  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002189A  EC068E            amar    ST1_55, XAR0  ; XREF OUT: 0x00000006:MMR_ST1_55
  0002189D  C900              mov     AR1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0002189F  ECE1BE            amar    *AR7, XAR3
  000218A2  ECA1AE            amar    *AR5, XAR2
  000218A5  AC08              mov     ST3_55, AR4  ; XREF OUT: 0x00000008:MMR_ST3_55
  000218A7  2364              || mov T2, T0
  000218A9  ECC19E            amar    *AR6, XAR1
  000218AC  2375              || mov T3, T1
  000218AE  08FD51            call    sub_21602  ; XREF OUT: 0x00021602:sub_21602
loc_218B1:
  ; XREF IN: 0x0002184A(Code_Near_Jump), 0x00021854(Code_Near_Jump), 0x00021874(Code_Near_Jump), 0x00021895(Code_Near_Jump)
  000218B1  A406              mov     ST1_55, T0  ; XREF OUT: 0x00000006:MMR_ST1_55
  000218B3  4E06              aadd    #6, SP
  000218B5  50F4              popboth XAR7
  000218B7  50E4              popboth XAR6
  000218B9  50D4              popboth XAR5
  000218BB  3A76              pop     T3, T2
  000218BD  4804              ret
