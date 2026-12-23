; ============================================================================
; Function: sub_2B133
; Address:  0x0002B133 - 0x0002B1B9 (size=134 bytes, chunks=1)
; Callers (1):
;   <- 0x0002B1C3 (sub_2B1B9) [Code_Near_Call]
; Callees (5):
;   -> 0x0002A7B2 (sub_2A7B2) [Code_Near_Call]
;   -> 0x0002B538 (sub_2B538) [Code_Near_Call]
;   -> 0x0002A796 (sub_2A796) [Code_Near_Call]
;   -> 0x0002B566 (sub_2B566) [Code_Near_Call]
;   -> 0x0002B5D4 (sub_2B5D4) [Code_Near_Call]
; ============================================================================

sub_2B133:
  ; XREF IN: 0x0002B1C3(Code_Near_Call)
  0002B133  3876              psh     T3, T2
  0002B135  50D5              pshboth XAR5
  0002B137  50E5              pshboth XAR6
  0002B139  50F5              pshboth XAR7
  0002B13B  EC01DE            amar    *AR0, XAR5
  0002B13E  3D07              || mov #0, T3
  0002B140  EC21FE            amar    *AR1, XAR7
  0002B143  3D06              || mov #0, T2
  0002B145  ECE1EE            amar    *AR7, XAR6
loc_2B148:
  ; XREF IN: 0x0002B17B(Code_Near_Jump)
  0002B148  ECC18E            amar    *AR6, XAR0
  0002B14B  3DC4              || mov #0Ch, T0
  0002B14D  6C02A7B2          call    sub_2A7B2  ; XREF OUT: 0x0002A7B2:sub_2A7B2
  0002B151  2247              mov     T0, T3
  0002B153  9E86              xccpart T2 == #0
  0002B155  3CC9              mov     #0Ch, AR1
  0002B157  3CC5              mov     #0Ch, T1
  0002B159  EC318E00CB73      amar    *(#word_196E6), XAR0  ; XREF OUT: 0x000196E6:word_196E6
  0002B15F  6C02B538          call    sub_2B538  ; XREF OUT: 0x0002B538:sub_2B538
  0002B163  76001848          mov     #18h, T0
  0002B167  ECA18E            amar    *AR5, XAR0
  0002B16A  6C02A796          call    sub_2A796  ; XREF OUT: 0x0002A796:sub_2A796
  0002B16E  3C29              mov     #2, AR1
  0002B170  4016              add     #1, T2
  0002B172  140CE4            aadd    #0Ch, AR6
  0002B175  136490            || cmp T2 < AR1, TC1
  0002B178  EC01DE            amar    *AR0, XAR5
  0002B17B  0464CA            bcc     loc_2B148, TC1  ; XREF OUT: 0x0002B148:loc_2B148
  0002B17E  141886            asub    #18h, AR0
  0002B181  3D19              || mov #1, AR1
  0002B183  76001848          mov     #18h, T0
  0002B187  2375              || mov T3, T1
  0002B189  6C02B566          call    sub_2B566  ; XREF OUT: 0x0002B566:sub_2B566
  0002B18D  90F1              mov     XAR7, AC1
  0002B18F  90E0              mov     XAR6, AC0
  0002B191  2610              sub     AC1, AC0
  0002B193  760030A8          mov     #30h, AR2
  0002B197  2309              || mov AC0, AR1
  0002B199  1298A0            cmp     AR1 >= AR2, TC1
  0002B19C  046410            bcc     loc_2B1AF, TC1  ; XREF OUT: 0x0002B1AF:loc_2B1AF
  0002B19F  76003048          mov     #30h, T0
  0002B1A3  2694              sub     AR1, T0
  0002B1A5  ECA18E            amar    *AR5, XAR0
  0002B1A8  ECC19E            amar    *AR6, XAR1
  0002B1AB  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
loc_2B1AF:
  ; XREF IN: 0x0002B19C(Code_Near_Jump)
  0002B1AF  50F4              popboth XAR7
  0002B1B1  50E4              popboth XAR6
  0002B1B3  50D4              popboth XAR5
  0002B1B5  3A76              pop     T3, T2
  0002B1B7  4804              ret
