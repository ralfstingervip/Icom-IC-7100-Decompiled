; ============================================================================
; Function: sub_FFF6B793
; Address:  0xFFF6B793 - 0xFFF6B7AA (size=23 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF68D66 (sub_FFF68CE0) [Code_Near_Call]
;   <- 0xFFF6961C (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF696AA (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF69D75 (sub_FFF69D19) [Code_Near_Call]
;   <- 0xFFF6B326 (sub_FFF6B22F) [Code_Near_Jump]
;   <- 0xFFF6B6B7 (sub_FFF6B68D) [Code_Near_Call]
; ============================================================================

sub_FFF6B793:
  ; XREF IN: 0xFFF68D66(Code_Near_Call), 0xFFF6961C(Code_Near_Call), 0xFFF696AA(Code_Near_Call), 0xFFF69D75(Code_Near_Call), 0xFFF6B326(Code_Near_Jump), 0xFFF6B6B7(Code_Near_Call)
  FFF6B793  6644              mov.l   #4, r4
  FFF6B795  FB5200230000      mov.l   #byte_2300, r5  ; XREF OUT: 0x00002300:byte_2300
loc_FFF6B79B:
  ; XREF IN: 0xFFF6B7A7(Code_Near_Jump)
  FFF6B79B  7C01              btst    #0, r1
  FFF6B79D  FCFD5290          bmgeu   #7, -70h[r5].b
  FFF6B7A1  72559400          add     #94h, r5, r5
  FFF6B7A5  6014              sub     #1, r4
  FFF6B7A7  21F4              bne.b   loc_FFF6B79B  ; XREF OUT: 0xFFF6B79B:loc_FFF6B79B
  FFF6B7A9  02                rts
