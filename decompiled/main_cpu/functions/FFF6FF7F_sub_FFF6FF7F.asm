; ============================================================================
; Function: sub_FFF6FF7F
; Address:  0xFFF6FF7F - 0xFFF6FFF5 (size=118 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF70017 (sub_FFF70000) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF6CC97 (sub_FFF6CC97) [Code_Near_Call]
;   -> 0xFFF6FFFD (sub_FFF6FFF6) [Code_Near_Jump]
;   -> 0xFFF0F33C (sub_FFF0F33C) [Code_Near_Call]
; ============================================================================

sub_FFF6FF7F:
  ; XREF IN: 0xFFF70017(Code_Near_Call)
  FFF6FF7F  7EA6              push.l  r6
  FFF6FF81  FB42241A0100      mov.l   #byte_11A24, r4  ; XREF OUT: 0x00011A24:byte_11A24
  FFF6FF87  5845              movu.b  [r4], r5
  FFF6FF89  6145              cmp     #4, r5
  FFF6FF8B  17                beq.s   loc_FFF6FF92  ; XREF OUT: 0xFFF6FF92:loc_FFF6FF92
  FFF6FF8C  6135              cmp     #3, r5
  FFF6FF8E  14                beq.s   loc_FFF6FF92  ; XREF OUT: 0xFFF6FF92:loc_FFF6FF92
  FFF6FF8F  6605              mov.l   #0, r5
  FFF6FF91  0B                bra.s   loc_FFF6FF94  ; XREF OUT: 0xFFF6FF94:loc_FFF6FF94
loc_FFF6FF92:
  ; XREF IN: 0xFFF6FF8B(Code_Near_Jump), 0xFFF6FF8E(Code_Near_Jump)
  FFF6FF92  6615              mov.l   #1, r5
loc_FFF6FF94:
  ; XREF IN: 0xFFF6FF91(Code_Near_Jump)
  FFF6FF94  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF6FF9A  EF56              mov.l   r5, r6
  FFF6FF9C  5A457D01          movu.b  17Dh[r4], r5
  FFF6FFA0  6115              cmp     #1, r5
  FFF6FFA2  2149              bne.b   loc_FFF6FFEB  ; XREF OUT: 0xFFF6FFEB:loc_FFF6FFEB
  FFF6FFA4  FB429F2B0100      mov.l   #byte_12B9F, r4  ; XREF OUT: 0x00012B9F:byte_12B9F
  FFF6FFAA  5845              movu.b  [r4], r5
  FFF6FFAC  6105              cmp     #0, r5
  FFF6FFAE  2118              bne.b   loc_FFF6FFC6  ; XREF OUT: 0xFFF6FFC6:loc_FFF6FFC6
  FFF6FFB0  05E7CCFF          bsr.a   sub_FFF6CC97  ; XREF OUT: 0xFFF6CC97:sub_FFF6CC97
  FFF6FFB4  FB429F2B0100      mov.l   #byte_12B9F, r4  ; XREF OUT: 0x00012B9F:byte_12B9F
  FFF6FFBA  FB329E2B0100      mov.l   #byte_12B9E, r3  ; XREF OUT: 0x00012B9E:byte_12B9E
  FFF6FFC0  F84401            mov.b   #1, [r4]
  FFF6FFC3  F83400            mov.b   #0, [r3]
loc_FFF6FFC6:
  ; XREF IN: 0xFFF6FFAE(Code_Near_Jump)
  FFF6FFC6  FB329E2B0100      mov.l   #byte_12B9E, r3  ; XREF OUT: 0x00012B9E:byte_12B9E
  FFF6FFCC  5835              movu.b  [r3], r5
  FFF6FFCE  6105              cmp     #0, r5
  FFF6FFD0  202D              beq.b   loc_FFF6FFFD  ; XREF OUT: 0xFFF6FFFD:loc_FFF6FFFD
  FFF6FFD2  056AF3F9          bsr.a   sub_FFF0F33C  ; XREF OUT: 0xFFF0F33C:sub_FFF0F33C
  FFF6FFD6  6101              cmp     #0, r1
  FFF6FFD8  17                beq.s   loc_FFF6FFDF  ; XREF OUT: 0xFFF6FFDF:loc_FFF6FFDF
  FFF6FFD9  5B66              movu.b  r6, r6
  FFF6FFDB  6106              cmp     #0, r6
  FFF6FFDD  2120              bne.b   loc_FFF6FFFD  ; XREF OUT: 0xFFF6FFFD:loc_FFF6FFFD
loc_FFF6FFDF:
  ; XREF IN: 0xFFF6FFD8(Code_Near_Jump)
  FFF6FFDF  FB329E2B0100      mov.l   #byte_12B9E, r3  ; XREF OUT: 0x00012B9E:byte_12B9E
  FFF6FFE5  F83400            mov.b   #0, [r3]
  FFF6FFE8  3F6601            rtsd    #4, r6-r6
loc_FFF6FFEB:
  ; XREF IN: 0xFFF6FFA2(Code_Near_Jump)
  FFF6FFEB  6605              mov.l   #0, r5
  FFF6FFED  FB429F2B0100      mov.l   #byte_12B9F, r4  ; XREF OUT: 0x00012B9F:byte_12B9F
  FFF6FFF3  C345              mov.b   r5, [r4]
