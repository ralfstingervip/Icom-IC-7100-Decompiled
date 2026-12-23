; ============================================================================
; Function: sub_FFF5E064
; Address:  0xFFF5E064 - 0xFFF5E079 (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6A690 (sub_FFF6A2BA) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5DB98 (sub_FFF5DB98) [Code_Near_Call]
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5E064:
  ; XREF IN: 0xFFF6A690(Code_Near_Call)
  FFF5E064  FB1278140000      mov.l   #byte_1478, r1  ; XREF OUT: 0x00001478:byte_1478
  FFF5E06A  392EFB            bsr.w   sub_FFF5DB98  ; XREF OUT: 0xFFF5DB98:sub_FFF5DB98
  FFF5E06D  FB4221160100      mov.l   #byte_11621, r4  ; XREF OUT: 0x00011621:byte_11621
  FFF5E073  F84411            mov.b   #11h, [r4]
  FFF5E076  38F5FA            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
