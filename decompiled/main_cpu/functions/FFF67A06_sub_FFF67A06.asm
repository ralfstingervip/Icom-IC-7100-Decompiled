; ============================================================================
; Function: sub_FFF67A06
; Address:  0xFFF67A06 - 0xFFF67A8A (size=132 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF67B84 (sub_FFF67AF3) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF13E6E (sub_FFF13E6E) [Code_Near_Call]
;   -> 0xFFF13E78 (sub_FFF13E78) [Code_Near_Call]
; ============================================================================

sub_FFF67A06:
  ; XREF IN: 0xFFF67B84(Code_Near_Call)
  FFF67A06  FB32B81A0000      mov.l   #byte_1AB8, r3  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF67A0C  5835              movu.b  [r3], r5
  FFF67A0E  6105              cmp     #0, r5
  FFF67A10  2179              bne.b   loc_FFF67A89  ; XREF OUT: 0xFFF67A89:loc_FFF67A89
  FFF67A12  FB42B6CB0107      mov.l   #701CBB6h, r4
  FFF67A18  F84600            mov.l   #0, [r4]
  FFF67A1B  FB42941B0000      mov.l   #byte_1B94, r4  ; XREF OUT: 0x00001B94:byte_1B94
  FFF67A21  D14401            mov.w   2[r4], [r4]
  FFF67A24  3D42FF            mov.w   #-1, 4[r4]
  FFF67A27  3D4900            mov.w   #0, 12h[r4]
  FFF67A2A  FB42161C0100      mov.l   #byte_11C16, r4  ; XREF OUT: 0x00011C16:byte_11C16
  FFF67A30  F84401            mov.b   #1, [r4]
  FFF67A33  FB42E11B0100      mov.l   #byte_11BE1, r4  ; XREF OUT: 0x00011BE1:byte_11BE1
  FFF67A39  5845              movu.b  [r4], r5
  FFF67A3B  F83401            mov.b   #1, [r3]
  FFF67A3E  6105              cmp     #0, r5
  FFF67A40  212A              bne.b   loc_FFF67A6A  ; XREF OUT: 0xFFF67A6A:loc_FFF67A6A
  FFF67A42  FB52B81A0000      mov.l   #byte_1AB8, r5  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF67A48  F55618            btst    #6, 18h[r5].b
  FFF67A4B  201C              beq.b   loc_FFF67A67  ; XREF OUT: 0xFFF67A67:loc_FFF67A67
  FFF67A4D  FB52D81A0100      mov.l   #byte_11AD8, r5  ; XREF OUT: 0x00011AD8:byte_11AD8
  FFF67A53  F84401            mov.b   #1, [r4]
  FFF67A56  F457              btst    #7, [r5].b
  FFF67A58  2012              beq.b   loc_FFF67A6A  ; XREF OUT: 0xFFF67A6A:loc_FFF67A6A
  FFF67A5A  FB42D81A0000      mov.l   #byte_1AD8, r4  ; XREF OUT: 0x00001AD8:byte_1AD8
  FFF67A60  BACD              movu.w  16h[r4], r5
  FFF67A62  903D              mov.w   r5, 2[r3]
  FFF67A64  90B5              mov.w   r5, 4[r3]
  FFF67A66  0C                bra.s   loc_FFF67A6A  ; XREF OUT: 0xFFF67A6A:loc_FFF67A6A
loc_FFF67A67:
  ; XREF IN: 0xFFF67A4B(Code_Near_Jump)
  FFF67A67  F84403            mov.b   #3, [r4]
loc_FFF67A6A:
  ; XREF IN: 0xFFF67A40(Code_Near_Jump), 0xFFF67A58(Code_Near_Jump), 0xFFF67A66(Code_Near_Jump)
  FFF67A6A  6605              mov.l   #0, r5
  FFF67A6C  FB42171C0100      mov.l   #byte_11C17, r4  ; XREF OUT: 0x00011C17:byte_11C17
  FFF67A72  A0B5              mov.l   r5, 8[r3]
  FFF67A74  A0BD              mov.l   r5, 0Ch[r3]
  FFF67A76  F84401            mov.b   #1, [r4]
  FFF67A79  05F5C3FA          bsr.a   sub_FFF13E6E  ; XREF OUT: 0xFFF13E6E:sub_FFF13E6E
  FFF67A7D  05FBC3FA          bsr.a   sub_FFF13E78  ; XREF OUT: 0xFFF13E78:sub_FFF13E78
  FFF67A81  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF67A87  F056              bset    #6, [r5].b
loc_FFF67A89:
  ; XREF IN: 0xFFF67A10(Code_Near_Jump)
  FFF67A89  02                rts
