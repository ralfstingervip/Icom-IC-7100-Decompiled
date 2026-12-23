; ============================================================================
; Function: sub_FFF469CF
; Address:  0xFFF469CF - 0xFFF46A00 (size=49 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4693B (sub_FFF468B8) [Code_Near_Call]
;   <- 0xFFF4A565 (sub_FFF4A55E) [Code_Near_Call]
; ============================================================================

sub_FFF469CF:
  ; XREF IN: 0xFFF4693B(Code_Near_Call), 0xFFF4A565(Code_Near_Call)
  FFF469CF  FB42A40C0000      mov.l   #byte_CA4, r4  ; XREF OUT: 0x00000CA4:byte_CA4
  FFF469D5  3C4100            mov.b   #0, 1[r4]
  FFF469D8  FB12A60C0000      mov.l   #byte_CA6, r1  ; XREF OUT: 0x00000CA6:byte_CA6
  FFF469DE  6643              mov.l   #4, r3
  FFF469E0  7542FF            mov.l   #-1, r2
  FFF469E3  7F88              sstr.b
  FFF469E5  FB12AA0C0000      mov.l   #byte_CAA, r1  ; XREF OUT: 0x00000CAA:byte_CAA
  FFF469EB  6643              mov.l   #4, r3
  FFF469ED  7542FF            mov.l   #-1, r2
  FFF469F0  7F88              sstr.b
  FFF469F2  FB42A40C0000      mov.l   #byte_CA4, r4  ; XREF OUT: 0x00000CA4:byte_CA4
  FFF469F8  F94203FFFFFF7F    mov.l   #7FFFFFFFh, 0Ch[r4]
  FFF469FF  02                rts
