; ============================================================================
; Function: sub_FFF5E27D
; Address:  0xFFF5E27D - 0xFFF5E2A1 (size=36 bytes, chunks=1)
; Callers (53):
;   <- 0xFFF0DBBA (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0DC1C (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0DE7E (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0DEF1 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0DFCD (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E016 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E08D (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E0BE (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E0DA (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E141 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E18B (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E1B1 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E1F6 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E345 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E368 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E38D (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E3B3 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF1CCC3 (sub_FFF1CC36) [Code_Near_Call]
;   <- 0xFFF1CCD6 (sub_FFF1CC36) [Code_Near_Call]
;   <- 0xFFF2921E (sub_FFF29139) [Code_Near_Call]
;   <- 0xFFF29231 (sub_FFF29139) [Code_Near_Call]
;   <- 0xFFF654C0 (sub_FFF654BE) [Code_Near_Call]
;   <- 0xFFF6554C (sub_FFF654BE) [Code_Near_Call]
;   <- 0xFFF6558E (sub_FFF654BE) [Code_Near_Call]
;   <- 0xFFF656D6 (sub_FFF654BE) [Code_Near_Call]
;   <- 0xFFF65743 (sub_FFF654BE) [Code_Near_Call]
;   <- 0xFFF68E82 (sub_FFF68E05) [Code_Near_Call]
;   <- 0xFFF690B9 (sub_FFF69080) [Code_Near_Call]
;   <- 0xFFF69178 (sub_FFF69080) [Code_Near_Call]
;   <- 0xFFF69232 (sub_FFF691DF) [Code_Near_Call]
;   <- 0xFFF692B2 (sub_FFF691DF) [Code_Near_Call]
;   <- 0xFFF69352 (sub_FFF691DF) [Code_Near_Call]
;   <- 0xFFF69475 (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF695AD (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF696DA (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF69812 (sub_FFF697B6) [Code_Near_Call]
;   <- 0xFFF698B2 (sub_FFF697B6) [Code_Near_Call]
;   <- 0xFFF6995A (sub_FFF697B6) [Code_Near_Call]
;   <- 0xFFF69999 (sub_FFF697B6) [Code_Near_Call]
;   <- 0xFFF69AD7 (sub_FFF699BB) [Code_Near_Call]
;   <- 0xFFF69D34 (sub_FFF69D19) [Code_Near_Call]
;   <- 0xFFF69D84 (sub_FFF69D19) [Code_Near_Call]
;   <- 0xFFF69F36 (sub_FFF69EFF) [Code_Near_Call]
;   <- 0xFFF69FA1 (sub_FFF69EFF) [Code_Near_Call]
;   <- 0xFFF69FEB (sub_FFF69FD6) [Code_Near_Call]
;   <- 0xFFF6A078 (sub_FFF6A016) [Code_Near_Call]
;   <- 0xFFF6A0E6 (sub_FFF6A016) [Code_Near_Call]
;   <- 0xFFF6A398 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A539 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A615 (sub_FFF6A2BA) [Code_Near_Call]
;   ... (3 more callers)
; ============================================================================

sub_FFF5E27D:
  ; XREF IN: 0xFFF0DBBA(Code_Near_Call), 0xFFF0DC1C(Code_Near_Call), 0xFFF0DE7E(Code_Near_Call), 0xFFF0DEF1(Code_Near_Call), 0xFFF0DFCD(Code_Near_Call), 0xFFF0E016(Code_Near_Call), 0xFFF0E08D(Code_Near_Call), 0xFFF0E0BE(Code_Near_Call), ... (+45)
  FFF5E27D  FB2221160100      mov.l   #byte_11621, r2  ; XREF OUT: 0x00011621:byte_11621
  FFF5E283  CC24              mov.b   [r2], r4
  FFF5E285  F81400            mov.b   #0, [r1]
  FFF5E288  CC25              mov.b   [r2], r5
  FFF5E28A  6105              cmp     #0, r5
  FFF5E28C  2012              beq.b   loc_FFF5E29E  ; XREF OUT: 0xFFF5E29E:loc_FFF5E29E
  FFF5E28E  7505FF            cmp     #-1, r5
  FFF5E291  210D              bne.b   loc_FFF5E29E  ; XREF OUT: 0xFFF5E29E:loc_FFF5E29E
  FFF5E293  FB3222160100      mov.l   #byte_11622, r3  ; XREF OUT: 0x00011622:byte_11622
  FFF5E299  C031              mov.b   [r3], [r1]
  FFF5E29B  F82400            mov.b   #0, [r2]
loc_FFF5E29E:
  ; XREF IN: 0xFFF5E28C(Code_Near_Jump), 0xFFF5E291(Code_Near_Jump)
  FFF5E29E  EF41              mov.l   r4, r1
  FFF5E2A0  02                rts
