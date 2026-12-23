; ============================================================================
; Function: sub_FFF0CA6C
; Address:  0xFFF0CA6C - 0xFFF0CAC9 (size=93 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0C93A (sub_FFF0C94B) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF0C186 (sub_FFF0C186) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
;   -> 0xFFF0C2E0 (sub_FFF0C2E0) [Code_Near_Jump]
; ============================================================================

sub_FFF0CA6C:
  ; XREF IN: 0xFFF0C93A(Code_Near_Call)
  FFF0CA6C  FB4274030000      mov.l   #byte_374, r4  ; XREF OUT: 0x00000374:byte_374
  FFF0CA72  F54711            btst    #7, 11h[r4].b
  FFF0CA75  FCDB52            scgeu.l r5
  FFF0CA78  2111              bne.b   loc_FFF0CA89  ; XREF OUT: 0xFFF0CA89:loc_FFF0CA89
  FFF0CA7A  F54611            btst    #6, 11h[r4].b
  FFF0CA7D  FCDB52            scgeu.l r5
  FFF0CA80  19                bne.s   loc_FFF0CA89  ; XREF OUT: 0xFFF0CA89:loc_FFF0CA89
  FFF0CA81  F54511            btst    #5, 11h[r4].b
  FFF0CA84  FCDB52            scgeu.l r5
  FFF0CA87  2041              beq.b   loc_FFF0CAC8  ; XREF OUT: 0xFFF0CAC8:loc_FFF0CAC8
loc_FFF0CA89:
  ; XREF IN: 0xFFF0CA78(Code_Near_Jump), 0xFFF0CA80(Code_Near_Jump)
  FFF0CA89  F14F11            bclr    #7, 11h[r4].b
  FFF0CA8C  F14E11            bclr    #6, 11h[r4].b
  FFF0CA8F  FB3274030000      mov.l   #byte_374, r3  ; XREF OUT: 0x00000374:byte_374
  FFF0CA95  5835              movu.b  [r3], r5
  FFF0CA97  F14D11            bclr    #5, 11h[r4].b
  FFF0CA9A  6125              cmp     #2, r5
  FFF0CA9C  2121              bne.b   loc_FFF0CABD  ; XREF OUT: 0xFFF0CABD:loc_FFF0CABD
  FFF0CA9E  6651              mov.l   #5, r1
  FFF0CAA0  F14712            bset    #7, 12h[r4].b
  FFF0CAA3  39E3F6            bsr.w   sub_FFF0C186  ; XREF OUT: 0xFFF0C186:sub_FFF0C186
  FFF0CAA6  754114            mov.l   #14h, r1
  FFF0CAA9  052791FF          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF0CAAD  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0CAB3  FB3274030000      mov.l   #byte_374, r3  ; XREF OUT: 0x00000374:byte_374
  FFF0CAB9  F054              bset    #4, [r5].b
  FFF0CABB  5835              movu.b  [r3], r5
loc_FFF0CABD:
  ; XREF IN: 0xFFF0CA9C(Code_Near_Jump)
  FFF0CABD  6105              cmp     #0, r5
  FFF0CABF  11                beq.s   loc_FFF0CAC8  ; XREF OUT: 0xFFF0CAC8:loc_FFF0CAC8
  FFF0CAC0  6135              cmp     #3, r5
  FFF0CAC2  16                beq.s   loc_FFF0CAC8  ; XREF OUT: 0xFFF0CAC8:loc_FFF0CAC8
  FFF0CAC3  6631              mov.l   #3, r1
  FFF0CAC5  381BF8            bra.w   sub_FFF0C2E0  ; XREF OUT: 0xFFF0C2E0:sub_FFF0C2E0
loc_FFF0CAC8:
  ; XREF IN: 0xFFF0CA87(Code_Near_Jump), 0xFFF0CABF(Code_Near_Jump), 0xFFF0CAC2(Code_Near_Jump)
  FFF0CAC8  02                rts
