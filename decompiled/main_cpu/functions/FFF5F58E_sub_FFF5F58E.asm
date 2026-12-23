; ============================================================================
; Function: sub_FFF5F58E
; Address:  0xFFF5F58E - 0xFFF5F5C8 (size=58 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F70D (sub_FFF5F6C0) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF61566 (sub_FFF61566) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Jump]
; ============================================================================

sub_FFF5F58E:
  ; XREF IN: 0xFFF5F70D(Code_Near_Call)
  FFF5F58E  FB5254150000      mov.l   #byte_1554, r5  ; XREF OUT: 0x00001554:byte_1554
  FFF5F594  EC54              mov.l   [r5], r4
  FFF5F596  6104              cmp     #0, r4
  FFF5F598  2111              bne.b   loc_FFF5F5A9  ; XREF OUT: 0xFFF5F5A9:loc_FFF5F5A9
  FFF5F59A  FB121C150000      mov.l   #byte_151C, r1  ; XREF OUT: 0x0000151C:byte_151C
  FFF5F5A0  395AD8            bsr.w   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF5F5A3  FB421C150000      mov.l   #byte_151C, r4  ; XREF OUT: 0x0000151C:byte_151C
loc_FFF5F5A9:
  ; XREF IN: 0xFFF5F598(Code_Near_Jump)
  FFF5F5A9  FB52A8140000      mov.l   #byte_14A8, r5  ; XREF OUT: 0x000014A8:byte_14A8
  FFF5F5AF  EC53              mov.l   [r5], r3
  FFF5F5B1  FB52A4140000      mov.l   #byte_14A4, r5  ; XREF OUT: 0x000014A4:byte_14A4
  FFF5F5B7  EC52              mov.l   [r5], r2
  FFF5F5B9  FB123B160100      mov.l   #byte_1163B, r1  ; XREF OUT: 0x0001163B:byte_1163B
  FFF5F5BF  39A71F            bsr.w   sub_FFF61566  ; XREF OUT: 0xFFF61566:sub_FFF61566
  FFF5F5C2  754246            mov.l   #46h, r2 ; 'F'
  FFF5F5C5  3899D9            bra.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
