; ============================================================================
; Function: sub_FFF7A9AC
; Address:  0xFFF7A9AC - 0xFFF7A9C4 (size=24 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF7A9D5 (sub_FFF7A9C4) [Code_Near_Jump]
;   <- 0xFFF7AA0F (sub_FFF7A9FF) [Code_Near_Call]
;   <- 0xFFF7AAA6 (sub_FFF7AA96) [Code_Near_Call]
;   <- 0xFFF7AB66 (sub_FFF7AB17) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7A90C (sub_FFF7A90C) [Code_Near_Call]
; ============================================================================

sub_FFF7A9AC:
  ; XREF IN: 0xFFF7A9D5(Code_Near_Jump), 0xFFF7AA0F(Code_Near_Call), 0xFFF7AAA6(Code_Near_Call), 0xFFF7AB66(Code_Near_Call)
  FFF7A9AC  FB52002C0000      mov.l   #byte_2C00, r5  ; XREF OUT: 0x00002C00:byte_2C00
  FFF7A9B2  6613              mov.l   #1, r3
  FFF7A9B4  EC51              mov.l   [r5], r1
  FFF7A9B6  EF32              mov.l   r3, r2
  FFF7A9B8  3954FF            bsr.w   sub_FFF7A90C  ; XREF OUT: 0xFFF7A90C:sub_FFF7A90C
  FFF7A9BB  FB52042C0000      mov.l   #byte_2C04, r5  ; XREF OUT: 0x00002C04:byte_2C04
  FFF7A9C1  E351              mov.l   r1, [r5]
  FFF7A9C3  02                rts
