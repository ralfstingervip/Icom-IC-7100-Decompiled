; ============================================================================
; Function: sub_56B6
; Address:  0x000056B6 - 0x00005738 (size=130 bytes, chunks=1)
; Callers (1):
;   <- 0x00004B1C (sub_4272) [Code_Near_Call]
; ============================================================================

sub_56B6:
  ; XREF IN: 0x00004B1C(Code_Near_Call)
  000056B6  6A10E1D77350      btst    #5, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  000056BC  58700076          beq     locret_5736:16  ; XREF OUT: 0x00005736:locret_5736
  000056C0  6A18E1D77250      bclr    #5, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  000056C6  6A00E1D8          mov.b   @0xFFFFE1D8:16, r0h  ; XREF OUT: 0xFFFFE1D8
  000056CA  E040              and.b   #0x40, r0h
  000056CC  460C              bne     loc_56DA:8  ; XREF OUT: 0x000056DA:loc_56DA
  000056CE  6A08E14E          mov.b   @0xFFFFE14E:16, r0l  ; XREF OUT: 0xFFFFE14E
  000056D2  6A09E13E          mov.b   @0xFFFFE13E:16, r1l  ; XREF OUT: 0xFFFFE13E
  000056D6  1C89              cmp.b   r0l, r1l
  000056D8  4714              beq     loc_56EE:8  ; XREF OUT: 0x000056EE:loc_56EE
loc_56DA:
  ; XREF IN: 0x000056CC(Code_Near_Jump)
  000056DA  6A09E14E          mov.b   @0xFFFFE14E:16, r1l  ; XREF OUT: 0xFFFFE14E
  000056DE  6A89E13E          mov.b   r1l, @0xFFFFE13E:16  ; XREF OUT: 0xFFFFE13E
  000056E2  7709              bld     #0, r1l
  000056E4  7FEA6700          bst     #0, @0xFFFFFFEA:8  ; XREF OUT: 0xFFFFFFEA
  000056E8  6A00E1D8          mov.b   @0xFFFFE1D8:16, r0h  ; XREF OUT: 0xFFFFE1D8
  000056EC  E040              and.b   #0x40, r0h
loc_56EE:
  ; XREF IN: 0x000056D8(Code_Near_Jump)
  000056EE  0C00              mov.b   r0h, r0h
  000056F0  460C              bne     loc_56FE:8  ; XREF OUT: 0x000056FE:loc_56FE
  000056F2  6A08E14F          mov.b   @0xFFFFE14F:16, r0l  ; XREF OUT: 0xFFFFE14F
  000056F6  6A09E13F          mov.b   @0xFFFFE13F:16, r1l  ; XREF OUT: 0xFFFFE13F
  000056FA  1C89              cmp.b   r0l, r1l
  000056FC  4714              beq     loc_5712:8  ; XREF OUT: 0x00005712:loc_5712
loc_56FE:
  ; XREF IN: 0x000056F0(Code_Near_Jump)
  000056FE  6A08E14F          mov.b   @0xFFFFE14F:16, r0l  ; XREF OUT: 0xFFFFE14F
  00005702  6A88E13F          mov.b   r0l, @0xFFFFE13F:16  ; XREF OUT: 0xFFFFE13F
  00005706  6AA800FF05D4      mov.b   r0l, @byte_FF05D4:32  ; XREF OUT: 0x00FF05D4:byte_FF05D4
  0000570C  6A00E1D8          mov.b   @0xFFFFE1D8:16, r0h  ; XREF OUT: 0xFFFFE1D8
  00005710  E040              and.b   #0x40, r0h
loc_5712:
  ; XREF IN: 0x000056FC(Code_Near_Jump)
  00005712  0C00              mov.b   r0h, r0h
  00005714  460C              bne     loc_5722:8  ; XREF OUT: 0x00005722:loc_5722
  00005716  6A08E150          mov.b   @0xFFFFE150:16, r0l  ; XREF OUT: 0xFFFFE150
  0000571A  6A09E140          mov.b   @0xFFFFE140:16, r1l  ; XREF OUT: 0xFFFFE140
  0000571E  1C89              cmp.b   r0l, r1l
  00005720  470E              beq     loc_5730:8  ; XREF OUT: 0x00005730:loc_5730
loc_5722:
  ; XREF IN: 0x00005714(Code_Near_Jump)
  00005722  6A08E150          mov.b   @0xFFFFE150:16, r0l  ; XREF OUT: 0xFFFFE150
  00005726  6A88E140          mov.b   r0l, @0xFFFFE140:16  ; XREF OUT: 0xFFFFE140
  0000572A  6AA800FF05D5      mov.b   r0l, @byte_FF05D5:32  ; XREF OUT: 0x00FF05D5:byte_FF05D5
loc_5730:
  ; XREF IN: 0x00005720(Code_Near_Jump)
  00005730  6A18E1D87260      bclr    #6, @0xFFFFE1D8:16  ; XREF OUT: 0xFFFFE1D8
locret_5736:
  ; XREF IN: 0x000056BC(Code_Near_Jump)
  00005736  5470              rts
