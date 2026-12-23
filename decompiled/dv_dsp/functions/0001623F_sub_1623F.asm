; ============================================================================
; Function: sub_1623F
; Address:  0x0001623F - 0x00016355 (size=278 bytes, chunks=1)
; Callers (1):
;   <- 0x000163F5 (sub_1638A) [Code_Near_Call]
; Callees (11):
;   -> 0x00014615 (sub_14615) [Code_Near_Call]
;   -> 0x0001393B (sub_1393B) [Code_Near_Call]
;   -> 0x00014686 (sub_14686) [Code_Near_Call]
;   -> 0x00014AE7 (sub_14AE7) [Code_Near_Call]
;   -> 0x00015A36 (sub_15A36) [Code_Near_Call]
;   -> 0x0001299A (sub_1299A) [Code_Near_Call]
;   -> 0x0001579F (sub_1579F) [Code_Near_Call]
;   -> 0x00014AD4 (sub_14AD4) [Code_Near_Call]
;   -> 0x0001469B (sub_1469B) [Code_Near_Call]
;   -> 0x00015A00 (sub_15A00) [Code_Near_Call]
;   -> 0x000157BB (sub_157BB) [Code_Near_Call]
; ============================================================================

sub_1623F:
  ; XREF IN: 0x000163F5(Code_Near_Call)
  0001623F  4EFF              aadd    #-1, SP
  00016241  A931004A31        mov     *(#word_9462), AR1  ; XREF OUT: 0x00009462:word_9462
  00016246  6D0900A1          bcc     loc_162EB, AR1 == #0  ; XREF OUT: 0x000162EB:loc_162EB
  0001624A  3C1A              mov     #1, AR2
  0001624C  1290A0            cmp     AR1 == AR2, TC1
  0001624F  21                || nop
  00016250  04643A            bcc     loc_1628D, TC1  ; XREF OUT: 0x0001628D:loc_1628D
  00016253  3C2A              mov     #2, AR2
  00016255  1290A0            cmp     AR1 == AR2, TC1
  00016258  21                || nop
  00016259  6D7400F4          bcc     loc_16351, !TC1  ; XREF OUT: 0x00016351:loc_16351
  0001625D  6C014615          call    sub_14615  ; XREF OUT: 0x00014615:sub_14615
  00016261  6D0400EC          bcc     loc_16351, T0 == #0  ; XREF OUT: 0x00016351:loc_16351
  00016265  E63100004A2C      mov     #0, *(#word_9458)  ; XREF OUT: 0x00009458:word_9458
  0001626B  3C04              mov     #0, T0
  0001626D  6C01393B          call    sub_1393B  ; XREF OUT: 0x0001393B:sub_1393B
  00016271  6C014686          call    sub_14686  ; XREF OUT: 0x00014686:sub_14686
  00016275  6C014AE7          call    sub_14AE7  ; XREF OUT: 0x00014AE7:sub_14AE7
  00016279  A931004A1E        mov     *(#word_943C), AR1  ; XREF OUT: 0x0000943C:word_943C
  0001627E  6209              bcc     loc_16284, AR1 == #0  ; XREF OUT: 0x00016284:loc_16284
  00016280  6C015A36          call    sub_15A36  ; XREF OUT: 0x00015A36:sub_15A36
loc_16284:
  ; XREF IN: 0x0001627E(Code_Near_Jump)
  00016284  E63100004A31      mov     #0, *(#word_9462)  ; XREF OUT: 0x00009462:word_9462
  0001628A  0600C4            b       loc_16351  ; XREF OUT: 0x00016351:loc_16351
loc_1628D:
  ; XREF IN: 0x00016250(Code_Near_Jump)
  0001628D  A931004A2D        mov     *(#word_945A), AR1  ; XREF OUT: 0x0000945A:word_945A
  00016292  6D1900BB          bcc     loc_16351, AR1 != #0  ; XREF OUT: 0x00016351:loc_16351
  00016296  A931004A1E        mov     *(#word_943C), AR1  ; XREF OUT: 0x0000943C:word_943C
  0001629B  AA31004A32        mov     *(#word_9464), AR2  ; XREF OUT: 0x00009464:word_9464
  000162A0  12AC90            cmp     AR2 != AR1, TC1
  000162A3  21                || nop
  000162A4  04641C            bcc     loc_162C3, TC1  ; XREF OUT: 0x000162C3:loc_162C3
  000162A7  6699              bcc     loc_162B6, AR1 != #0  ; XREF OUT: 0x000162B6:loc_162B6
  000162A9  6C01299A          call    sub_1299A  ; XREF OUT: 0x0001299A:sub_1299A
  000162AD  E63102004A31      mov     #2, *(#word_9462)  ; XREF OUT: 0x00009462:word_9462
  000162B3  06009B            b       loc_16351  ; XREF OUT: 0x00016351:loc_16351
loc_162B6:
  ; XREF IN: 0x000162A7(Code_Near_Jump)
  000162B6  6C01579F          call    sub_1579F  ; XREF OUT: 0x0001579F:sub_1579F
  000162BA  E63102004A31      mov     #2, *(#word_9462)  ; XREF OUT: 0x00009462:word_9462
  000162C0  06008E            b       loc_16351  ; XREF OUT: 0x00016351:loc_16351
loc_162C3:
  ; XREF IN: 0x000162A4(Code_Near_Jump)
  000162C3  E63100004A2C      mov     #0, *(#word_9458)  ; XREF OUT: 0x00009458:word_9458
  000162C9  3C04              mov     #0, T0
  000162CB  6C01393B          call    sub_1393B  ; XREF OUT: 0x0001393B:sub_1393B
  000162CF  6C014686          call    sub_14686  ; XREF OUT: 0x00014686:sub_14686
  000162D3  6C014AE7          call    sub_14AE7  ; XREF OUT: 0x00014AE7:sub_14AE7
  000162D7  A931004A1E        mov     *(#word_943C), AR1  ; XREF OUT: 0x0000943C:word_943C
  000162DC  6209              bcc     loc_162E2, AR1 == #0  ; XREF OUT: 0x000162E2:loc_162E2
  000162DE  6C015A36          call    sub_15A36  ; XREF OUT: 0x00015A36:sub_15A36
loc_162E2:
  ; XREF IN: 0x000162DC(Code_Near_Jump)
  000162E2  E63100004A31      mov     #0, *(#word_9462)  ; XREF OUT: 0x00009462:word_9462
  000162E8  060066            b       loc_16351  ; XREF OUT: 0x00016351:loc_16351
loc_162EB:
  ; XREF IN: 0x00016246(Code_Near_Jump)
  000162EB  A931004A1E        mov     *(#word_943C), AR1  ; XREF OUT: 0x0000943C:word_943C
  000162F0  04192C            bcc     loc_1631F, AR1 != #0  ; XREF OUT: 0x0001631F:loc_1631F
  000162F3  AA31004A2D        mov     *(#word_945A), AR2  ; XREF OUT: 0x0000945A:word_945A
  000162F8  040A56            bcc     loc_16351, AR2 == #0  ; XREF OUT: 0x00016351:loc_16351
  000162FB  C931004A32        mov     AR1, *(#word_9464)  ; XREF OUT: 0x00009464:word_9464
  00016300  6C014AD4          call    sub_14AD4  ; XREF OUT: 0x00014AD4:sub_14AD4
  00016304  E63101004A2C      mov     #1, *(#word_9458)  ; XREF OUT: 0x00009458:word_9458
  0001630A  6C01469B          call    sub_1469B  ; XREF OUT: 0x0001469B:sub_1469B
  0001630E  A431004A2C        mov     *(#word_9458), T0  ; XREF OUT: 0x00009458:word_9458
  00016313  6C01393B          call    sub_1393B  ; XREF OUT: 0x0001393B:sub_1393B
  00016317  E63101004A31      mov     #1, *(#word_9462)  ; XREF OUT: 0x00009462:word_9462
  0001631D  4A32              b       loc_16351  ; XREF OUT: 0x00016351:loc_16351
loc_1631F:
  ; XREF IN: 0x000162F0(Code_Near_Jump)
  0001631F  AA31004A2D        mov     *(#word_945A), AR2  ; XREF OUT: 0x0000945A:word_945A
  00016324  040A2A            bcc     loc_16351, AR2 == #0  ; XREF OUT: 0x00016351:loc_16351
  00016327  C931004A32        mov     AR1, *(#word_9464)  ; XREF OUT: 0x00009464:word_9464
  0001632C  6C014AD4          call    sub_14AD4  ; XREF OUT: 0x00014AD4:sub_14AD4
  00016330  6C015A00          call    sub_15A00  ; XREF OUT: 0x00015A00:sub_15A00
  00016334  E63101004A2C      mov     #1, *(#word_9458)  ; XREF OUT: 0x00009458:word_9458
  0001633A  6C01469B          call    sub_1469B  ; XREF OUT: 0x0001469B:sub_1469B
  0001633E  6C0157BB          call    sub_157BB  ; XREF OUT: 0x000157BB:sub_157BB
  00016342  A431004A2C        mov     *(#word_9458), T0  ; XREF OUT: 0x00009458:word_9458
  00016347  6C01393B          call    sub_1393B  ; XREF OUT: 0x0001393B:sub_1393B
  0001634B  E63101004A31      mov     #1, *(#word_9462)  ; XREF OUT: 0x00009462:word_9462
loc_16351:
  ; XREF IN: 0x00016259(Code_Near_Jump), 0x00016261(Code_Near_Jump), 0x0001628A(Code_Near_Jump), 0x00016292(Code_Near_Jump), 0x000162B3(Code_Near_Jump), 0x000162C0(Code_Near_Jump), 0x000162E8(Code_Near_Jump), 0x000162F8(Code_Near_Jump), ... (+2)
  00016351  4E01              aadd    #1, SP
  00016353  4804              ret
