; ============================================================================
; Function: sub_FFF3C536
; Address:  0xFFF3C536 - 0xFFF3C566 (size=48 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0A24A (sub_FFF0A1FA) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF3C35B (sub_FFF3C35B) [Code_Near_Call]
;   -> 0xFFF1104E (sub_FFF1104E) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF3C300 (sub_FFF3C300) [Code_Near_Jump]
; ============================================================================

sub_FFF3C536:
  ; XREF IN: 0xFFF0A24A(Code_Near_Call)
  FFF3C536  754186            mov.l   #-7Ah, r1
  FFF3C539  3922FE            bsr.w   sub_FFF3C35B  ; XREF OUT: 0xFFF3C35B:sub_FFF3C35B
  FFF3C53C  6101              cmp     #0, r1
  FFF3C53E  200F              beq.b   loc_FFF3C54D  ; XREF OUT: 0xFFF3C54D:loc_FFF3C54D
  FFF3C540  050E4BFD          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
  FFF3C544  059AAEFF          bsr.a   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF3C548  754183            mov.l   #-7Dh, r1
  FFF3C54B  2E17              bra.b   loc_FFF3C562  ; XREF OUT: 0xFFF3C562:loc_FFF3C562
loc_FFF3C54D:
  ; XREF IN: 0xFFF3C53E(Code_Near_Jump)
  FFF3C54D  7541A1            mov.l   #-5Fh, r1
  FFF3C550  390BFE            bsr.w   sub_FFF3C35B  ; XREF OUT: 0xFFF3C35B:sub_FFF3C35B
  FFF3C553  6101              cmp     #0, r1
  FFF3C555  2010              beq.b   loc_FFF3C565  ; XREF OUT: 0xFFF3C565:loc_FFF3C565
  FFF3C557  05F74AFD          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
  FFF3C55B  0583AEFF          bsr.a   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF3C55F  7541A0            mov.l   #-60h, r1
loc_FFF3C562:
  ; XREF IN: 0xFFF3C54B(Code_Near_Jump)
  FFF3C562  389EFD            bra.w   sub_FFF3C300  ; XREF OUT: 0xFFF3C300:sub_FFF3C300
loc_FFF3C565:
  ; XREF IN: 0xFFF3C555(Code_Near_Jump)
  FFF3C565  02                rts
