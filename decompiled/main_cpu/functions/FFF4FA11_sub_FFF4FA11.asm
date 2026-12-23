; ============================================================================
; Function: sub_FFF4FA11
; Address:  0xFFF4FA11 - 0xFFF4FA1A (size=9 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF3B4AE (sub_FFF3B4A0) [Code_Near_Call]
;   <- 0xFFF3C73B (sub_FFF3C6FB) [Code_Near_Call]
;   <- 0xFFF4C414 (sub_FFF4C401) [Code_Near_Call]
;   <- 0xFFF4C44D (sub_FFF4C433) [Code_Near_Call]
;   <- 0xFFF56CFE (sub_FFF56CE8) [Code_Near_Call]
; ============================================================================

sub_FFF4FA11:
  ; XREF IN: 0xFFF3B4AE(Code_Near_Call), 0xFFF3C73B(Code_Near_Call), 0xFFF4C414(Code_Near_Call), 0xFFF4C44D(Code_Near_Call), 0xFFF56CFE(Code_Near_Call)
  FFF4FA11  FB52403F0000      mov.l   #byte_3F40, r5  ; XREF OUT: 0x00003F40:byte_3F40
  FFF4FA17  EC51              mov.l   [r5], r1
  FFF4FA19  02                rts
