; ============================================================================
; Function: sub_FFF4F9DB
; Address:  0xFFF4F9DB - 0xFFF4F9E4 (size=9 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF11CC1 (sub_FFF11C5D) [Code_Near_Call]
;   <- 0xFFF3B446 (sub_FFF3B40E) [Code_Near_Call]
;   <- 0xFFF3B576 (sub_FFF3B566) [Code_Near_Call]
;   <- 0xFFF3C6DF (sub_FFF3C6BF) [Code_Near_Call]
;   <- 0xFFF4C405 (sub_FFF4C401) [Code_Near_Call]
;   <- 0xFFF4C457 (sub_FFF4C433) [Code_Near_Call]
;   <- 0xFFF4C561 (sub_FFF4C53A) [Code_Near_Call]
;   <- 0xFFF4C995 (sub_FFF4C985) [Code_Near_Call]
;   <- 0xFFF518E6 (sub_FFF518BD) [Code_Near_Call]
;   <- 0xFFF51B72 (sub_FFF51B28) [Code_Near_Call]
; ============================================================================

sub_FFF4F9DB:
  ; XREF IN: 0xFFF11CC1(Code_Near_Call), 0xFFF3B446(Code_Near_Call), 0xFFF3B576(Code_Near_Call), 0xFFF3C6DF(Code_Near_Call), 0xFFF4C405(Code_Near_Call), 0xFFF4C457(Code_Near_Call), 0xFFF4C561(Code_Near_Call), 0xFFF4C995(Code_Near_Call), ... (+2)
  FFF4F9DB  FB523C3F0000      mov.l   #byte_3F3C, r5  ; XREF OUT: 0x00003F3C:byte_3F3C
  FFF4F9E1  EC51              mov.l   [r5], r1
  FFF4F9E3  02                rts
