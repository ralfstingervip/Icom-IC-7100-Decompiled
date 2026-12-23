; ============================================================================
; Function: sub_FFF36083
; Address:  0xFFF36083 - 0xFFF3609B (size=24 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF35D88 (sub_FFF35D6D) [Code_Near_Call]
;   <- 0xFFF364E4 (sub_FFF364CE) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF43A3F (sub_FFF43A3F) [Code_Near_Call]
; ============================================================================

sub_FFF36083:
  ; XREF IN: 0xFFF35D88(Code_Near_Call), 0xFFF364E4(Code_Near_Call)
  FFF36083  05BCD900          bsr.a   sub_FFF43A3F  ; XREF OUT: 0xFFF43A3F:sub_FFF43A3F
  FFF36087  6C41              shll    #4, r1
  FFF36089  FB42D873F8FF      mov.l   #unk_FFF873D8, r4  ; XREF OUT: 0xFFF873D8:unk_FFF873D8
  FFF3608F  FEC144            movu.b  [r1, r4], r4
  FFF36092  FB5284070000      mov.l   #byte_784, r5  ; XREF OUT: 0x00000784:byte_784
  FFF36098  C354              mov.b   r4, [r5]
  FFF3609A  02                rts
