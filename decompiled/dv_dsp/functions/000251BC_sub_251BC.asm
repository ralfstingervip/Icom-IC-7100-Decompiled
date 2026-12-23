; ============================================================================
; Function: sub_251BC
; Address:  0x000251BC - 0x0002525B (size=159 bytes, chunks=1)
; Callers (2):
;   <- 0x000254DB (sub_253D6) [Code_Near_Call]
;   <- 0x000254F4 (sub_253D6) [Code_Near_Call]
; Callees (3):
;   -> 0x0002B5C0 (sub_2B5C0) [Code_Near_Call]
;   -> 0x0002A937 (sub_2A937) [Code_Near_Call]
;   -> 0x0002A01B (sub_2A01B) [Code_Near_Call]
; ============================================================================

sub_251BC:
  ; XREF IN: 0x000254DB(Code_Near_Call), 0x000254F4(Code_Near_Call)
  000251BC  50D5              pshboth XAR5
  000251BE  EC01DE            amar    *AR0, XAR5
  000251C1  A9A1              mov     *AR5, AR1
  000251C3  3D1A              || mov #1, AR2
  000251C5  1290A0            cmp     AR1 == AR2, TC1
  000251C8  04647C            bcc     loc_25247, TC1  ; XREF OUT: 0x00025247:loc_25247
  000251CB  3C2A              mov     #2, AR2
  000251CD  1290A0            cmp     AR1 == AR2, TC1
  000251D0  046463            bcc     loc_25236, TC1  ; XREF OUT: 0x00025236:loc_25236
  000251D3  3C3A              mov     #3, AR2
  000251D5  1290A0            cmp     AR1 == AR2, TC1
  000251D8  04747C            bcc     loc_25257, !TC1  ; XREF OUT: 0x00025257:loc_25257
  000251DB  EDAD8F0040        mov     dbl(*AR5(#40h)), XAR0
  000251E0  76003858          mov     #38h, T1
  000251E4  3C04              mov     #0, T0
  000251E6  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  000251EA  A4B3              mov     *(AR5+T1), T0
  000251EC  6C02A937          call    sub_2A937  ; XREF OUT: 0x0002A937:sub_2A937
  000251F0  040432            bcc     loc_25225, T0 == #0  ; XREF OUT: 0x00025225:loc_25225
  000251F3  3C2A              mov     #2, AR2
  000251F5  7C000194          sub     #1, T0, AR1
  000251F9  12A894            cmpu    AR2 >= AR1, TC1
  000251FC  047458            bcc     loc_25257, !TC1  ; XREF OUT: 0x00025257:loc_25257
  000251FF  EDB908            mov     dbl(+AR5), AC0
  00025202  EDADBF0040        mov     dbl(*AR5(#40h)), XAR3
  00025207  100538            sfts    AC0, #-8
  0002520A  2309              || mov AC0, AR1
  0002520C  18FF40            and     #0FFh, AC0, T0
  0002520F  4214              sub     #1, T0
  00025211  18FF99            and     #0FFh, AR1, AR1
  00025214  E66B01            mov     #1, *AR3(T0)
  00025217  7C000149          sub     #1, AR1, T0
  0002521B  EDADBF0040        mov     dbl(*AR5(#40h)), XAR3
  00025220  E66B01            mov     #1, *AR3(T0)
  00025223  4A32              b       loc_25257  ; XREF OUT: 0x00025257:loc_25257
loc_25225:
  ; XREF IN: 0x000251F0(Code_Near_Jump)
  00025225  A4BB              mov     -AR5, T0
  00025227  EDADBF0040        mov     dbl(*AR5(#40h)), XAR3
  0002522C  3C10              mov     #1, AC0
  0002522E  E66B01            mov     #1, *AR3(T0)
  00025231  EBB908            mov     AC0, dbl(+AR5)
  00025234  4A21              b       loc_25257  ; XREF OUT: 0x00025257:loc_25257
loc_25236:
  ; XREF IN: 0x000251D0(Code_Near_Jump)
  00025236  EDAD8F0040        mov     dbl(*AR5(#40h)), XAR0
  0002523B  76003858          mov     #38h, T1
  0002523F  3C04              mov     #0, T0
  00025241  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00025245  4A10              b       loc_25257  ; XREF OUT: 0x00025257:loc_25257
loc_25247:
  ; XREF IN: 0x000251C8(Code_Near_Jump)
  00025247  EDAD8F0040        mov     dbl(*AR5(#40h)), XAR0
  0002524C  EDB908            mov     dbl(+AR5), AC0
  0002524F  A4BD              mov     *(AR5+T0B), T0
  00025251  A5B5              mov     *(AR5-T1), T1
  00025253  6C02A01B          call    sub_2A01B  ; XREF OUT: 0x0002A01B:sub_2A01B
loc_25257:
  ; XREF IN: 0x000251D8(Code_Near_Jump), 0x000251FC(Code_Near_Jump), 0x00025223(Code_Near_Jump), 0x00025234(Code_Near_Jump), 0x00025245(Code_Near_Jump)
  00025257  50D4              popboth XAR5
  00025259  4804              ret
