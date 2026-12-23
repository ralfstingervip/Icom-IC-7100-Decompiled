; ============================================================================
; Function: sub_FFF42A5B
; Address:  0xFFF42A5B - 0xFFF42A6F (size=20 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF42A08 (sub_FFF42A00) [Code_Near_Call]
;   <- 0xFFF42A3B (sub_FFF42A39) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF425F8 (sub_FFF425F8) [Code_Near_Call]
; ============================================================================

sub_FFF42A5B:
  ; XREF IN: 0xFFF42A08(Code_Near_Call), 0xFFF42A3B(Code_Near_Call)
  FFF42A5B  399DFB            bsr.w   sub_FFF425F8  ; XREF OUT: 0xFFF425F8:sub_FFF425F8
  FFF42A5E  6101              cmp     #0, r1
  FFF42A60  18                bne.s   loc_FFF42A68  ; XREF OUT: 0xFFF42A68:loc_FFF42A68
  FFF42A61  FB12080B0000      mov.l   #byte_B08, r1  ; XREF OUT: 0x00000B08:byte_B08
  FFF42A67  02                rts
loc_FFF42A68:
  ; XREF IN: 0xFFF42A60(Code_Near_Jump)
  FFF42A68  FB12000B0000      mov.l   #byte_B00, r1  ; XREF OUT: 0x00000B00:byte_B00
  FFF42A6E  02                rts
