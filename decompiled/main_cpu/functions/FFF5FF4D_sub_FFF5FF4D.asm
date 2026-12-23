; ============================================================================
; Function: sub_FFF5FF4D
; Address:  0xFFF5FF4D - 0xFFF5FFF0 (size=163 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF60493 (sub_FFF60456) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF7A5BE (sub_FFF7A5BE) [Code_Near_Call]
;   -> 0xFFF1AF4C (sub_FFF1AF4C) [Code_Near_Call]
; ============================================================================

sub_FFF5FF4D:
  ; XREF IN: 0xFFF60493(Code_Near_Call)
  FFF5FF4D  6E68              pushm   r6-r8
  FFF5FF4F  EF27              mov.l   r2, r7
  FFF5FF51  EF16              mov.l   r1, r6
  FFF5FF53  389000            bra.w   loc_FFF5FFE3  ; XREF OUT: 0xFFF5FFE3:loc_FFF5FFE3
loc_FFF5FF56:
  ; XREF IN: 0xFFF5FFE7(Code_Near_Jump)
  FFF5FF56  EF71              mov.l   r7, r1
  FFF5FF58  0566A601          bsr.a   sub_FFF7A5BE  ; XREF OUT: 0xFFF7A5BE:sub_FFF7A5BE
  FFF5FF5C  EF18              mov.l   r1, r8
  FFF5FF5E  5871              movu.b  [r7], r1
  FFF5FF60  6118              cmp     #1, r8
  FFF5FF62  19                bne.s   loc_FFF5FF6B  ; XREF OUT: 0xFFF5FF6B:loc_FFF5FF6B
  FFF5FF63  05E9AFFB          bsr.a   sub_FFF1AF4C  ; XREF OUT: 0xFFF1AF4C:sub_FFF1AF4C
  FFF5FF67  C361              mov.b   r1, [r6]
  FFF5FF69  2E74              bra.b   loc_FFF5FFDD  ; XREF OUT: 0xFFF5FFDD:loc_FFF5FFDD
loc_FFF5FF6B:
  ; XREF IN: 0xFFF5FF62(Code_Near_Jump)
  FFF5FF6B  6128              cmp     #2, r8
  FFF5FF6D  216C              bne.b   loc_FFF5FFD9  ; XREF OUT: 0xFFF5FFD9:loc_FFF5FFD9
  FFF5FF6F  755182            cmp     #-7Eh, r1
  FFF5FF72  214A              bne.b   loc_FFF5FFBC  ; XREF OUT: 0xFFF5FFBC:loc_FFF5FFBC
  FFF5FF74  B07C              movu.b  1[r7], r4
  FFF5FF76  75544F            cmp     #4Fh, r4 ; 'O'
  FFF5FF79  2907              blt.b   loc_FFF5FF80  ; XREF OUT: 0xFFF5FF80:loc_FFF5FF80
  FFF5FF7B  755458            cmp     #58h, r4 ; 'X'
  FFF5FF7E  2B0C              ble.b   loc_FFF5FF8A  ; XREF OUT: 0xFFF5FF8A:loc_FFF5FF8A
loc_FFF5FF80:
  ; XREF IN: 0xFFF5FF79(Code_Near_Jump)
  FFF5FF80  755460            cmp     #60h, r4 ; '`'
  FFF5FF83  290C              blt.b   loc_FFF5FF8F  ; XREF OUT: 0xFFF5FF8F:loc_FFF5FF8F
  FFF5FF85  755479            cmp     #79h, r4 ; 'y'
  FFF5FF88  2A07              bgt.b   loc_FFF5FF8F  ; XREF OUT: 0xFFF5FF8F:loc_FFF5FF8F
loc_FFF5FF8A:
  ; XREF IN: 0xFFF5FF7E(Code_Near_Jump)
  FFF5FF8A  7145E1            add     #-1Fh, r4, r5
  FFF5FF8D  2E0F              bra.b   loc_FFF5FF9C  ; XREF OUT: 0xFFF5FF9C:loc_FFF5FF9C
loc_FFF5FF8F:
  ; XREF IN: 0xFFF5FF83(Code_Near_Jump), 0xFFF5FF88(Code_Near_Jump)
  FFF5FF8F  755481            cmp     #-7Fh, r4
  FFF5FF92  290E              blt.b   loc_FFF5FFA0  ; XREF OUT: 0xFFF5FFA0:loc_FFF5FFA0
  FFF5FF94  75549A            cmp     #-66h, r4
  FFF5FF97  2A09              bgt.b   loc_FFF5FFA0  ; XREF OUT: 0xFFF5FFA0:loc_FFF5FFA0
  FFF5FF99  7145C0            add     #-40h, r4, r5
loc_FFF5FF9C:
  ; XREF IN: 0xFFF5FF8D(Code_Near_Jump)
  FFF5FF9C  C365              mov.b   r5, [r6]
  FFF5FF9E  2E3F              bra.b   loc_FFF5FFDD  ; XREF OUT: 0xFFF5FFDD:loc_FFF5FFDD
loc_FFF5FFA0:
  ; XREF IN: 0xFFF5FF92(Code_Near_Jump), 0xFFF5FF97(Code_Near_Jump)
  FFF5FFA0  6623              mov.l   #2, r3
  FFF5FFA2  4776              cmp     r7, r6
  FFF5FFA4  2A0A              bgt.b   loc_FFF5FFAE  ; XREF OUT: 0xFFF5FFAE:loc_FFF5FFAE
  FFF5FFA6  EF61              mov.l   r6, r1
  FFF5FFA8  EF72              mov.l   r7, r2
  FFF5FFAA  7F8F              smovf
  FFF5FFAC  2E2A              bra.b   loc_FFF5FFD6  ; XREF OUT: 0xFFF5FFD6:loc_FFF5FFD6
loc_FFF5FFAE:
  ; XREF IN: 0xFFF5FFA4(Code_Near_Jump)
  FFF5FFAE  FF2163            add     r6, r3, r1
  FFF5FFB1  FF2273            add     r7, r3, r2
  FFF5FFB4  6011              sub     #1, r1
  FFF5FFB6  6012              sub     #1, r2
  FFF5FFB8  7F8B              smovb
  FFF5FFBA  2E1C              bra.b   loc_FFF5FFD6  ; XREF OUT: 0xFFF5FFD6:loc_FFF5FFD6
loc_FFF5FFBC:
  ; XREF IN: 0xFFF5FF72(Code_Near_Jump)
  FFF5FFBC  6623              mov.l   #2, r3
  FFF5FFBE  4776              cmp     r7, r6
  FFF5FFC0  2A0A              bgt.b   loc_FFF5FFCA  ; XREF OUT: 0xFFF5FFCA:loc_FFF5FFCA
  FFF5FFC2  EF61              mov.l   r6, r1
  FFF5FFC4  EF72              mov.l   r7, r2
  FFF5FFC6  7F8F              smovf
  FFF5FFC8  2E0E              bra.b   loc_FFF5FFD6  ; XREF OUT: 0xFFF5FFD6:loc_FFF5FFD6
loc_FFF5FFCA:
  ; XREF IN: 0xFFF5FFC0(Code_Near_Jump)
  FFF5FFCA  FF2163            add     r6, r3, r1
  FFF5FFCD  FF2273            add     r7, r3, r2
  FFF5FFD0  6011              sub     #1, r1
  FFF5FFD2  6012              sub     #1, r2
  FFF5FFD4  7F8B              smovb
loc_FFF5FFD6:
  ; XREF IN: 0xFFF5FFAC(Code_Near_Jump), 0xFFF5FFBA(Code_Near_Jump), 0xFFF5FFC8(Code_Near_Jump)
  FFF5FFD6  6625              mov.l   #2, r5
  FFF5FFD8  0F                bra.s   loc_FFF5FFDF  ; XREF OUT: 0xFFF5FFDF:loc_FFF5FFDF
loc_FFF5FFD9:
  ; XREF IN: 0xFFF5FF6D(Code_Near_Jump)
  FFF5FFD9  C361              mov.b   r1, [r6]
  FFF5FFDB  6618              mov.l   #1, r8
loc_FFF5FFDD:
  ; XREF IN: 0xFFF5FF69(Code_Near_Jump), 0xFFF5FF9E(Code_Near_Jump)
  FFF5FFDD  6615              mov.l   #1, r5
loc_FFF5FFDF:
  ; XREF IN: 0xFFF5FFD8(Code_Near_Jump)
  FFF5FFDF  4B56              add     r5, r6
  FFF5FFE1  4B87              add     r8, r7
loc_FFF5FFE3:
  ; XREF IN: 0xFFF5FF53(Code_Near_Jump)
  FFF5FFE3  5875              movu.b  [r7], r5
  FFF5FFE5  6105              cmp     #0, r5
  FFF5FFE7  3B6FFF            bne.w   loc_FFF5FF56  ; XREF OUT: 0xFFF5FF56:loc_FFF5FF56
  FFF5FFEA  F86400            mov.b   #0, [r6]
  FFF5FFED  3F6803            rtsd    #0Ch, r6-r8
