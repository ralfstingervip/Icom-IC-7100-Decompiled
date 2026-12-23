; ============================================================================
; Function: sub_FFF6A105
; Address:  0xFFF6A105 - 0xFFF6A226 (size=289 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6A884 (sub_FFF6A2BA) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF6B387 (sub_FFF6B387) [Code_Near_Call]
;   -> 0xFFF0E445 (sub_FFF0E445) [Code_Near_Call]
;   -> 0xFFF10EC0 (sub_FFF10EC0) [Code_Near_Call]
;   -> 0xFFF3C31E (sub_FFF3C31E) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
;   -> 0xFFF6593C (sub_FFF6593C) [Code_Near_Jump]
; ============================================================================

sub_FFF6A105:
  ; XREF IN: 0xFFF6A884(Code_Near_Call)
  FFF6A105  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6A10B  5845              movu.b  [r4], r5
  FFF6A10D  6105              cmp     #0, r5
  FFF6A10F  3BBC00            bne.w   loc_FFF6A1CB  ; XREF OUT: 0xFFF6A1CB:loc_FFF6A1CB
  FFF6A112  397512            bsr.w   sub_FFF6B387  ; XREF OUT: 0xFFF6B387:sub_FFF6B387
  FFF6A115  6101              cmp     #0, r1
  FFF6A117  3BB400            bne.w   loc_FFF6A1CB  ; XREF OUT: 0xFFF6A1CB:loc_FFF6A1CB
  FFF6A11A  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF6A120  B94D              movu.w  0Ah[r4], r5
  FFF6A122  755573            cmp     #73h, r5 ; 's'
  FFF6A125  2019              beq.b   loc_FFF6A13E  ; XREF OUT: 0xFFF6A13E:loc_FFF6A13E
  FFF6A127  755572            cmp     #72h, r5 ; 'r'
  FFF6A12A  2014              beq.b   loc_FFF6A13E  ; XREF OUT: 0xFFF6A13E:loc_FFF6A13E
  FFF6A12C  755574            cmp     #74h, r5 ; 't'
  FFF6A12F  200F              beq.b   loc_FFF6A13E  ; XREF OUT: 0xFFF6A13E:loc_FFF6A13E
  FFF6A131  755575            cmp     #75h, r5 ; 'u'
  FFF6A134  12                beq.s   loc_FFF6A13E  ; XREF OUT: 0xFFF6A13E:loc_FFF6A13E
  FFF6A135  755576            cmp     #76h, r5 ; 'v'
  FFF6A138  16                beq.s   loc_FFF6A13E  ; XREF OUT: 0xFFF6A13E:loc_FFF6A13E
  FFF6A139  7555D0            cmp     #-30h, r5
  FFF6A13C  210D              bne.b   loc_FFF6A149  ; XREF OUT: 0xFFF6A149:loc_FFF6A149
loc_FFF6A13E:
  ; XREF IN: 0xFFF6A125(Code_Near_Jump), 0xFFF6A12A(Code_Near_Jump), 0xFFF6A12F(Code_Near_Jump), 0xFFF6A134(Code_Near_Jump), 0xFFF6A138(Code_Near_Jump)
  FFF6A13E  050743FA          bsr.a   sub_FFF0E445  ; XREF OUT: 0xFFF0E445:sub_FFF0E445
  FFF6A142  6111              cmp     #1, r1
  FFF6A144  211B              bne.b   loc_FFF6A15F  ; XREF OUT: 0xFFF6A15F:loc_FFF6A15F
  FFF6A146  388500            bra.w   loc_FFF6A1CB  ; XREF OUT: 0xFFF6A1CB:loc_FFF6A1CB
loc_FFF6A149:
  ; XREF IN: 0xFFF6A13C(Code_Near_Jump)
  FFF6A149  755571            cmp     #71h, r5 ; 'q'
  FFF6A14C  2124              bne.b   loc_FFF6A170  ; XREF OUT: 0xFFF6A170:loc_FFF6A170
  FFF6A14E  05726DFA          bsr.a   sub_FFF10EC0  ; XREF OUT: 0xFFF10EC0:sub_FFF10EC0
  FFF6A152  75512B            cmp     #2Bh, r1 ; '+'
  FFF6A155  12                beq.s   loc_FFF6A15F  ; XREF OUT: 0xFFF6A15F:loc_FFF6A15F
  FFF6A156  755156            cmp     #56h, r1 ; 'V'
  FFF6A159  16                beq.s   loc_FFF6A15F  ; XREF OUT: 0xFFF6A15F:loc_FFF6A15F
  FFF6A15A  75512C            cmp     #2Ch, r1 ; ','
  FFF6A15D  216E              bne.b   loc_FFF6A1CB  ; XREF OUT: 0xFFF6A1CB:loc_FFF6A1CB
loc_FFF6A15F:
  ; XREF IN: 0xFFF6A144(Code_Near_Jump), 0xFFF6A155(Code_Near_Jump), 0xFFF6A159(Code_Near_Jump)
  FFF6A15F  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF6A165  F257D802          bset    #7, 2D8h[r5].b
  FFF6A169  FA556D0171        mov.w   #71h, 2DAh[r5] ; 'q'
  FFF6A16E  2E5D              bra.b   loc_FFF6A1CB  ; XREF OUT: 0xFFF6A1CB:loc_FFF6A1CB
loc_FFF6A170:
  ; XREF IN: 0xFFF6A14C(Code_Near_Jump)
  FFF6A170  61E5              cmp     #0Eh, r5
  FFF6A172  2013              beq.b   loc_FFF6A185  ; XREF OUT: 0xFFF6A185:loc_FFF6A185
  FFF6A174  61F5              cmp     #0Fh, r5
  FFF6A176  200F              beq.b   loc_FFF6A185  ; XREF OUT: 0xFFF6A185:loc_FFF6A185
  FFF6A178  755538            cmp     #38h, r5 ; '8'
  FFF6A17B  12                beq.s   loc_FFF6A185  ; XREF OUT: 0xFFF6A185:loc_FFF6A185
  FFF6A17C  755537            cmp     #37h, r5 ; '7'
  FFF6A17F  16                beq.s   loc_FFF6A185  ; XREF OUT: 0xFFF6A185:loc_FFF6A185
  FFF6A180  755539            cmp     #39h, r5 ; '9'
  FFF6A183  2113              bne.b   loc_FFF6A196  ; XREF OUT: 0xFFF6A196:loc_FFF6A196
loc_FFF6A185:
  ; XREF IN: 0xFFF6A172(Code_Near_Jump), 0xFFF6A176(Code_Near_Jump), 0xFFF6A17B(Code_Near_Jump), 0xFFF6A17F(Code_Near_Jump)
  FFF6A185  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF6A18B  F257D802          bset    #7, 2D8h[r5].b
  FFF6A18F  FA556D010D        mov.w   #0Dh, 2DAh[r5]
  FFF6A194  2E37              bra.b   loc_FFF6A1CB  ; XREF OUT: 0xFFF6A1CB:loc_FFF6A1CB
loc_FFF6A196:
  ; XREF IN: 0xFFF6A183(Code_Near_Jump)
  FFF6A196  755534            cmp     #34h, r5 ; '4'
  FFF6A199  2012              beq.b   loc_FFF6A1AB  ; XREF OUT: 0xFFF6A1AB:loc_FFF6A1AB
  FFF6A19B  755535            cmp     #35h, r5 ; '5'
  FFF6A19E  200D              beq.b   loc_FFF6A1AB  ; XREF OUT: 0xFFF6A1AB:loc_FFF6A1AB
  FFF6A1A0  755536            cmp     #36h, r5 ; '6'
  FFF6A1A3  10                beq.s   loc_FFF6A1AB  ; XREF OUT: 0xFFF6A1AB:loc_FFF6A1AB
  FFF6A1A4  75553C            cmp     #3Ch, r5 ; '<'
  FFF6A1A7  2015              beq.b   loc_FFF6A1BC  ; XREF OUT: 0xFFF6A1BC:loc_FFF6A1BC
  FFF6A1A9  2E22              bra.b   loc_FFF6A1CB  ; XREF OUT: 0xFFF6A1CB:loc_FFF6A1CB
loc_FFF6A1AB:
  ; XREF IN: 0xFFF6A199(Code_Near_Jump), 0xFFF6A19E(Code_Near_Jump), 0xFFF6A1A3(Code_Near_Jump)
  FFF6A1AB  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF6A1B1  F257D802          bset    #7, 2D8h[r5].b
  FFF6A1B5  FA556D0133        mov.w   #33h, 2DAh[r5] ; '3'
  FFF6A1BA  2E11              bra.b   loc_FFF6A1CB  ; XREF OUT: 0xFFF6A1CB:loc_FFF6A1CB
loc_FFF6A1BC:
  ; XREF IN: 0xFFF6A1A7(Code_Near_Jump)
  FFF6A1BC  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF6A1C2  F257D802          bset    #7, 2D8h[r5].b
  FFF6A1C6  FA556D0132        mov.w   #32h, 2DAh[r5] ; '2'
loc_FFF6A1CB:
  ; XREF IN: 0xFFF6A10F(Code_Near_Jump), 0xFFF6A117(Code_Near_Jump), 0xFFF6A146(Code_Near_Jump), 0xFFF6A15D(Code_Near_Jump), 0xFFF6A16E(Code_Near_Jump), 0xFFF6A194(Code_Near_Jump), 0xFFF6A1A9(Code_Near_Jump), 0xFFF6A1BA(Code_Near_Jump)
  FFF6A1CB  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF6A1D1  F657D802          btst    #7, 2D8h[r5].b
  FFF6A1D5  2050              beq.b   loc_FFF6A225  ; XREF OUT: 0xFFF6A225:loc_FFF6A225
  FFF6A1D7  F25FD802          bclr    #7, 2D8h[r5].b
  FFF6A1DB  054321FD          bsr.a   sub_FFF3C31E  ; XREF OUT: 0xFFF3C31E:sub_FFF3C31E
  FFF6A1DF  FB3284220000      mov.l   #byte_2284, r3  ; XREF OUT: 0x00002284:byte_2284
  FFF6A1E5  5E356D01          movu.w  2DAh[r3], r5
  FFF6A1E9  755571            cmp     #71h, r5 ; 'q'
  FFF6A1EC  2012              beq.b   loc_FFF6A1FE  ; XREF OUT: 0xFFF6A1FE:loc_FFF6A1FE
  FFF6A1EE  755533            cmp     #33h, r5 ; '3'
  FFF6A1F1  2019              beq.b   loc_FFF6A20A  ; XREF OUT: 0xFFF6A20A:loc_FFF6A20A
  FFF6A1F3  61D5              cmp     #0Dh, r5
  FFF6A1F5  2020              beq.b   loc_FFF6A215  ; XREF OUT: 0xFFF6A215:loc_FFF6A215
  FFF6A1F7  755532            cmp     #32h, r5 ; '2'
  FFF6A1FA  201E              beq.b   loc_FFF6A218  ; XREF OUT: 0xFFF6A218:loc_FFF6A218
  FFF6A1FC  2E23              bra.b   loc_FFF6A21F  ; XREF OUT: 0xFFF6A21F:loc_FFF6A21F
loc_FFF6A1FE:
  ; XREF IN: 0xFFF6A1EC(Code_Near_Jump)
  FFF6A1FE  754125            mov.l   #25h, r1 ; '%'
  FFF6A201  05EC1EFD          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF6A205  754171            mov.l   #71h, r1 ; 'q'
  FFF6A208  2E13              bra.b   loc_FFF6A21B  ; XREF OUT: 0xFFF6A21B:loc_FFF6A21B
loc_FFF6A20A:
  ; XREF IN: 0xFFF6A1F1(Code_Near_Jump)
  FFF6A20A  754125            mov.l   #25h, r1 ; '%'
  FFF6A20D  05E01EFD          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF6A211  754133            mov.l   #33h, r1 ; '3'
  FFF6A214  0F                bra.s   loc_FFF6A21B  ; XREF OUT: 0xFFF6A21B:loc_FFF6A21B
loc_FFF6A215:
  ; XREF IN: 0xFFF6A1F5(Code_Near_Jump)
  FFF6A215  66D1              mov.l   #0Dh, r1
  FFF6A217  0C                bra.s   loc_FFF6A21B  ; XREF OUT: 0xFFF6A21B:loc_FFF6A21B
loc_FFF6A218:
  ; XREF IN: 0xFFF6A1FA(Code_Near_Jump)
  FFF6A218  754132            mov.l   #32h, r1 ; '2'
loc_FFF6A21B:
  ; XREF IN: 0xFFF6A208(Code_Near_Jump), 0xFFF6A214(Code_Near_Jump), 0xFFF6A217(Code_Near_Jump)
  FFF6A21B  05D21EFD          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF6A21F:
  ; XREF IN: 0xFFF6A1FC(Code_Near_Jump)
  FFF6A21F  6601              mov.l   #0, r1
  FFF6A221  041BB7FF          bra.a   sub_FFF6593C  ; XREF OUT: 0xFFF6593C:sub_FFF6593C
loc_FFF6A225:
  ; XREF IN: 0xFFF6A1D5(Code_Near_Jump)
  FFF6A225  02                rts
