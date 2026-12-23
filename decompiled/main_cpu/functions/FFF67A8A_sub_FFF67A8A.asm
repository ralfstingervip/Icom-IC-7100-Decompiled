; ============================================================================
; Function: sub_FFF67A8A
; Address:  0xFFF67A8A - 0xFFF67ADB (size=81 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF67B60 (sub_FFF67AF3) [Code_Near_Call]
;   <- 0xFFF681EF (sub_FFF680B6) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF13E6E (sub_FFF13E6E) [Code_Near_Call]
;   -> 0xFFF13E78 (sub_FFF13E78) [Code_Near_Jump]
; ============================================================================

sub_FFF67A8A:
  ; XREF IN: 0xFFF67B60(Code_Near_Call), 0xFFF681EF(Code_Near_Call)
  FFF67A8A  FB32B81A0000      mov.l   #byte_1AB8, r3  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF67A90  5835              movu.b  [r3], r5
  FFF67A92  6115              cmp     #1, r5
  FFF67A94  213F              bne.b   loc_FFF67AD3  ; XREF OUT: 0xFFF67AD3:loc_FFF67AD3
  FFF67A96  FB42181C0100      mov.l   #byte_11C18, r4  ; XREF OUT: 0x00011C18:byte_11C18
  FFF67A9C  F84401            mov.b   #1, [r4]
  FFF67A9F  FB42E11B0100      mov.l   #byte_11BE1, r4  ; XREF OUT: 0x00011BE1:byte_11BE1
  FFF67AA5  F84400            mov.b   #0, [r4]
  FFF67AA8  FB42D81A0000      mov.l   #byte_1AD8, r4  ; XREF OUT: 0x00001AD8:byte_1AD8
  FFF67AAE  D5430B01          mov.w   16h[r4], 2[r3]
  FFF67AB2  FB42941B0000      mov.l   #byte_1B94, r4  ; XREF OUT: 0x00001B94:byte_1B94
  FFF67AB8  3CC101            mov.b   #1, 11h[r4]
  FFF67ABB  E5430504          mov.l   14h[r4], 10h[r3]
  FFF67ABF  FB42B6CB0107      mov.l   #701CBB6h, r4
  FFF67AC5  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF67ACB  F84600            mov.l   #0, [r4]
  FFF67ACE  F056              bset    #6, [r5].b
  FFF67AD0  F83400            mov.b   #0, [r3]
loc_FFF67AD3:
  ; XREF IN: 0xFFF67A94(Code_Near_Jump)
  FFF67AD3  059BC3FA          bsr.a   sub_FFF13E6E  ; XREF OUT: 0xFFF13E6E:sub_FFF13E6E
  FFF67AD7  04A1C3FA          bra.a   sub_FFF13E78  ; XREF OUT: 0xFFF13E78:sub_FFF13E78
