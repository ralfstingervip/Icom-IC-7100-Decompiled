; ============================================================================
; Function: sub_FFF1204E
; Address:  0xFFF1204E - 0xFFF12066 (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF11F43 (sub_FFF11F21) [Code_Near_Call]
; ============================================================================

sub_FFF1204E:
  ; XREF IN: 0xFFF11F43(Code_Near_Call)
  FFF1204E  FB42362C0000      mov.l   #byte_2C36, r4  ; XREF OUT: 0x00002C36:byte_2C36
  FFF12054  FB5204370000      mov.l   #byte_3704, r5  ; XREF OUT: 0x00003704:byte_3704
  FFF1205A  F949010604        mov.w   #406h, 2[r4]
  FFF1205F  3D42C8            mov.w   #-38h, 4[r4]
  FFF12062  3D5100            mov.w   #0, 2[r5]
  FFF12065  02                rts
