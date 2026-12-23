; ============================================================================
; Function: sub_FFF4A5D5
; Address:  0xFFF4A5D5 - 0xFFF4A606 (size=49 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF46947 (sub_FFF468B8) [Code_Near_Jump]
;   <- 0xFFF4A606 (sub_FFF4A606) [Code_Near_Call]
; ============================================================================

sub_FFF4A5D5:
  ; XREF IN: 0xFFF46947(Code_Near_Jump), 0xFFF4A606(Code_Near_Call)
  FFF4A5D5  FB42B40C0000      mov.l   #byte_CB4, r4  ; XREF OUT: 0x00000CB4:byte_CB4
  FFF4A5DB  3C4100            mov.b   #0, 1[r4]
  FFF4A5DE  FB12B60C0000      mov.l   #byte_CB6, r1  ; XREF OUT: 0x00000CB6:byte_CB6
  FFF4A5E4  6643              mov.l   #4, r3
  FFF4A5E6  7542FF            mov.l   #-1, r2
  FFF4A5E9  7F88              sstr.b
  FFF4A5EB  FB12BA0C0000      mov.l   #byte_CBA, r1  ; XREF OUT: 0x00000CBA:byte_CBA
  FFF4A5F1  6643              mov.l   #4, r3
  FFF4A5F3  7542FF            mov.l   #-1, r2
  FFF4A5F6  7F88              sstr.b
  FFF4A5F8  FB42B40C0000      mov.l   #byte_CB4, r4  ; XREF OUT: 0x00000CB4:byte_CB4
  FFF4A5FE  F94203FFFFFF7F    mov.l   #7FFFFFFFh, 0Ch[r4]
  FFF4A605  02                rts
