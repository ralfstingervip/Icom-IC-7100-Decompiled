; ============================================================================
; Function: sub_FFF5DC0C
; Address:  0xFFF5DC0C - 0xFFF5DC2F (size=35 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF0DFBD (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF69226 (sub_FFF691DF) [Code_Near_Call]
;   <- 0xFFF69806 (sub_FFF697B6) [Code_Near_Call]
;   <- 0xFFF6A06C (sub_FFF6A016) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5DB98 (sub_FFF5DB98) [Code_Near_Call]
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5DC0C:
  ; XREF IN: 0xFFF0DFBD(Code_Near_Call), 0xFFF69226(Code_Near_Call), 0xFFF69806(Code_Near_Call), 0xFFF6A06C(Code_Near_Call)
  FFF5DC0C  7EA6              push.l  r6
  FFF5DC0E  EF16              mov.l   r1, r6
  FFF5DC10  FB1278140000      mov.l   #byte_1478, r1  ; XREF OUT: 0x00001478:byte_1478
  FFF5DC16  3982FF            bsr.w   sub_FFF5DB98  ; XREF OUT: 0xFFF5DB98:sub_FFF5DB98
  FFF5DC19  FB4223160100      mov.l   #byte_11623, r4  ; XREF OUT: 0x00011623:byte_11623
  FFF5DC1F  C346              mov.b   r6, [r4]
  FFF5DC21  FB4221160100      mov.l   #byte_11621, r4  ; XREF OUT: 0x00011621:byte_11621
  FFF5DC27  F84401            mov.b   #1, [r4]
  FFF5DC2A  7EB6              pop     r6
  FFF5DC2C  383FFF            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
