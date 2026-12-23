; ============================================================================
; Function: sub_FFF2AF18
; Address:  0xFFF2AF18 - 0xFFF2AF36 (size=54 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF2A915 (sub_FFF2A90F) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2AE7B (sub_FFF2AE7B) [Code_Near_Call]
;   -> 0xFFF299C5 (sub_FFF299C5) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF2AF18..0xFFF2AF36 ---
sub_FFF2AF18:
  ; XREF IN: 0xFFF2A915(Code_Near_Call)
  FFF2AF18  7EA6              push.l  r6
  FFF2AF1A  EF16              mov.l   r1, r6
  FFF2AF1C  FB121FAF0000      mov.l   #byte_AF1F, r1  ; XREF OUT: 0x0000AF1F:byte_AF1F
  FFF2AF22  05A3EAFF          bsr.a   sub_FFF299C5  ; XREF OUT: 0xFFF299C5:sub_FFF299C5
  FFF2AF26  FB221FAF0000      mov.l   #byte_AF1F, r2  ; XREF OUT: 0x0000AF1F:byte_AF1F
  FFF2AF2C  6604              mov.l   #0, r4
  FFF2AF2E  6613              mov.l   #1, r3
  FFF2AF30  5B61              movu.b  r6, r1
  FFF2AF32  7EB6              pop     r6
  FFF2AF34  2EA5              bra.b   loc_FFF2AED9  ; XREF OUT: 0xFFF2AED9:loc_FFF2AED9
; --- Chunk 0xFFF2AED9..0xFFF2AEF1 ---
loc_FFF2AED9:
  ; XREF IN: 0xFFF2AF34(Code_Near_Jump)
  FFF2AED9  6040              sub     #4, sp
  FFF2AEDB  C304              mov.b   r4, var_s0[sp]
  FFF2AEDD  5B34              movu.b  r3, r4
  FFF2AEDF  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2AEE5  EF23              mov.l   r2, r3
  FFF2AEE7  5B12              movu.b  r1, r2
  FFF2AEE9  59514C            movu.b  4Ch[r5], r1
  FFF2AEEC  398FFF            bsr.w   sub_FFF2AE7B  ; XREF OUT: 0xFFF2AE7B:sub_FFF2AE7B
  FFF2AEEF  6701              rtsd    #1
