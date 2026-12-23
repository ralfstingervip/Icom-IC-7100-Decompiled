; ============================================================================
; Function: sub_FFF3E674
; Address:  0xFFF3E674 - 0xFFF3E6A9 (size=53 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3E556 (sub_FFF3E53F) [Code_Near_Jump]
;   <- 0xFFF3E66E (sub_FFF3E55A) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF3E8D8 (sub_FFF3E8D8) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF3ED2C (sub_FFF3ED2C) [Code_Near_Call]
;   -> 0xFFF3D9C6 (sub_FFF3D9C6) [Code_Near_Call]
;   -> 0xFFF06ECA (sub_FFF06ECA) [Code_Near_Call]
;   -> 0xFFF06EFF (sub_FFF06EFF) [Code_Near_Call]
;   -> 0xFFF3F28A (sub_FFF3F28A) [Code_Near_Call]
;   -> 0xFFF3F511 (sub_FFF3F511) [Code_Near_Call]
; ============================================================================

sub_FFF3E674:
  ; XREF IN: 0xFFF3E556(Code_Near_Jump), 0xFFF3E66E(Code_Near_Call)
  FFF3E674  05640200          bsr.a   sub_FFF3E8D8  ; XREF OUT: 0xFFF3E8D8:sub_FFF3E8D8
  FFF3E678  05BC0200          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF3E67C  05960300          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF3E680  05AC0600          bsr.a   sub_FFF3ED2C  ; XREF OUT: 0xFFF3ED2C:sub_FFF3ED2C
  FFF3E684  0542F3FF          bsr.a   sub_FFF3D9C6  ; XREF OUT: 0xFFF3D9C6:sub_FFF3D9C6
  FFF3E688  054288FC          bsr.a   sub_FFF06ECA  ; XREF OUT: 0xFFF06ECA:sub_FFF06ECA
  FFF3E68C  057388FC          bsr.a   sub_FFF06EFF  ; XREF OUT: 0xFFF06EFF:sub_FFF06EFF
  FFF3E690  6611              mov.l   #1, r1
  FFF3E692  05F80B00          bsr.a   sub_FFF3F28A  ; XREF OUT: 0xFFF3F28A:sub_FFF3F28A
  FFF3E696  057B0E00          bsr.a   sub_FFF3F511  ; XREF OUT: 0xFFF3F511:sub_FFF3F511
  FFF3E69A  FB42ABD50000      mov.l   #byte_D5AB, r4  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3E6A0  5845              movu.b  [r4], r5
  FFF3E6A2  7635F000          or      #0F0h, r5
  FFF3E6A6  C345              mov.b   r5, [r4]
  FFF3E6A8  02                rts
