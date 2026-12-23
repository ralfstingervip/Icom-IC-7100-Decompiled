; ============================================================================
; Function: sub_FFF464C3
; Address:  0xFFF464C3 - 0xFFF464CF (size=12 bytes, chunks=1)
; Callers (15):
;   <- 0xFFF4632D (sub_FFF46310) [Code_Near_Jump]
;   <- 0xFFF4636F (sub_FFF46310) [Code_Near_Call]
;   <- 0xFFF47470 (sub_FFF47422) [Code_Near_Call]
;   <- 0xFFF474D2 (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF4759F (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF47656 (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF4770F (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF477CA (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF4785D (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF478EE (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF47918 (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF4795F (sub_FFF47935) [Code_Near_Call]
;   <- 0xFFF479BD (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF479E7 (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF4EADE (sub_FFF4E93D) [Code_Near_Call]
; ============================================================================

sub_FFF464C3:
  ; XREF IN: 0xFFF4632D(Code_Near_Jump), 0xFFF4636F(Code_Near_Call), 0xFFF47470(Code_Near_Call), 0xFFF474D2(Code_Near_Call), 0xFFF4759F(Code_Near_Call), 0xFFF47656(Code_Near_Call), 0xFFF4770F(Code_Near_Call), 0xFFF477CA(Code_Near_Call), ... (+7)
  FFF464C3  FB52B9DC0000      mov.l   #byte_DCB9, r5  ; XREF OUT: 0x0000DCB9:byte_DCB9
  FFF464C9  7C01              btst    #0, r1
  FFF464CB  FCFC52            bmgeu   #7, [r5].b
  FFF464CE  02                rts
