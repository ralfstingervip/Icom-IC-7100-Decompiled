; ============================================================================
; Function: sub_FFF41E6D
; Address:  0xFFF41E6D - 0xFFF41EC1 (size=84 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3F3C8 (sub_FFF3F28A) [Code_Near_Call]
; ============================================================================

sub_FFF41E6D:
  ; XREF IN: 0xFFF3F3C8(Code_Near_Call)
  FFF41E6D  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF41E73  59355C            movu.b  5Ch[r3], r5
  FFF41E76  FB429C070000      mov.l   #byte_79C, r4  ; XREF OUT: 0x0000079C:byte_79C
  FFF41E7C  6115              cmp     #1, r5
  FFF41E7E  17                beq.s   loc_FFF41E85  ; XREF OUT: 0xFFF41E85:loc_FFF41E85
  FFF41E7F  6125              cmp     #2, r5
  FFF41E81  2013              beq.b   loc_FFF41E94  ; XREF OUT: 0xFFF41E94:loc_FFF41E94
  FFF41E83  2E2E              bra.b   loc_FFF41EB1  ; XREF OUT: 0xFFF41EB1:loc_FFF41EB1
loc_FFF41E85:
  ; XREF IN: 0xFFF41E7E(Code_Near_Jump)
  FFF41E85  FB22E8D50000      mov.l   #byte_D5E8, r2  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF41E8B  5825              movu.b  [r2], r5
  FFF41E8D  75551B            cmp     #1Bh, r5
  FFF41E90  2B21              ble.b   loc_FFF41EB1  ; XREF OUT: 0xFFF41EB1:loc_FFF41EB1
  FFF41E92  2E0F              bra.b   loc_FFF41EA1  ; XREF OUT: 0xFFF41EA1:loc_FFF41EA1
loc_FFF41E94:
  ; XREF IN: 0xFFF41E81(Code_Near_Jump)
  FFF41E94  FB22E8D50000      mov.l   #byte_D5E8, r2  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF41E9A  5825              movu.b  [r2], r5
  FFF41E9C  755516            cmp     #16h, r5
  FFF41E9F  2B12              ble.b   loc_FFF41EB1  ; XREF OUT: 0xFFF41EB1:loc_FFF41EB1
loc_FFF41EA1:
  ; XREF IN: 0xFFF41E92(Code_Near_Jump)
  FFF41EA1  F440              btst    #0, [r4].b
  FFF41EA3  211D              bne.b   loc_FFF41EC0  ; XREF OUT: 0xFFF41EC0:loc_FFF41EC0
  FFF41EA5  FB528C070000      mov.l   #byte_78C, r5  ; XREF OUT: 0x0000078C:byte_78C
  FFF41EAB  F059              bclr    #1, [r5].b
  FFF41EAD  F050              bset    #0, [r5].b
  FFF41EAF  2E11              bra.b   loc_FFF41EC0  ; XREF OUT: 0xFFF41EC0:loc_FFF41EC0
loc_FFF41EB1:
  ; XREF IN: 0xFFF41E83(Code_Near_Jump), 0xFFF41E90(Code_Near_Jump), 0xFFF41E9F(Code_Near_Jump)
  FFF41EB1  F441              btst    #1, [r4].b
  FFF41EB3  210D              bne.b   loc_FFF41EC0  ; XREF OUT: 0xFFF41EC0:loc_FFF41EC0
  FFF41EB5  FB528C070000      mov.l   #byte_78C, r5  ; XREF OUT: 0x0000078C:byte_78C
  FFF41EBB  F051              bset    #1, [r5].b
  FFF41EBD  F058              bclr    #0, [r5].b
  FFF41EBF  02                rts
loc_FFF41EC0:
  ; XREF IN: 0xFFF41EA3(Code_Near_Jump), 0xFFF41EAF(Code_Near_Jump), 0xFFF41EB3(Code_Near_Jump)
  FFF41EC0  02                rts
